call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
caddexpr ['b.c:5: added']
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
caddexpr 'a.c:9: one string'
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr 'a.c:3: x
b.c:4: y
'
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr []
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr 42
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['nothing here', 'none']
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['"a.c", line 4: in quotes', 'a.c(5): paren', 'a.c|6| bar', 'a.c|7 col 3| bar col', 'a.c:8:2:no space']
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['make: *** [a.c:2: x] Error 1', 'In file included from a.c:3:4:', 'a.c:5:1: real']
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['make[1]: Entering directory ''sub''', 'c.c:2: in sub', 'make[1]: Leaving directory ''sub''', 'a.c:1: back']
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['make: Entering directory ''sub''', 'c.c:3: in sub', 'a.c:2: not in sub']
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['Making all in sub', 'c.c:1: made']
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set efm=%f:%l:%c:%m
cexpr ['a.c:3:4:msg', 'a.c:3:msg', 'b.c:2:1:x']
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set efm=%E%f:%l:%m,%C%m,%Z%m
cexpr ['a.c:3:start', 'middle', 'end', 'b.c:2:other']
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set efm=%EError\ %n\ in\ %f\ line\ %l,%C\ \ %m,%Z\ \ end
cgetfile multi.txt
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set efm=%A%f:%l:%m,%C%p^,%-C%.%#
cexpr ['a.c:4:pointer', '	  ^', 'b.c:2:other']
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set efm=%f:%l:%v:%m
cexpr ['a.c:6:9:virtual']
cc
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set efm=%f:%l:%t:%m
cexpr ['a.c:1:w:warn', 'a.c:2:e:err', 'a.c:3:i:info', 'a.c:4:n:note', 'a.c:5:x:other']
clist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set efm=%f:%n:%l:%m
cexpr ['a.c:42:3:numbered']
clist
cc
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set efm=%f:%s
cexpr ['a.c:int a5;', 'b.c:int b2;']
cc
clist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set efm=%o:%f:%l:%m
cexpr ['mod:a.c:2:with module']
clist
cc
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set efm=%b:%l:%m
edit b.c
cexpr [bufnr('b.c') . ':3:by number', '99:1:bad']
clist!
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set efm=%f:%l-%e:%c-%k:%m
cexpr ['a.c:2-4:3-7:range']
clist
cc
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set efm=%-Gskip%.%#,%f:%l:%m
cexpr ['skip this', 'a.c:3:kept']
clist!
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set efm=%+Gkeep%.%#,%f:%l:%m
cexpr ['keep this', 'a.c:3:kept']
clist!
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set efm=%f:%l:%m,%-G%.%#
cexpr ['a.c:1:x', 'junk', 'b.c:2:y']
clist!
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set efm=%P[%f],%Q,%l:%m,%-G%.%#
cexpr ['[a.c]', '3:in a', '4:in a too', '', '[b.c]', '2:in b']
clist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set efm=%OSkip\ %f,%f:%l:%m
cexpr ['Skip a.c', 'b.c:2:x']
clist!
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set efm=%DEnter\ %f,%XLeave\ %f,%f:%l:%m
cexpr ['Enter sub', 'c.c:2:x', 'Leave sub', 'a.c:3:y']
clist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set efm=%DEnter\ %f,%f:%l:%m
cexpr ['Enter', 'a.c:3:y']
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set efm=%f:%l:%m,%>%f:%l:%m
cexpr ['a.c:3:y']
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set efm=%f:%*\\d:%l:%m
cexpr ['a.c:999:2:skip digits']
clist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set efm=%f:%*[a-z]:%l:%m
cexpr ['a.c:abc:2:skip letters']
clist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set efm=%%%f:%l:%m
cexpr ['%a.c:2:percent']
clist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set efm=%f\ %l\ %m
cexpr ['a.c 4 spaced']
clist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set efm=%f:%l:%m%%
cexpr ['a.c:4:pct%']
clist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set efm=%f:%l:%m
cexpr ['A.C:3:case']
clist!
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set efm=%f%l
cexpr ['a.c5']
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set efm=%f:%f:%l
cexpr ['a.c:b.c:2']
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set efm=%Dx%l
cexpr ['x2']
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set efm=%f:%*[a-z
cexpr ['x']
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set efm=%f:%*x
cexpr ['x']
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set efm=%Y%f
cexpr ['x']
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set efm=%f:%l:%q
cexpr ['x']
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set efm=
cexpr ['a.c:1:x']
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
setlocal efm=%f\|%l\|%m
cexpr ['a.c|2|local']
clist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
setlocal efm=%f\|%l\|%m
cbuffer
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
clist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
clist!
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
clist 2,3
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
clist -2
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
clist! -2,-1
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
clist 3
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
cnext
clist +1
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
clist +
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
clist x
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
filter /second/ clist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
filter! /a\.c/ clist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
clist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
llist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:3: multi
line
  text']
clist
cc
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['  a.c:3:   leading blanks']
clist
cc
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
cnext
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
cnext
cnext
cnext
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
cnext
cnext
cnext
cnext
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
3cnext
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
9cnext
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
cprevious
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
clast
cprevious
cNext
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
clast
2cprevious
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
cc 3
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
3cc
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
cc 9
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
cc 0
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
$cc
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
clast
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
clast
cfirst
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
clast
crewind
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
crewind 4
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
clast 2
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
cnfile
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
cnfile
cnfile
cnfile
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
2cnfile
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
clast
cpfile
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
clast
cNfile
cNfile
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
cpfile
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cnext
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cc
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['none', 'valid']
cc
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['none', 'valid']
cnext
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['none', 'valid']
cnext
cnext
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:3: x', 'nofile.c:2: y']
cnext
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:30: past the end']
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:0: line zero']
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set efm=%f:%l:%c:%m
cexpr ['a.c:6:30:col past']
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set efm=%f:%l:%c:%m
cexpr ['a.c:6:2:tab col']
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set efm=%f:%l:%v:%m
cexpr ['a.c:6:3:tab vcol']
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
edit b.c
call setline(1, 'changed')
cexpr ['a.c:3: x']
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
edit b.c
call setline(1, 'changed')
cexpr! ['a.c:3: x']
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
edit b.c
call setline(1, 'changed')
set hidden
cexpr ['a.c:3: x']
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
edit b.c
call setline(1, 'changed')
cgetexpr ['a.c:3: x']
cc
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
edit b.c
call setline(1, 'changed')
cgetexpr ['a.c:3: x']
cc!
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:3: x', 'a.c:5: y']
set shortmess-=O
cnext
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:2: x', 'a.c:4: y', 'a.c:4: y2', 'a.c:7: z', 'b.c:1: w']
edit a.c
5
cbelow
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:2: x', 'a.c:4: y', 'a.c:4: y2', 'a.c:7: z', 'b.c:1: w']
edit a.c
5
cabove
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:2: x', 'a.c:4: y', 'a.c:4: y2', 'a.c:7: z', 'b.c:1: w']
edit a.c
1
2cbelow
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:2: x', 'a.c:4: y', 'a.c:4: y2', 'a.c:7: z', 'b.c:1: w']
edit a.c
9
3cabove
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:2: x', 'a.c:4: y', 'a.c:4: y2', 'a.c:7: z', 'b.c:1: w']
edit a.c
9
cbelow
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:2: x', 'a.c:4: y', 'a.c:4: y2', 'a.c:7: z', 'b.c:1: w']
edit a.c
1
cabove
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:2: x', 'a.c:4: y', 'a.c:4: y2', 'a.c:7: z', 'b.c:1: w']
edit a.c
4
cbelow
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:2: x', 'a.c:4: y', 'a.c:4: y2', 'a.c:7: z', 'b.c:1: w']
edit a.c
4
cabove
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set efm=%f:%l:%c:%m
cgetexpr ['a.c:4:2: x', 'a.c:4:6: y', 'a.c:4:9: z']
edit a.c
4
normal! 5|
cafter
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set efm=%f:%l:%c:%m
cgetexpr ['a.c:4:2: x', 'a.c:4:6: y', 'a.c:4:9: z']
edit a.c
4
normal! 5|
cbefore
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set efm=%f:%l:%c:%m
cgetexpr ['a.c:4:2: x', 'a.c:4:6: y', 'a.c:4:9: z']
edit a.c
4
normal! 5|
2cafter
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set efm=%f:%l:%c:%m
cgetexpr ['a.c:4:2: x', 'a.c:4:6: y', 'a.c:4:9: z']
edit a.c
4
normal! 9|
cafter
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['b.c:1: w']
edit a.c
cbelow
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:2: x']
edit a.c
0cbelow
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cbelow
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
lbelow
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['none']
edit a.c
cbelow
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:1: one']
cexpr ['a.c:2: two']
cexpr ['a.c:3: three']
colder
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:1: one']
cexpr ['a.c:2: two']
cexpr ['a.c:3: three']
2colder
cnewer
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:1: one']
cexpr ['a.c:2: two']
colder
colder
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:1: one']
cnewer
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
colder
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:1: one']
cexpr ['a.c:2: two']
cexpr ['a.c:3: three']
chistory
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:1: one']
cexpr ['a.c:2: two']
cexpr ['a.c:3: three']
2chistory
chistory
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:1: one']
chistory 5
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
chistory
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
lhistory
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:1: one']
cexpr ['a.c:2: two']
colder
cexpr ['a.c:3: three']
chistory
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
for i in range(1, 12) | cexpr ['a.c:' . (i % 9 + 1) . ': list ' . i] | endfor
chistory
echo getqflist({'nr': '$'})
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set chistory=3
for i in range(1, 5) | cgetexpr ['a.c:' . i . ': list ' . i] | endfor
chistory
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
for i in range(1, 5) | cgetexpr ['a.c:' . i . ': list ' . i] | endfor
set chistory=2
chistory
echo &chistory
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set chistory=0
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set chistory=101
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
setlocal lhistory=2
for i in range(1, 4) | lgetexpr ['a.c:' . i . ': list ' . i] | endfor
lhistory
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:1: x', 'a.c:2: y']
cexpr ['a.c:3: z']
colder
echo S(getqflist({'nr': 0, 'idx': 0}))
cnext
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:1: one']
cexpr ['a.c:2: two with a title that is quite a bit longer than the rest']
chistory
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
echo S(getqflist({'all': 1}))
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
echo S(getqflist({'items': 1, 'idx': 3}))
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
echo S(getqflist({'idx': 9, 'items': 0}))
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
echo S(getqflist({'idx': 'x'}))
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
cgetexpr ['a.c:1: x']
echo S(getqflist({'nr': 1, 'size': 0, 'title': 0}))
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
cgetexpr ['a.c:1: x']
echo S(getqflist({'nr': '$', 'size': 0}))
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
echo S(getqflist({'nr': 5, 'size': 0}))
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
echo S(getqflist({'nr': 'x', 'size': 0}))
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
let id = getqflist({'id': 0}).id
cgetexpr ['a.c:1: x']
echo S(getqflist({'id': id, 'size': 0, 'nr': 0}))
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
echo S(getqflist({'id': 99, 'size': 0}))
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
echo S(getqflist({'id': 'x', 'size': 0}))
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
echo S(getqflist({'all': 1}))
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
echo S(getloclist(0, {'all': 1}))
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
echo S(getloclist(99, {'all': 1}))
echo getloclist(99)
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
echo getqflist(1)
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
echo S(getqflist({'lines': ['a.c:2: one', 'x', 'b.c:3: two']}))
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
echo S(getqflist({'lines': ['a.c|2| one'], 'efm': '%f|%l| %m'}))
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
echo S(getqflist({'lines': 'a.c:2: x'}))
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
echo S(getqflist({'lines': ['a.c:2: x'], 'efm': 1}))
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:1: x']
echo S(getqflist({'lines': ['b.c:2: y']}))
echo E(getqflist())
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
echo S(getqflist({'changedtick': 0}))
cgetexpr ['a.c:1: x']
caddexpr ['a.c:2: y']
call setqflist([], 'a', {'title': 'T'})
echo S(getqflist({'changedtick': 0}))
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
call setqflist([{'filename': 'a.c', 'lnum': 3, 'col': 2, 'text': 'set'}, {'bufnr': 1, 'lnum': 5}])
cc
clist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
echo setqflist([{'filename': 'b.c', 'lnum': 2, 'end_lnum': 3, 'col': 1, 'end_col': 4, 'vcol': 1, 'nr': 7, 'type': 'W', 'text': 'all', 'module': 'mod', 'user_data': {'k': [1]}}])
clist
cc
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
call setqflist([{'filename': 'a.c', 'pattern': 'a4', 'text': 'pat'}])
cc
clist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
call setqflist([{'filename': 'a.c', 'pattern': '^int a6', 'text': 'pat'}])
cc
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
call setqflist([{'filename': 'a.c', 'pattern': 'nothere', 'text': 'pat'}])
cc
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
call setqflist([{'text': 'no file'}, {'filename': 'a.c'}, {'filename': 'a.c', 'lnum': 2, 'valid': 0}, {'text': 'forced', 'valid': 1}])
clist!
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
call setqflist([{'bufnr': 99, 'lnum': 1}, {'bufnr': 98, 'lnum': 2}])
clist!
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
call setqflist([1, 'x', {'filename': 'a.c', 'lnum': 1}])
clist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
call setqflist([{'filename': 'a.c', 'lnum': 1, 'text': 'one'}])
call setqflist([{'filename': 'a.c', 'lnum': 2, 'text': 'two'}], 'a')
clist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
call setqflist([{'filename': 'a.c', 'lnum': 1, 'text': 'one'}])
call setqflist([{'filename': 'a.c', 'lnum': 2, 'text': 'two'}], 'r')
clist
chistory
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
call setqflist([{'filename': 'a.c', 'lnum': 1}, {'filename': 'a.c', 'lnum': 5}, {'filename': 'a.c', 'lnum': 8}])
cnext
call setqflist([{'filename': 'a.c', 'lnum': 2}, {'filename': 'a.c', 'lnum': 6}, {'filename': 'a.c', 'lnum': 9}], 'u')
echo getqflist({'idx': 0})
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
call setqflist([{'filename': 'a.c', 'lnum': 1, 'col': 3}, {'filename': 'b.c', 'lnum': 5}])
cnext
call setqflist([{'filename': 'a.c', 'lnum': 5}, {'filename': 'b.c', 'lnum': 4}, {'filename': 'b.c', 'lnum': 6}], 'u')
echo getqflist({'idx': 0})
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
call setqflist([{'filename': 'a.c', 'lnum': 1}])
call setqflist([{'filename': 'a.c', 'lnum': 2}])
call setqflist([], 'f')
chistory
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
call setqflist([], ' ', {'title': 'Empty'})
echo S(getqflist({'all': 1}))
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
call setqflist([{'filename': 'a.c', 'lnum': 1}], ' ', 'My title')
echo getqflist({'title': 1})
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
call setqflist([{'filename': 'a.c', 'lnum': 1}])
call setqflist([], 'a', {'title': 'New'})
echo getqflist({'title': 1})
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
call setqflist([{'filename': 'a.c', 'lnum': 1}])
call setqflist([], 'a', {'context': {'x': [1, 2]}})
echo S(getqflist({'context': 1}))
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
call setqflist([{'filename': 'a.c', 'lnum': 1}, {'filename': 'a.c', 'lnum': 3}, {'filename': 'a.c', 'lnum': 5}])
call setqflist([], 'a', {'idx': 2})
echo getqflist({'idx': 0})
call setqflist([], 'a', {'idx': '$'})
echo getqflist({'idx': 0})
echo setqflist([], 'a', {'idx': 0})
echo setqflist([], 'a', {'idx': 'x'})
echo setqflist([], 'a', {'idx': 99})
echo getqflist({'idx': 0})
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
call setqflist([], ' ', {'items': [{'filename': 'a.c', 'lnum': 2, 'text': 'item'}], 'title': 'It'})
clist
echo getqflist({'title': 1})
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
call setqflist([], ' ', {'lines': ['a.c:3: from lines', 'b.c:2: two']})
clist
echo getqflist({'title': 1})
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
call setqflist([], ' ', {'lines': ['a.c|3| x'], 'efm': '%f|%l| %m'})
clist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
call setqflist([], ' ', {'lines': 'a.c:3: x'})
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
call setqflist([], ' ', {'lines': ['a.c:3: x'], 'efm': 1})
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:1: one']
cgetexpr ['a.c:2: two']
call setqflist([], 'a', {'nr': 1, 'title': 'First'})
chistory
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:1: one']
call setqflist([], 'a', {'nr': '$', 'items': [{'filename': 'b.c', 'lnum': 2}]})
clist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:1: one']
call setqflist([], ' ', {'nr': '$', 'title': 'At end'})
chistory
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:1: one']
echo setqflist([], 'a', {'nr': 5, 'title': 'x'})
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:1: one']
echo setqflist([], ' ', {'nr': 2, 'title': 'next'})
chistory
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:1: one']
let id = getqflist({'id': 0}).id
cgetexpr ['a.c:2: two']
call setqflist([], 'r', {'id': id, 'items': [{'filename': 'a.c', 'lnum': 9}]})
colder
clist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
echo setqflist([], 'a', {'nr': '$', 'title': 'x'})
chistory
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
echo setqflist([], 'r', {'title': 'x'})
chistory
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
echo setqflist([], 'x')
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
echo setqflist([], 'ab')
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
echo setqflist([], 1)
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
echo setqflist({})
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
echo setqflist([], 'a', 1)
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
echo setqflist([{'filename': 'a.c'}], ' ', {'title': 'x'})
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:1: x']
echo setqflist([], 'a', {'title': 1})
echo setqflist([], 'a', {'items': 1})
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
call setqflist([], ' ', {'context': 'a string'})
echo S(getqflist({'context': 1}))
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
call setqflist([{'filename': 'a.c', 'lnum': 1, 'user_data': 'ud'}])
echo getqflist()[0].user_data
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
lexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
lgetexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
llist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
lexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
lnext
lnext
lprevious
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
lexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
laddexpr ['b.c:6: more']
llast
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
lexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
lnfile
lpfile
lNfile
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
lexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
ll 3
lfirst
lrewind 2
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
lgetexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
edit a.c
lbelow
labove
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
lexpr ['a.c:1: one']
lexpr ['a.c:2: two']
lolder
lnewer
lhistory
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
lnext
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
ll
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
lolder
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
llist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
lexpr ['a.c:1: one']
split
lnext
echo getloclist(0, {'size': 0}) getloclist(2, {'size': 0})
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
lexpr ['a.c:1: one', 'a.c:3: two']
split
lnext
wincmd w
echo getloclist(0, {'idx': 0})
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
call setloclist(0, [{'filename': 'a.c', 'lnum': 4, 'text': 'loc'}])
llist
ll
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
call setloclist(0, [{'filename': 'a.c', 'lnum': 4}])
call setloclist(0, [], 'f')
lhistory
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
echo setloclist(99, [])
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
call setloclist(0, [], ' ', {'title': 'L'})
echo S(getloclist(0, {'all': 1}))
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
lgetexpr ['a.c:1: x']
echo getloclist(win_getid(), {'size': 0})
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
lexpr ['a.c:1: one']
new
echo S(getloclist(0))
lnext
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
edit errs.txt
cbuffer
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
edit errs.txt
cgetbuffer
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
edit errs.txt
2,4cbuffer
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
edit errs.txt
cgetbuffer
4,5caddbuffer
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
edit errs.txt
lbuffer
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
edit errs.txt
let n = bufnr()
edit a.c
exe 'cbuffer' n
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cbuffer 99
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cbuffer x
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
edit errs.txt
1,9cbuffer
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
badd errs.txt
exe 'cbuffer' bufnr('errs.txt')
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
edit errs.txt
cbuffer
echo getqflist({'title': 1})
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cfile errs.txt
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetfile errs.txt
echo &errorfile
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetfile errs.txt
caddfile multi.txt
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
lfile errs.txt
llist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cfile nothere.txt
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set errorfile=errs.txt
cfile
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetfile errs.txt
echo getqflist({'title': 1})
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
au QuickFixCmdPre * echo 'pre' expand('<amatch>') getqflist({'size': 0})
au QuickFixCmdPost * echo 'post' expand('<amatch>') getqflist({'size': 0})
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
au QuickFixCmdPre * echo 'pre' expand('<amatch>')
au QuickFixCmdPost * echo 'post' expand('<amatch>')
cgetexpr ['a.c:1: x']
caddexpr ['a.c:2: y']
lexpr ['a.c:3: z']
lgetexpr ['a.c:3: z']
laddexpr ['a.c:4: w']
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
au QuickFixCmdPre * echo 'pre' expand('<amatch>')
au QuickFixCmdPost * echo 'post' expand('<amatch>')
cfile errs.txt
cgetfile errs.txt
caddfile errs.txt
edit errs.txt
cbuffer
cgetbuffer
caddbuffer
lbuffer
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
au QuickFixCmdPost cexpr call setqflist([], 'f')
cexpr ['a.c:3: x']
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
au QuickFixCmdPost cexpr cgetexpr ['b.c:2: from au']
cexpr ['a.c:3: x']
chistory
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
au QuickFixCmdPre cexpr throw 'stop'
try | cexpr ['a.c:3: x'] | catch | echo v:exception | endtry
chistory
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
au QuickFixCmdPost * echo 'post' expand('<amatch>') expand('<afile>')
edit b.c
cexpr ['a.c:3: x']
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:3: x', 'a.c:6: y', 'b.c:2: z']
edit a.c
call append(1, ['new1', 'new2'])
echo E(getqflist())
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:3: x', 'a.c:6: y']
edit a.c
4,5delete
echo E(getqflist())
cnext
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:3: x', 'a.c:6: y']
edit a.c
3delete
cc
clist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:3: x', 'a.c:6: y']
edit a.c
2,7delete
echo E(getqflist())
cc
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:3: x', 'a.c:6: y']
edit a.c
6move 1
echo E(getqflist())
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
lgetexpr ['a.c:3: x', 'a.c:6: y']
edit a.c
1delete
echo E(getloclist(0))
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:3: x', 'a.c:6: y']
edit a.c
1delete
undo
echo E(getqflist())
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:3: x', 'a.c:6: y']
edit a.c
normal! 3GJ
echo E(getqflist())
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:2: x', 'a.c:4: y', 'b.c:1: z', 'b.c:4: w']
cdo s/foo/FOO/
echo getline(1, '$')
echo getbufline('a.c', 1, '$')
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cexpr ['a.c:2: x', 'a.c:4: y', 'b.c:1: z', 'b.c:4: w']
cdo s/foo/FOO/
echo getbufline('a.c', 1, '$')
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cexpr ['a.c:2: x', 'a.c:4: y', 'b.c:1: z', 'b.c:4: w']
cfdo %s/foo/FOO/g
echo getbufline('a.c', 1, '$') getbufline('b.c', 1, '$')
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cexpr ['a.c:2: x', 'a.c:4: y', 'b.c:1: z', 'b.c:4: w']
2,3cdo echo line('.') bufname()
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cexpr ['a.c:2: x', 'a.c:4: y', 'b.c:1: z', 'b.c:4: w']
cdo echo line('.') bufname()
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cexpr ['a.c:2: x', 'none', 'b.c:1: z', 'b.c:4: w']
cdo echo line('.') bufname()
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cexpr ['a.c:2: x', 'a.c:4: y', 'b.c:1: z', 'b.c:4: w']
2cfdo echo line('.') bufname()
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cexpr ['a.c:2: x', 'a.c:4: y', 'b.c:1: z', 'b.c:4: w']
cfdo echo line('.') bufname()
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
lexpr ['a.c:2: x', 'a.c:4: y', 'b.c:1: z']
ldo echo line('.') bufname()
lfdo echo line('.') bufname()
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cdo echo 1
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
ldo echo 1
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['none']
cdo echo 1
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cexpr ['a.c:2: x', 'a.c:4: y']
5cdo echo 1
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cexpr ['a.c:2: x', 'a.c:4: y', 'a.c:6: z']
$cdo echo line('.')
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cexpr ['a.c:2: x', 'a.c:4: y', 'a.c:6: z']
.,$cdo echo line('.')
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cexpr ['a.c:2: x', 'a.c:4: y', 'a.c:6: z']
cnext
.cdo echo line('.')
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cexpr ['a.c:2: x', 'a.c:4: y', 'a.c:6: z']
cdo if line('.') == 4 | throw 'stop' | endif
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cexpr ['a.c:2: x', 'b.c:4: y']
edit errs.txt
call setline(1, 'mod')
cdo echo bufname()
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:2: x', 'a.c:4: y', 'a.c:6: z']
echo 'x' | 2cc
$-1cc
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set makeprg=cat\ errs.txt makeef=make.err
make
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set makeprg=cat\ errs.txt makeef=make.err
make!
echo S(getqflist({'size': 0, 'title': 0}))
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set makeprg=cat makeef=make.err
make errs.txt
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set makeprg=cat makeef=make.err
lmake errs.txt
llist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set makeprg=cat makeef=make.err shellpipe=>
make errs.txt
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set makeprg=cat makeef=make.err shellpipe=>%s\ #%%
make errs.txt
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set makeprg=true makeef=make.err
make
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set makeprg=cat\ multi.txt makeef=make.err
set efm=%EError\ %n\ in\ %f\ line\ %l,%C\ \ %m,%Z\ \ end
make
clist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
au QuickFixCmdPre * echo 'pre' expand('<amatch>')
au QuickFixCmdPost * echo 'post' expand('<amatch>')
set makeprg=cat\ errs.txt makeef=make.err
make
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set grepprg=grep\ -n\ $*\ /dev/null makeef=make.err grepformat=%f:%l:%c:%m
grep foo a.c b.c
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set grepprg=grep\ -n\ $*\ /dev/null makeef=make.err grepformat=%f:%l:%c:%m
grep! foo a.c
grepadd bar a.c b.c
clist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set grepprg=grep\ -n\ $*\ /dev/null makeef=make.err grepformat=%f:%l:%c:%m
lgrep foo b.c
lgrepadd bar b.c
llist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set grepprg=grep\ -n\ $*\ /dev/null makeef=make.err grepformat=%f:%l:%c:%m
grep nomatch a.c
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set grepprg=internal
grep foo a.c b.c
clist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set grepprg=internal
lgrep bar *.c
llist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set grepformat=%f:%l:%m makeef=make.err grepprg=grep\ -n\ $*\ /dev/null
grep a5 a.c
clist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
vimgrep foo a.c b.c
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
vimgrep /foo/ a.c b.c
clist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
vimgrep /foo/j a.c b.c
clist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
vimgrep /o/g a.c
clist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
vimgrep /o/gj a.c
clist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
2vimgrep /foo/ a.c b.c
clist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
vimgrep /nomatch/ a.c b.c
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
vimgrep /foo/ nothere.c
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
vimgrep
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
vimgrep /foo/
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
vimgrep foo a.c
vimgrepadd bar b.c
clist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
lvimgrep foo a.c
lvimgrepadd /b3/ b.c
llist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
vimgrep /int a/ **/*.c
clist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
vimgrep /c2/ sub/*.c
clist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
edit b.c
call setline(1, 'int b1 = foo; modified')
set hidden
edit a.c
vimgrep /modified/ b.c
clist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
vimgrep /foo/ a.c
echo getqflist({'title': 1})
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
au QuickFixCmdPre * echo 'pre' expand('<amatch>')
au QuickFixCmdPost * echo 'post' expand('<amatch>')
vimgrep foo a.c
lvimgrep foo a.c
vimgrepadd foo b.c
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
let @/ = 'bar'
vimgrep // a.c b.c
clist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
vimgrep /foo/ a.c
echo buflisted('a.c') bufloaded('b.c')
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
vimgrep /b3/ b.c
echo bufloaded('b.c') buflisted('b.c')
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
vimgrep /b3/j b.c
echo bufloaded('b.c') buflisted('b.c')
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
vimgrep /zzz/ b.c
echo bufexists('b.c')
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
edit b.c
call setline(1, 'x')
vimgrep /foo/ a.c
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
call AU()
vimgrep /foo/j a.c b.c
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
call AU()
vimgrep /zzz/ b.c
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
call AU()
vimgrep /b3/ b.c
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
call AU()
vimgrep /foo/ a.c b.c
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
call AU()
vimgrep /foo/ nothere.c
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
call AU()
vimgrep /foo/ sub
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
edit a.c
set hidden
enew
call AU()
vimgrep /foo/ a.c b.c
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
au BufReadPost b.c call setline(1, 'int foo = 1;')
vimgrep /foo = 1/ b.c
clist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
call AU()
hide vimgrep /foo/j a.c b.c
echo bufloaded('a.c') bufloaded('b.c') buflisted('b.c')
ls!
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
hide vimgrep /zzz/ a.c
echo bufloaded('a.c') bufexists('a.c') buflisted('a.c')
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set bufhidden=unload
hide vimgrep /foo/j a.c b.c
echo bufloaded('a.c') bufloaded('b.c')
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
call AU() | au! FileType
vimgrep /foo/ a.c
echo buflisted('a.c')
cnext
edit #
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
call AU() | au! FileType
vimgrep /b3/j b.c
echo buflisted('b.c')
exe "normal 2\<C-^>"
echo buflisted('b.c')
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
vimgrep /b3/j b.c
call setpos("'B", [bufnr('b.c'), 2, 1, 0])
call AU() | au! FileType
normal 'B
echo buflisted('b.c')
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
badd b.c
echo setpos("'a", [bufnr('b.c'), 3, 2, 0]) setpos("'<", [bufnr('b.c'), 1, 1, 0]) setpos("'x", [99, 1, 1, 0])
echo setpos("'C", [bufnr('b.c'), 4, 1, 0]) getpos("'C") getcharpos("'C") getpos("'a")
buffer b.c
echo getpos("'a") getpos("'C")
call setpos("'a", [bufnr('a.c'), 0, 1, 0])
buffer a.c
echo getpos("'a")
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
au FileType * echo 'ft' expand('<amatch>')
au BufReadPost *.c setlocal filetype=c
vimgrep /foo/ a.c b.c
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
au BufReadPre b.c cexpr []
vimgrep /foo/ a.c b.c
clist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
au BufReadPost b.c cgetexpr ['x']
vimgrep /foo/ a.c b.c
clist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
call writefile(['foo	a.c	/^int a2 = foo;$/', 'foo	b.c	/^int b1 = foo;$/', 'main	a.c	5'], 'tags')
ltag foo
llist
echo getloclist(0, {'title': 1})
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
call writefile(['foo	a.c	/^int a2 = foo;$/', 'foo	b.c	/^int b1 = foo;$/', 'main	a.c	5'], 'tags')
ltag main
llist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
call writefile(['foo	a.c	/^int a2 = foo;$/', 'foo	b.c	/^int b1 = foo;$/', 'main	a.c	5'], 'tags')
ltag /^fo
llist
lnext
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
call writefile(['foo	a.c	/^int a2 = foo;$/', 'foo	b.c	/^int b1 = foo;$/', 'main	a.c	5'], 'tags')
ltag nothere
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
call writefile(['foo	a.c	/^int a2 = foo;$/', 'foo	b.c	/^int b1 = foo;$/', 'main	a.c	5'], 'tags')
ltag foo
ltag main
lhistory
echo gettagstack().length
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:2: x', 'a.c:4: y', 'a.c:6: z']
echo 'n'
2,3clist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:2: x', 'a.c:4: y', 'a.c:6: z']
.cc
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:2: x', 'a.c:4: y', 'a.c:6: z']
cnext
-cc
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:2: x', 'a.c:4: y', 'a.c:6: z']
5cc
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['a.c:2: x', 'a.c:4: y', 'a.c:6: z']
0cnext
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z', 'junk']
cc 2
call setqflist([{'filename': 'b.c', 'lnum': 5, 'text': 's'}], 'a')
lexpr ['a.c:7: l1', 'b.c:2: l2']
call setqflist([], 'r', {'title': 'R'})
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
lgetexpr ['a.c:3: x', 'b.c:6: y']
2cnext
call setqflist([{'filename': 'b.c', 'lnum': 5, 'text': 's'}], 'a')
cprevious
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cexpr ['b.c:1: one', 'a.c:8: two']
cnext
lvimgrep /a/ b.c
lexpr ['a.c:7: l1', 'b.c:2: l2']
lolder
lnext
call append(0, 'added')
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cgetexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z', 'junk']
cprevious
cprevious
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
lgetexpr ['a.c:3: x', 'b.c:6: y']
vimgrep /foo/ a.c b.c
clist!
caddexpr ['sub/c.c:2: r']
cprevious
call setqflist([], 'f')
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cgetexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z', 'junk']
close
lnext
cbelow
lnext
vimgrep /foo/ a.c b.c
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cgetexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z', 'junk']
cprevious
cgetexpr ['b.c:4: p', 'none', 'a.c:9: q']
close
set efm&
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z', 'junk']
cc 2
6
call setloclist(0, [{'filename': 'a.c', 'lnum': 4}])
caddexpr ['sub/c.c:2: r']
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
lgetexpr ['a.c:3: x', 'b.c:6: y']
edit a.c
call append(0, 'added')
call setqflist([{'filename': 'b.c', 'lnum': 5, 'text': 's'}], 'a')
call setloclist(0, [{'filename': 'a.c', 'lnum': 4}])
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['b.c:1: one', 'a.c:8: two']
lprevious
cexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z']
cgetexpr ['b.c:4: p', 'none', 'a.c:9: q']
cdo echo line('.')
chistory
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cexpr ['b.c:1: one', 'a.c:8: two']
lexpr ['a.c:7: l1', 'b.c:2: l2']
cdo echo line('.')
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
lgetexpr ['a.c:3: x', 'b.c:6: y']
call setqflist([], 'f')
cexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z']
cabove
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['b.c:1: one', 'a.c:8: two']
cfirst
edit b.c
set hidden
call append(0, 'added')
call append(0, 'added')
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['b.c:1: one', 'a.c:8: two']
call setloclist(0, [{'filename': 'a.c', 'lnum': 4}])
lnext
cnext
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z', 'junk']
call setloclist(0, [{'filename': 'a.c', 'lnum': 4}])
cbelow
wincmd w
cbelow
laddexpr ['a.c:1: l3']
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['b.c:1: one', 'a.c:8: two']
call setloclist(0, [{'filename': 'a.c', 'lnum': 4}])
cc
call setqflist([], 'f')
close
clist!
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['b.c:1: one', 'a.c:8: two']
cabove
wincmd w
close
clist
call setloclist(0, [{'filename': 'a.c', 'lnum': 4}])
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cexpr ['b.c:1: one', 'a.c:8: two']
cgetexpr ['b.c:4: p', 'none', 'a.c:9: q']
cbelow
cnext
split
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
lgetexpr ['a.c:3: x', 'b.c:6: y']
1delete
cprevious
lnext
set efm=%f:%l:%m
chistory
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
lgetexpr ['a.c:3: x', 'b.c:6: y']
close
llist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z', 'junk']
cprevious
lexpr ['a.c:7: l1', 'b.c:2: l2']
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cgetexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z', 'junk']
lolder
cc 2
set hidden
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cgetexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z', 'junk']
cnfile
cnewer
cnewer
llist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
lgetexpr ['a.c:3: x', 'b.c:6: y']
set efm&
edit a.c
laddexpr ['a.c:1: l3']
lvimgrep /a/ b.c
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cexpr ['b.c:1: one', 'a.c:8: two']
cc 2
cprevious
edit b.c
lbelow
6
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['b.c:1: one', 'a.c:8: two']
2cnext
llist
call setloclist(0, [{'filename': 'a.c', 'lnum': 4}])
clist!
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
lgetexpr ['a.c:3: x', 'b.c:6: y']
lnext
cprevious
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['b.c:1: one', 'a.c:8: two']
cnewer
lexpr ['a.c:7: l1', 'b.c:2: l2']
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
lgetexpr ['a.c:3: x', 'b.c:6: y']
lnext
set efm=%f:%l:%m
lvimgrep /a/ b.c
call setqflist([], 'f')
lexpr ['a.c:7: l1', 'b.c:2: l2']
lnext
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
lgetexpr ['a.c:3: x', 'b.c:6: y']
vimgrep /foo/ a.c b.c
wincmd w
3
cdo echo line('.')
set efm=%f:%l:%m
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['b.c:1: one', 'a.c:8: two']
cc
clist!
clast
edit b.c
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z', 'junk']
edit b.c
cnewer
cgetexpr ['b.c:4: p', 'none', 'a.c:9: q']
wincmd w
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['b.c:1: one', 'a.c:8: two']
close
cfirst
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
lgetexpr ['a.c:3: x', 'b.c:6: y']
laddexpr ['a.c:1: l3']
cnewer
set hidden
call setloclist(0, [{'filename': 'a.c', 'lnum': 4}])
cfirst
lbelow
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cgetexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z', 'junk']
clist!
wincmd w
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
lgetexpr ['a.c:3: x', 'b.c:6: y']
clist
call setqflist([{'filename': 'b.c', 'lnum': 5, 'text': 's'}], 'a')
2cnext
cdo echo line('.')
lbelow
edit a.c
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
lgetexpr ['a.c:3: x', 'b.c:6: y']
3
set hidden
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cexpr ['b.c:1: one', 'a.c:8: two']
cnewer
clist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['b.c:1: one', 'a.c:8: two']
caddexpr ['sub/c.c:2: r']
clist!
lolder
vimgrep /foo/ a.c b.c
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cgetexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z', 'junk']
cbelow
vimgrep /foo/ a.c b.c
split
call setqflist([{'filename': 'b.c', 'lnum': 5, 'text': 's'}], 'a')
split
lprevious
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z', 'junk']
cc
cnewer
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z', 'junk']
6
1delete
call setloclist(0, [{'filename': 'a.c', 'lnum': 4}])
llist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cexpr ['b.c:1: one', 'a.c:8: two']
cc 2
edit a.c
lprevious
1delete
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
lgetexpr ['a.c:3: x', 'b.c:6: y']
call append(0, 'added')
close
2cnext
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['b.c:1: one', 'a.c:8: two']
cnfile
lbelow
colder
cc
6
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cgetexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z', 'junk']
wincmd w
close
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z', 'junk']
cabove
edit a.c
wincmd w
split
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cgetexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z', 'junk']
2cnext
cfirst
edit a.c
cnext
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
lgetexpr ['a.c:3: x', 'b.c:6: y']
cgetexpr ['b.c:4: p', 'none', 'a.c:9: q']
cc 2
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z', 'junk']
call append(0, 'added')
cgetexpr ['b.c:4: p', 'none', 'a.c:9: q']
cnewer
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cgetexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z', 'junk']
vimgrep /foo/ a.c b.c
lprevious
cnewer
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
lgetexpr ['a.c:3: x', 'b.c:6: y']
lbelow
split
edit a.c
close
llist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
lgetexpr ['a.c:3: x', 'b.c:6: y']
2cnext
clist!
set efm&
3
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z', 'junk']
edit a.c
1delete
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cexpr ['b.c:1: one', 'a.c:8: two']
3
cexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z']
cnfile
cnfile
3
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
lgetexpr ['a.c:3: x', 'b.c:6: y']
llist
clist!
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
lgetexpr ['a.c:3: x', 'b.c:6: y']
llist
chistory
split
clist!
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['b.c:1: one', 'a.c:8: two']
cabove
cpfile
lolder
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cgetexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z', 'junk']
set efm&
wincmd w
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
lgetexpr ['a.c:3: x', 'b.c:6: y']
lbelow
edit b.c
cfirst
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['b.c:1: one', 'a.c:8: two']
call append(0, 'added')
edit b.c
lprevious
6
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z', 'junk']
lnext
cprevious
lprevious
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['b.c:1: one', 'a.c:8: two']
close
cnfile
cnfile
cprevious
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
lgetexpr ['a.c:3: x', 'b.c:6: y']
cbelow
call setqflist([{'filename': 'b.c', 'lnum': 5, 'text': 's'}], 'a')
call setqflist([], 'r', {'title': 'R'})
colder
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cgetexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z', 'junk']
call setloclist(0, [{'filename': 'a.c', 'lnum': 4}])
cdo echo line('.')
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z', 'junk']
colder
3
edit b.c
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cgetexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z', 'junk']
clist!
colder
split
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
lgetexpr ['a.c:3: x', 'b.c:6: y']
set hidden
vimgrep /foo/ a.c b.c
close
lvimgrep /a/ b.c
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z', 'junk']
caddexpr ['sub/c.c:2: r']
split
cnewer
clast
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
lgetexpr ['a.c:3: x', 'b.c:6: y']
cnfile
vimgrep /foo/ a.c b.c
lexpr ['a.c:7: l1', 'b.c:2: l2']
caddexpr ['sub/c.c:2: r']
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
lgetexpr ['a.c:3: x', 'b.c:6: y']
lexpr ['a.c:7: l1', 'b.c:2: l2']
split
laddexpr ['a.c:1: l3']
cnext
cexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z']
6
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cgetexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z', 'junk']
cprevious
set efm&
cgetexpr ['b.c:4: p', 'none', 'a.c:9: q']
wincmd w
cprevious
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cgetexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z', 'junk']
cc
call append(0, 'added')
cc
cc
llist
lolder
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cexpr ['b.c:1: one', 'a.c:8: two']
set hidden
cpfile
lnext
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['b.c:1: one', 'a.c:8: two']
call setqflist([], 'f')
3
call setloclist(0, [{'filename': 'a.c', 'lnum': 4}])
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
lgetexpr ['a.c:3: x', 'b.c:6: y']
lprevious
3
call setqflist([{'filename': 'b.c', 'lnum': 5, 'text': 's'}], 'a')
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
lgetexpr ['a.c:3: x', 'b.c:6: y']
cgetexpr ['b.c:4: p', 'none', 'a.c:9: q']
6
close
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
lgetexpr ['a.c:3: x', 'b.c:6: y']
clast
cnfile
call setloclist(0, [{'filename': 'a.c', 'lnum': 4}])
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
lgetexpr ['a.c:3: x', 'b.c:6: y']
call setloclist(0, [{'filename': 'a.c', 'lnum': 4}])
clist!
edit b.c
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cexpr ['b.c:1: one', 'a.c:8: two']
cabove
cnewer
lvimgrep /a/ b.c
lvimgrep /a/ b.c
laddexpr ['a.c:1: l3']
1delete
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z', 'junk']
call setloclist(0, [{'filename': 'a.c', 'lnum': 4}])
wincmd w
lbelow
chistory
colder
llist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['b.c:1: one', 'a.c:8: two']
clast
call setqflist([{'filename': 'b.c', 'lnum': 5, 'text': 's'}], 'a')
vimgrep /foo/ a.c b.c
cexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z']
set efm=%f:%l:%m
cbelow
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['b.c:1: one', 'a.c:8: two']
cfirst
call setqflist([], 'f')
cpfile
llist
set efm=%f:%l:%m
2cnext
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['b.c:1: one', 'a.c:8: two']
set hidden
cdo echo line('.')
vimgrep /foo/ a.c b.c
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
lgetexpr ['a.c:3: x', 'b.c:6: y']
lprevious
lbelow
caddexpr ['sub/c.c:2: r']
cexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z']
cnewer
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cexpr ['b.c:1: one', 'a.c:8: two']
set hidden
call setqflist([{'filename': 'b.c', 'lnum': 5, 'text': 's'}], 'a')
clist!
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cgetexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z', 'junk']
split
cgetexpr ['b.c:4: p', 'none', 'a.c:9: q']
cc 2
cdo echo line('.')
edit a.c
lolder
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cgetexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z', 'junk']
cnext
clist
call setqflist([], 'f')
lexpr ['a.c:7: l1', 'b.c:2: l2']
call append(0, 'added')
cprevious
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z', 'junk']
clist!
chistory
edit a.c
colder
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
lgetexpr ['a.c:3: x', 'b.c:6: y']
edit b.c
call append(0, 'added')
llist
vimgrep /foo/ a.c b.c
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['b.c:1: one', 'a.c:8: two']
cbelow
call setqflist([{'filename': 'b.c', 'lnum': 5, 'text': 's'}], 'a')
cgetexpr ['b.c:4: p', 'none', 'a.c:9: q']
cc 2
clist!
wincmd w
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['b.c:1: one', 'a.c:8: two']
2cnext
cprevious
cc 2
wincmd w
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
lgetexpr ['a.c:3: x', 'b.c:6: y']
edit a.c
vimgrep /foo/ a.c b.c
set efm&
cc
cnfile
call setloclist(0, [{'filename': 'a.c', 'lnum': 4}])
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cexpr ['b.c:1: one', 'a.c:8: two']
call setloclist(0, [{'filename': 'a.c', 'lnum': 4}])
vimgrep /foo/ a.c b.c
cbelow
call setqflist([], 'f')
3
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z', 'junk']
lexpr ['a.c:7: l1', 'b.c:2: l2']
cbelow
edit b.c
split
cexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z']
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cexpr ['b.c:1: one', 'a.c:8: two']
set efm&
lbelow
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['b.c:1: one', 'a.c:8: two']
cnext
lolder
set efm=%f:%l:%m
1delete
call setloclist(0, [{'filename': 'a.c', 'lnum': 4}])
clist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cexpr ['b.c:1: one', 'a.c:8: two']
lvimgrep /a/ b.c
cnewer
lexpr ['a.c:7: l1', 'b.c:2: l2']
set hidden
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
lgetexpr ['a.c:3: x', 'b.c:6: y']
call setqflist([], 'f')
cnext
vimgrep /foo/ a.c b.c
lbelow
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
lgetexpr ['a.c:3: x', 'b.c:6: y']
6
set hidden
call append(0, 'added')
lvimgrep /a/ b.c
cnfile
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['b.c:1: one', 'a.c:8: two']
set efm=%f:%l:%m
cprevious
cgetexpr ['b.c:4: p', 'none', 'a.c:9: q']
set efm=%f:%l:%m
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cgetexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z', 'junk']
chistory
cnfile
1delete
cnext
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cexpr ['b.c:1: one', 'a.c:8: two']
vimgrep /foo/ a.c b.c
split
edit b.c
colder
laddexpr ['a.c:1: l3']
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cexpr ['b.c:1: one', 'a.c:8: two']
laddexpr ['a.c:1: l3']
call setloclist(0, [{'filename': 'a.c', 'lnum': 4}])
cfirst
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['b.c:1: one', 'a.c:8: two']
caddexpr ['sub/c.c:2: r']
cnfile
cbelow
cnfile
cdo echo line('.')
lexpr ['a.c:7: l1', 'b.c:2: l2']
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z', 'junk']
cnewer
lvimgrep /a/ b.c
cpfile
cexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z']
set efm=%f:%l:%m
lvimgrep /a/ b.c
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cexpr ['b.c:1: one', 'a.c:8: two']
call setqflist([], 'f')
clist!
lprevious
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cexpr ['b.c:1: one', 'a.c:8: two']
cnfile
lvimgrep /a/ b.c
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
lgetexpr ['a.c:3: x', 'b.c:6: y']
call setloclist(0, [{'filename': 'a.c', 'lnum': 4}])
close
clast
cnewer
edit b.c
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
lgetexpr ['a.c:3: x', 'b.c:6: y']
set hidden
lnext
cexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z']
close
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['b.c:1: one', 'a.c:8: two']
llist
set hidden
6
lnext
llist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
lgetexpr ['a.c:3: x', 'b.c:6: y']
set hidden
cexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z']
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cexpr ['b.c:1: one', 'a.c:8: two']
lolder
clist
cnfile
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
lgetexpr ['a.c:3: x', 'b.c:6: y']
lexpr ['a.c:7: l1', 'b.c:2: l2']
call append(0, 'added')
colder
1delete
llist
laddexpr ['a.c:1: l3']
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
lgetexpr ['a.c:3: x', 'b.c:6: y']
cc
lexpr ['a.c:7: l1', 'b.c:2: l2']
cabove
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cexpr ['b.c:1: one', 'a.c:8: two']
cc 2
clist!
vimgrep /foo/ a.c b.c
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['b.c:1: one', 'a.c:8: two']
lnext
cexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z']
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cexpr ['b.c:1: one', 'a.c:8: two']
chistory
cfirst
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z', 'junk']
vimgrep /foo/ a.c b.c
cfirst
call setqflist([{'filename': 'b.c', 'lnum': 5, 'text': 's'}], 'a')
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
lgetexpr ['a.c:3: x', 'b.c:6: y']
cdo echo line('.')
lolder
cc 2
set hidden
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
lgetexpr ['a.c:3: x', 'b.c:6: y']
lnext
cexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z']
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cgetexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z', 'junk']
lbelow
cnewer
lnext
lprevious
edit a.c
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cexpr ['b.c:1: one', 'a.c:8: two']
lexpr ['a.c:7: l1', 'b.c:2: l2']
llist
6
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['b.c:1: one', 'a.c:8: two']
cpfile
cfirst
cnext
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cgetexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z', 'junk']
lbelow
call append(0, 'added')
edit a.c
clist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['b.c:1: one', 'a.c:8: two']
cprevious
cnext
lbelow
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z', 'junk']
lbelow
llist
cc
cpfile
laddexpr ['a.c:1: l3']
set efm&
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['b.c:1: one', 'a.c:8: two']
split
clast
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
lgetexpr ['a.c:3: x', 'b.c:6: y']
lolder
cc 2
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['b.c:1: one', 'a.c:8: two']
cprevious
call setqflist([{'filename': 'b.c', 'lnum': 5, 'text': 's'}], 'a')
set efm=%f:%l:%m
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cgetexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z', 'junk']
cdo echo line('.')
lexpr ['a.c:7: l1', 'b.c:2: l2']
lbelow
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cexpr ['b.c:1: one', 'a.c:8: two']
set efm&
set efm=%f:%l:%m
lprevious
lprevious
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z', 'junk']
caddexpr ['sub/c.c:2: r']
1delete
lvimgrep /a/ b.c
close
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
lgetexpr ['a.c:3: x', 'b.c:6: y']
close
cgetexpr ['b.c:4: p', 'none', 'a.c:9: q']
split
clist
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
lgetexpr ['a.c:3: x', 'b.c:6: y']
lolder
set hidden
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
lgetexpr ['a.c:3: x', 'b.c:6: y']
chistory
2cnext
colder
clast
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cgetexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z', 'junk']
clast
set efm=%f:%l:%m
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cgetexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z', 'junk']
cabove
2cnext
3
cfirst
cc
split
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cgetexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z', 'junk']
cexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z']
lexpr ['a.c:7: l1', 'b.c:2: l2']
cprevious
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
lgetexpr ['a.c:3: x', 'b.c:6: y']
llist
3
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
cgetexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z', 'junk']
lbelow
clast
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
lgetexpr ['a.c:3: x', 'b.c:6: y']
cc
llist
lbelow
cc 2
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
lgetexpr ['a.c:3: x', 'b.c:6: y']
caddexpr ['sub/c.c:2: r']
lprevious
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
lgetexpr ['a.c:3: x', 'b.c:6: y']
6
call setloclist(0, [{'filename': 'a.c', 'lnum': 4}])
cexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z']
call append(0, 'added')
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cexpr ['b.c:1: one', 'a.c:8: two']
set efm&
lexpr ['a.c:7: l1', 'b.c:2: l2']
call setqflist([], 'f')
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
lgetexpr ['a.c:3: x', 'b.c:6: y']
cnewer
clist
cabove
lbelow
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
lgetexpr ['a.c:3: x', 'b.c:6: y']
cgetexpr ['b.c:4: p', 'none', 'a.c:9: q']
cbelow
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
cgetexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z', 'junk']
edit b.c
set efm&
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
set hidden
lgetexpr ['a.c:3: x', 'b.c:6: y']
edit b.c
3
cbelow
lolder
3
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
func E(l)
  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr, e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})
endfunc
func AU()
  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']
    exe 'au' ev '* echo "' .. ev .. '" expand("<afile>") win_gettype() winnr("$")'
  endfor
endfunc
e a.c
lgetexpr ['a.c:3: x', 'b.c:6: y']
cc 2
colder
3
3
3
wincmd w
echo bufname() line('.') col('.') winnr('$') &modified | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0})) | echo E(getqflist()) | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0})) | echo E(getloclist(0))
