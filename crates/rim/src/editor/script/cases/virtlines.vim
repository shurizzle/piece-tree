set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 5, {'virt_lines': [[['a\tb'], ['long virtual line here', 'Error']]], 'virt_lines_above': v:true, 'virt_lines_overflow': 'trunc', 'virt_text': [['t']]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 0, {'virt_lines': [], 'virt_text': [['t']]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 4, {'virt_lines': [[['→→', 'Directory'], [' ']]], 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 3, {'virt_lines': [[['abc', 'NonText'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Comment'], [' ']], [[' '], ['long virtual line here', 'Todo'], ['é', 'Directory']], [['V']]], 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'bad'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 1, {'virt_lines': [[['a\tb', 'Visual']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['a\tb'], ['日本']]], 'virt_lines_overflow': 'trunc'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 5, {'virt_lines': [[['V']], [['XY', 'Visual']]], 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'bad'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 1, {'virt_lines': [[['long virtual line here', 'Todo'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['abc'], ['é', 'Todo']], [[' ', 'Error'], ['é']]], 'virt_lines_overflow': 'trunc'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 5, {'virt_lines': [[['V', 'Visual'], ['a\tb']], [['日本', 'Visual']]], 'virt_lines_leftcol': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 0, {'virt_lines': [], 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'trunc', 'priority': 1})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 5, {'virt_lines': [[['long virtual line here', 'Directory'], ['abc', 'NonText']], [['V', 'Comment'], ['é'], [' ']], [['XY']]], 'virt_lines_above': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 1, {'virt_lines': [[['XY'], ['abc']], [[' ', 'NonText'], ['日本', 'Directory'], [' ']]], 'virt_lines_above': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 1, {'virt_lines': [[['é', 'Search'], ['é', 'Comment'], ['日本', 'NonText']], [['→→', 'Comment'], ['→→', 'Error']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['日本', 'Directory']]], 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 2, {'virt_lines': {}})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 3, {'virt_lines': [[['→→', 'Todo']]]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 3, {'virt_lines': [[[' ']]], 'virt_lines_above': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 0, {'virt_lines': {}, 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 2, {'virt_lines': [[['a\tb']], [['a\tb'], [' ', 'Visual']]]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 5, {'virt_lines': []})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 5, {'virt_lines': [], 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true, 'priority': 4096})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 0, {'virt_lines': [[[' ']]], 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 0, {'virt_lines': [[['V'], ['V'], ['abc', 'Directory']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['é']]], 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 3, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Todo'], ['日本', 'Todo']], [['V'], ['a\tb'], ['é', 'Comment']], [['a\tb']]], 'virt_lines_leftcol': v:true, 'priority': 4096})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 2, {'virt_lines': [[['V', 'Error'], ['a\tb', 'Directory']]], 'virt_lines_above': v:true, 'virt_lines_overflow': 'trunc'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 0, {'virt_lines': [], 'virt_lines_above': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 1, {'virt_lines': [[[' ', 'Search'], ['V']]], 'virt_lines_above': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 2, {'virt_lines': [[['日本', 'Visual'], [' ']]], 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 2, {'virt_lines': [[['é'], ['abc']], [['XY', 'Directory'], ['abc']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['V', 'Error']]], 'virt_lines_leftcol': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 5, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['XY', 'Search'], ['long virtual line here']]], 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 4, {'virt_lines': [[['→→', 'Visual']]], 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 2, {'virt_lines': [[['日本'], ['a\tb', 'Comment'], [' ']], [['XY', 'Directory']], [[' ', 'Directory']]], 'virt_lines_leftcol': v:true, 'priority': 1})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 3, {'virt_lines': [[['long virtual line here'], ['XY']], [['日本']], [['abc'], [' ', 'Search'], [' ']]], 'virt_lines_overflow': 'bad', 'priority': 100, 'virt_text': [['t']]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 3, {'virt_lines': [], 'virt_lines_leftcol': v:true, 'virt_text': [['t']]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 5, {'virt_lines': [], 'priority': 100})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 5, {'virt_lines': [[['abc', 'Comment'], ['é']], [['a\tb', 'Comment'], ['XY'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Error']]], 'virt_lines_leftcol': v:true, 'virt_text': [['t']]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 1, {'virt_lines': [[['long virtual line here'], ['é', 'Directory'], ['long virtual line here']]], 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll', 'virt_text': [['t']]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 3, {'virt_lines': [[['XY']]]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 0, {'virt_lines': [[['→→']]]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 0, {'virt_lines': [[['日本'], ['a\tb', 'NonText'], ['→→', 'Error']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ']]]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 5, {'virt_lines': [], 'virt_lines_above': v:true, 'priority': 100, 'virt_text': [['t']]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 1, {'virt_lines': [[['V'], ['V'], ['long virtual line here', 'Directory']], [['V']]], 'priority': 4096})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 5, {'virt_lines': [[['V'], ['V', 'Error']], [[' ', 'Error'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Search']]], 'virt_lines_overflow': 'scroll', 'priority': 100})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 4, {'virt_lines': [], 'virt_lines_above': v:true, 'virt_lines_overflow': 'bad'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 4, {'virt_lines': [1]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 3, {'virt_lines': [[['a\tb', 'Directory'], ['XY', 'Search'], ['日本', 'Directory']], [['abc'], ['XY', 'Visual']], [['é'], ['abc', 'Visual'], ['XY']]]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 1, {'virt_lines': [1], 'priority': 4096})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 0, {'virt_lines': [[['V', 'Visual'], [' '], ['→→']], [[' ', 'Search'], ['é'], ['V', 'Visual']], [['é']]], 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 1, {'virt_lines': [1], 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'trunc', 'priority': 1})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 1, {'virt_lines': [[['XY', 'Comment'], ['é', 'Comment'], ['XY', 'Visual']], [['é', 'Comment'], ['V']], [['V'], ['日本']]], 'virt_lines_above': v:true, 'virt_text': [['t']]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 4, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Directory']]], 'priority': 1})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 4, {'virt_lines': {}, 'virt_lines_above': v:true, 'virt_lines_overflow': 'bad', 'virt_text': [['t']]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 4, {'virt_lines': [[[' '], ['a\tb']], [['é'], ['V', 'Search'], ['long virtual line here', 'Comment']]], 'virt_lines_leftcol': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 3, {'virt_lines': [[['日本']], [['abc'], ['abc', 'Visual']], [['XY'], ['é'], ['long virtual line here', 'Visual']]], 'virt_lines_above': v:true, 'virt_lines_overflow': 'bad', 'priority': 1})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 0, {'virt_lines': [[[' ', 'Search']]]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 1, {'virt_lines': [], 'virt_lines_above': v:true, 'priority': 100})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 2, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Directory'], ['V'], ['→→', 'NonText']]]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 2, {'virt_lines': 'x', 'virt_lines_overflow': 'bad'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 3, {'virt_lines': [], 'virt_lines_above': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 0, {'virt_lines': [[[' ']]], 'virt_lines_above': v:true, 'priority': 4096})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 5, {'virt_lines': [[['long virtual line here']], [['a\tb'], ['V']]], 'virt_lines_overflow': 'bad', 'virt_text': [['t']]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 3, {'virt_lines': [[['a\tb', 'NonText']]], 'virt_lines_above': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Error']]]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 0, {'virt_lines': [[['日本', 'Todo'], [' ', 'Directory']]], 'virt_lines_above': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 1, {'virt_lines': [[['long virtual line here'], ['日本', 'Comment'], ['é']], [['abc']]], 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 3, {'virt_lines': [[['é'], ['XY']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['日本']], [['V'], [' ']]]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 2, {'virt_lines': [], 'virt_lines_overflow': 'scroll'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 2, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['日本'], ['XY', 'Comment'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['XY']]], 'virt_lines_above': v:true, 'priority': 100})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 0, {'virt_lines': [[['日本', 'Error']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Visual']]], 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'bad'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 4, {'virt_lines': [[['long virtual line here', 'Visual'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Directory'], [' ']], [['V', 'Search'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Error'], ['a\tb', 'Visual']]], 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'trunc'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 4, {'virt_lines': []})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 4, {'virt_lines': [[['é', 'Search']]], 'virt_lines_above': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 2, {'virt_lines': [[['a\tb', 'Todo'], ['abc', 'Error']], [['a\tb']], [['long virtual line here', 'Directory'], ['V', 'NonText'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Comment']]], 'priority': 1})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 1, {'virt_lines': [[['long virtual line here'], ['V'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Visual']], [[' '], ['→→']]]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 1, {'virt_lines': [[['é']], [[' ', 'Visual'], ['日本'], ['é']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['XY']]], 'virt_lines_above': v:true, 'priority': 100})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 0, {'virt_lines': [], 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 5, {'virt_lines': [[['abc'], ['long virtual line here']], [['abc']], [['abc'], ['a\tb']]], 'virt_text': [['t']]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 2, {'virt_lines': [], 'virt_lines_overflow': 'scroll'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 1, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['a\tb', 'Error']], [[' ']], [[' ', 'Directory']]], 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'bad'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 5, {'virt_lines': [[['XY'], [' ', 'Directory']], [['a\tb'], ['abc']], [['日本', 'Todo'], ['V'], ['V']]], 'priority': 100})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 1, {'virt_lines': [[['abc'], ['日本', 'Directory']], [['XY', 'NonText'], ['a\tb', 'Directory']]], 'virt_lines_leftcol': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 1, {'virt_lines': [[[' ', 'Search']], [['long virtual line here'], ['日本', 'NonText'], ['abc']], [['XY', 'Directory'], ['a\tb', 'Comment'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'virt_lines_above': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 3, {'virt_lines': [1], 'priority': 1, 'virt_text': [['t']]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 1, {'virt_lines': [[['é'], ['long virtual line here']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Todo'], ['XY']]], 'virt_lines_leftcol': v:true, 'priority': 1, 'virt_text': [['t']]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 3, {'virt_lines': [[[' ', 'Visual'], ['abc', 'Comment']]], 'virt_lines_overflow': 'bad', 'priority': 4096})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 0, {'virt_lines': [], 'virt_lines_leftcol': v:true, 'priority': 4096})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 0, {'virt_lines': []})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 5, {'virt_lines': [[['XY'], ['→→']], [['abc']]], 'virt_lines_overflow': 'bad'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 5, {'virt_lines': [[['a\tb']]], 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 5, {'virt_lines': [], 'priority': 100})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 3, {'virt_lines': [[['long virtual line here', 'Directory'], ['V', 'NonText']], [['V', 'Comment'], ['a\tb', 'Visual']]], 'virt_lines_leftcol': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 3, {'virt_lines': [], 'virt_lines_overflow': 'trunc'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 4, {'virt_lines': [['x']], 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true, 'virt_text': [['t']]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 2, {'virt_lines': [[['é'], ['a\tb', 'Error'], ['é']], [['XY', 'Comment'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['é', 'Comment'], ['abc'], ['XY']]], 'virt_lines_above': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 0, {'virt_lines': 'x', 'virt_lines_leftcol': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 4, {'virt_lines': []})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 1, {'virt_lines': [[['→→', 'NonText'], ['a\tb', 'Comment']]]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 4, {'virt_lines': [[[' ', 'Todo']]], 'priority': 4096, 'virt_text': [['t']]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 2, {'virt_lines': [[['é', 'Comment'], ['XY', 'Error']]], 'virt_lines_overflow': 'trunc', 'virt_text': [['t']]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 4, {'virt_lines': [], 'virt_lines_above': v:true, 'priority': 4096})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 1, {'virt_lines': [[['é']], [['XY', 'Visual'], ['V'], [' ']]], 'priority': 100})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 4, {'virt_lines': [['x']], 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true, 'priority': 4096})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 2, {'virt_lines': [[[' ']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['é', 'Directory']]]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 1, {'virt_lines': [], 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 1, {'virt_lines': [[['XY']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Error']], [['日本'], ['XY']]], 'virt_lines_above': v:true, 'virt_lines_overflow': 'bad'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 5, {'virt_lines': [], 'priority': 4096})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 5, {'virt_lines': [[['日本', 'Directory']], [['long virtual line here', 'Todo'], ['abc', 'Search']]], 'virt_lines_leftcol': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 1, {'virt_lines': [[['XY', 'Directory'], ['a\tb']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['XY']], [['XY', 'Search'], [' ']]], 'virt_lines_overflow': 'trunc', 'virt_text': [['t']]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 3, {'virt_lines': [[['long virtual line here'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Todo']], [['a\tb'], ['XY'], ['XY', 'Comment']]], 'virt_lines_leftcol': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 2, {'virt_lines': [], 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 3, {'virt_lines': [], 'virt_lines_overflow': 'trunc', 'priority': 4096})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 4, {'virt_lines': [[['V', 'Visual']], [['long virtual line here', 'Error'], ['V', 'NonText']]], 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 0, {'virt_lines': []})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 3, {'virt_lines': [[['XY', 'Search'], ['XY']]], 'virt_lines_leftcol': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 5, {'virt_lines': [[['→→']]], 'virt_lines_above': v:true, 'priority': 1})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 1, {'virt_lines': [[['abc'], ['XY', 'Visual']], [[' ', 'Comment']]], 'virt_lines_leftcol': v:true, 'virt_text': [['t']]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 1, {'virt_lines': [[['V', 'Directory'], ['long virtual line here', 'Error']]]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 1, {'virt_lines': [], 'virt_lines_above': v:true, 'virt_text': [['t']]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 1, {'virt_lines': [], 'virt_lines_above': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 5, {'virt_lines': [[['é'], ['→→', 'NonText'], ['long virtual line here', 'Error']], [['é'], ['XY', 'Todo'], ['→→']]], 'virt_lines_leftcol': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 3, {'virt_lines': [[['a\tb']]], 'virt_lines_overflow': 'bad'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 5, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ'], [' ']], [['long virtual line here', 'Error'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['V']]], 'virt_lines_leftcol': v:true, 'priority': 4096})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 3, {'virt_lines': [[['abc'], ['long virtual line here'], ['XY']], [['é', 'Search']], [['日本']]]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 3, {'virt_lines': [[['é', 'Comment'], ['a\tb']]]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 2, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Visual'], ['abc']]], 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 1, {'virt_lines': [], 'virt_lines_above': v:true, 'virt_text': [['t']]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 1, {'virt_lines': []})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 2, {'virt_lines': [], 'virt_lines_above': v:true, 'priority': 100, 'virt_text': [['t']]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 2, {'virt_lines': [[['long virtual line here', 'Todo'], ['é']]], 'virt_lines_overflow': 'scroll', 'priority': 4096})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 3, {'virt_lines': [[['V']], [['é', 'Directory'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Error']]], 'virt_lines_leftcol': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 0, {'virt_lines': [[['abc'], [' ']], [['V']]], 'virt_lines_leftcol': v:true, 'priority': 1})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 0, {'virt_lines': []})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 3, {'virt_lines': [[[' '], ['V', 'Comment']], [['abc', 'NonText']], [['XY'], ['日本', 'Directory'], ['abc']]], 'virt_lines_above': v:true, 'virt_text': [['t']]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 2, {'virt_lines': [], 'virt_lines_overflow': 'scroll', 'virt_text': [['t']]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 2, {'virt_lines': [], 'virt_lines_above': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 5, {'virt_lines': [], 'virt_text': [['t']]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 1, {'virt_lines': [[['a\tb']], [['abc'], ['long virtual line here']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Comment']]], 'virt_lines_overflow': 'scroll', 'priority': 4096, 'virt_text': [['t']]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 2, {'virt_lines': [[['日本'], ['→→'], ['abc', 'NonText']], [['é'], ['a\tb']], [['XY'], ['é'], ['XY', 'NonText']]], 'virt_lines_above': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 2, {'virt_lines': {}, 'virt_lines_leftcol': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 1, {'virt_lines': [[['→→']]], 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true, 'virt_text': [['t']]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 5, {'virt_lines': [], 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true, 'virt_text': [['t']]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'NonText'], ['XY'], ['V', 'Search']]], 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true, 'priority': 100})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 0, {'virt_lines': [[['é', 'Directory']], [['XY'], ['long virtual line here'], ['日本']], [['日本'], ['a\tb', 'Todo'], ['abc']]], 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll', 'priority': 4096})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 4, {'virt_lines': [[[' ', 'Todo'], ['a\tb', 'Search'], ['a\tb', 'Directory']], [[' '], ['→→', 'Visual']], [['V', 'Directory']]], 'priority': 100})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 1, {'virt_lines': [[['long virtual line here', 'Search'], ['XY', 'Todo']], [['a\tb']], [['V', 'Todo'], ['日本', 'Comment']]], 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'trunc', 'virt_text': [['t']]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 1, {'virt_lines': [[['é'], ['long virtual line here', 'Error']], [['XY', 'Error'], ['long virtual line here', 'Error'], ['long virtual line here']], [['V'], [' '], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Error']]], 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll', 'virt_text': [['t']]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 4, {'virt_lines': [[['→→'], [' ', 'Visual']], [['é', 'Directory'], ['日本', 'Visual'], ['é', 'Comment']]], 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 2, {'virt_lines': [[[' ', 'Directory'], [' ', 'NonText']]], 'virt_lines_overflow': 'trunc', 'priority': 100})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 1, {'virt_lines': [[[' ', 'Visual'], ['→→']], [['abc']]], 'priority': 1})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 2, {'virt_lines': [[['→→', 'Comment'], ['→→', 'NonText'], ['日本']]], 'virt_lines_above': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 3, {'virt_lines': [[['é'], ['a\tb'], ['V']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['long virtual line here', 'Todo'], ['日本']], [['long virtual line here']]], 'virt_text': [['t']]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 3, {'virt_lines': [], 'virt_lines_overflow': 'bad', 'priority': 100})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 1, {'virt_lines': {}, 'virt_lines_above': v:true, 'virt_text': [['t']]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 1, {'virt_lines': [[['é', 'Visual'], ['é', 'Search']], [['XY'], ['XY'], ['long virtual line here', 'Visual']]], 'virt_lines_above': v:true, 'priority': 4096})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 5, {'virt_lines': [], 'virt_text': [['t']]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 1, {'virt_lines': [[['abc'], ['日本', 'NonText'], ['abc']], [[' ', 'NonText'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']]]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 3, {'virt_lines': [[['→→']], [['→→', 'Directory'], [' ', 'Comment'], ['→→', 'Comment']]], 'priority': 4096})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 2, {'virt_lines': [], 'virt_lines_above': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 4, {'virt_lines': [], 'virt_text': [['t']]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 4, {'virt_lines': [], 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'bad'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 4, {'virt_lines': [[['日本'], [' ', 'Comment']]], 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 4, {'virt_lines': [[['→→'], ['long virtual line here']]], 'virt_lines_leftcol': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 2, {'virt_lines': [[[' '], ['a\tb'], ['a\tb', 'Directory']], [['→→', 'Search']]], 'virt_lines_leftcol': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 5, {'virt_lines': [1], 'virt_lines_above': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 1, {'virt_lines': [[['a\tb', 'Search'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Search'], ['é', 'Error']], [['é'], ['→→'], [' ']]], 'virt_lines_leftcol': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 0, {'virt_lines': [[['日本'], ['long virtual line here']]], 'virt_text': [['t']]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 5, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['V', 'NonText']]], 'virt_lines_above': v:true, 'virt_text': [['t']]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 1, {'virt_lines': [], 'virt_text': [['t']]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 3, {'virt_lines': [[['a\tb', 'Error'], ['V', 'NonText'], ['abc']], [['é']]], 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll', 'priority': 100})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 3, {'virt_lines': []})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 0, {'virt_lines': [], 'virt_lines_above': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 1, {'virt_lines': [[['a\tb']], [['XY', 'Directory'], ['→→', 'Error'], ['V']]], 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true, 'priority': 1})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 3, {'virt_lines': [[['long virtual line here', 'Search'], ['V', 'Search'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Error']], [['V', 'NonText'], ['XY', 'Error'], ['日本']]], 'virt_lines_above': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 1, {'virt_lines': [[['→→'], ['é', 'NonText']], [[' ']], [['V'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['V', 'Todo']]], 'virt_lines_above': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 5, {'virt_lines': [[['XY', 'Error'], ['é'], [' ', 'NonText']], [[' ']], [['日本'], ['→→', 'Visual'], ['V']]], 'priority': 1, 'virt_text': [['t']]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 3, {'virt_lines': [[['V', 'NonText'], ['XY', 'Visual']], [['日本', 'Todo']], [['→→']]], 'virt_lines_leftcol': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 3, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Search'], ['V'], ['long virtual line here', 'Directory']]], 'virt_lines_overflow': 'scroll', 'priority': 100})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 3, {'virt_lines': [[['é', 'NonText'], [' '], ['日本', 'Comment']]], 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 0, {'virt_lines': [[[' ', 'Error']], [['→→', 'NonText'], ['long virtual line here', 'Comment'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['日本'], [' ', 'Search']]]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 5, {'virt_lines': [[[' ', 'Error'], ['é']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Search'], ['日本'], ['long virtual line here', 'NonText']]], 'virt_lines_overflow': 'scroll'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 4, {'virt_lines': [], 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll', 'priority': 1})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 2, {'virt_lines': [], 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true, 'priority': 4096, 'virt_text': [['t']]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 2, {'virt_lines': [[['日本']], [['long virtual line here'], ['V', 'Directory']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'virt_lines_above': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 5, {'virt_lines': [[['abc']]]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 4, {'virt_lines': []})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 2, {'virt_lines': [], 'virt_lines_leftcol': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 2, {'virt_lines': []})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 3, {'virt_lines': [[['a\tb'], ['abc']], [['a\tb'], ['V'], ['V']]], 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true, 'priority': 4096})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 2, {'virt_lines': 'x', 'virt_lines_above': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 4, {'virt_lines': [[['é', 'Directory'], ['é']], [[' '], ['é'], ['a\tb']]], 'virt_lines_leftcol': v:true, 'priority': 100})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 2, {'virt_lines': [[['abc'], ['日本'], ['long virtual line here']]], 'virt_lines_leftcol': v:true, 'priority': 1})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 1, {'virt_lines': [[['a\tb', 'NonText'], ['a\tb', 'NonText']], [[' '], [' ', 'Search'], ['a\tb', 'NonText']], [['→→'], ['a\tb', 'Directory']]], 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 3, {'virt_lines': [], 'virt_lines_overflow': 'bad', 'priority': 4096, 'virt_text': [['t']]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 4, {'virt_lines': {}, 'virt_lines_above': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 4, {'virt_lines': [[['XY'], ['a\tb', 'Error']], [['V'], ['é'], ['long virtual line here', 'Directory']]], 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true, 'virt_text': [['t']]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 2, {'virt_lines': [['x']], 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'bad'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 2, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['a\tb', 'Todo'], ['日本']]], 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 4, {'virt_lines': [[['abc']]], 'priority': 100})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 3, {'virt_lines': [], 'virt_lines_overflow': 'trunc', 'virt_text': [['t']]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 5, {'virt_lines': [[[' ']]], 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true, 'virt_text': [['t']]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 1, {'virt_lines': [[[' ', 'Visual'], ['a\tb']]], 'virt_lines_overflow': 'bad'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 4, {'virt_lines': [['x']], 'virt_lines_above': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 0, {'virt_lines': [[['XY', 'Error'], ['abc'], ['long virtual line here', 'Error']], [['→→', 'Directory']], [['日本', 'NonText'], ['→→']]]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Error'], [' ', 'Comment']], [[' ']], [['V', 'Comment'], ['日本'], ['日本', 'Error']]], 'priority': 4096})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 2, {'virt_lines': [[['日本'], ['V', 'Comment']], [[' ', 'Visual'], ['long virtual line here', 'Directory'], ['XY']], [['abc']]], 'virt_lines_above': v:true, 'virt_lines_overflow': 'trunc'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 4, {'virt_lines': {}, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 5, {'virt_lines': []})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 5, {'virt_lines': [[['abc', 'NonText'], ['XY']]], 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'trunc', 'virt_text': [['t']]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 5, {'virt_lines': [], 'virt_lines_overflow': 'bad'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 2, {'virt_lines': 'x', 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll', 'virt_text': [['t']]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 2, {'virt_lines': [], 'priority': 4096})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 0, {'virt_lines': [[['a\tb'], ['abc'], ['日本']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Error'], ['abc'], ['XY', 'Comment']], [[' '], ['é', 'Error'], ['→→']]], 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 4, {'virt_lines': [], 'virt_text': [['t']]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 3, {'virt_lines': [[['→→'], ['日本', 'Todo'], ['XY', 'Error']], [['long virtual line here'], ['long virtual line here']]], 'virt_lines_leftcol': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 5, {'virt_lines': [], 'virt_text': [['t']]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 1, {'virt_lines': [[['é']]], 'virt_lines_overflow': 'scroll', 'priority': 1})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 2, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['XY', 'Error'], ['日本']]], 'virt_lines_leftcol': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 2, {'virt_lines': [[['XY', 'Comment'], ['XY', 'Comment'], ['V', 'Directory']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['long virtual line here', 'NonText'], ['日本', 'Todo']], [['é', 'Directory'], ['é', 'Comment'], ['日本', 'Directory']]], 'virt_lines_overflow': 'trunc', 'virt_text': [['t']]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 1, {'virt_lines': [], 'virt_lines_leftcol': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 3, {'virt_lines': [], 'virt_lines_above': v:true, 'priority': 1})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 3, {'virt_lines': [['x']], 'virt_lines_above': v:true, 'virt_lines_overflow': 'bad'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 0, {'virt_lines': [[['long virtual line here', 'Search'], ['abc'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Visual']], [[' ', 'Error'], ['→→', 'Todo'], ['long virtual line here']]], 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'trunc', 'priority': 100})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 5, {'virt_lines': {}, 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll', 'priority': 1})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 0, {'virt_lines': [], 'priority': 4096})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 3, {'virt_lines': [[['V']]]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 0, {'virt_lines': [['x']], 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 0, {'virt_lines': [], 'virt_lines_above': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 0, {'virt_lines': [], 'virt_lines_overflow': 'bad', 'priority': 4096})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 4, {'virt_lines': [], 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true, 'priority': 1, 'virt_text': [['t']]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 4, {'virt_lines': [[['a\tb', 'Directory'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'priority': 4096})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 3, {'virt_lines': [], 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'trunc'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 0, {'virt_lines': [[[' '], ['V', 'NonText'], ['→→', 'Comment']]]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 3, {'virt_lines': [[['V'], [' ']]]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 0, {'virt_lines': [], 'virt_text': [['t']]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 0, {'virt_lines': [[['→→', 'Error'], ['é']], [['→→'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'NonText'], ['V']]], 'virt_lines_above': v:true, 'virt_lines_overflow': 'trunc'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 4, {'virt_lines': [[['long virtual line here']]], 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll', 'priority': 4096, 'virt_text': [['t']]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 0, {'virt_lines': [[[' '], [' ']]], 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 3, {'virt_lines': [[['V', 'Error']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Visual'], ['abc']], [['long virtual line here'], ['abc']]], 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 4, {'virt_lines': [[['long virtual line here', 'Directory'], ['→→', 'Directory']], [['XY'], ['日本', 'NonText'], [' ']]], 'virt_text': [['t']]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 4, {'virt_lines': []})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 2, {'virt_lines': {}})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 5, {'virt_lines': [[['日本'], [' ', 'Comment']], [['日本', 'NonText']], [['→→']]], 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true, 'priority': 100})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 3, {'virt_lines': [[['a\tb'], ['XY', 'Error']], [['XY'], ['long virtual line here'], ['a\tb', 'Error']], [['abc']]], 'priority': 1})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 5, {'virt_lines': [[[' ', 'Error']], [['a\tb'], ['日本', 'Todo']]], 'priority': 100})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 0, {'virt_lines': [], 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'trunc', 'priority': 4096})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 0, {'virt_lines': []})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 1, {'virt_lines': [[['é'], ['XY', 'Error']], [['→→']], [['é', 'NonText']]], 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 2, {'virt_lines': [], 'virt_lines_overflow': 'trunc', 'priority': 4096})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 5, {'virt_lines': [[['V', 'Search'], ['é', 'NonText']]], 'virt_lines_leftcol': v:true, 'priority': 1, 'virt_text': [['t']]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 1, {'virt_lines': []})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 4, {'virt_lines': []})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 0, {'virt_lines': [[['a\tb'], ['long virtual line here']], [[' '], ['V'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['→→', 'Visual'], ['→→']]], 'virt_lines_above': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 1, {'virt_lines': [[['é', 'Directory']]], 'virt_lines_overflow': 'trunc', 'virt_text': [['t']]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 4, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ'], [' ', 'Todo'], ['XY']], [['V', 'Todo'], ['a\tb']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['XY']]], 'virt_lines_leftcol': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 0, {'virt_lines': [[['V']], [[' '], ['é']]]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 4, {'virt_lines': [[['XY'], ['→→'], [' ', 'Directory']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Error'], ['abc', 'NonText']], [['long virtual line here'], ['→→'], ['→→']]], 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true, 'virt_text': [['t']]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 4, {'virt_lines': [[['abc', 'Comment'], ['é'], [' ']]], 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'bad', 'priority': 1})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 1, {'virt_lines': [[['long virtual line here']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['long virtual line here'], ['a\tb']]]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 3, {'virt_lines': [], 'virt_lines_above': v:true, 'virt_lines_overflow': 'trunc'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 5, {'virt_lines': [[['XY'], ['abc', 'Visual']]], 'virt_lines_overflow': 'bad', 'virt_text': [['t']]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 3, {'virt_lines': [[['long virtual line here'], [' ']], [[' '], ['XY', 'Visual']], [['a\tb', 'Visual']]], 'virt_lines_above': v:true, 'virt_lines_overflow': 'trunc', 'priority': 1})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 5, {'virt_lines': [[['abc', 'Visual']], [['日本'], ['a\tb'], ['XY']]]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 4, {'virt_lines': [[['XY'], ['日本'], ['abc']]], 'virt_lines_leftcol': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 1, {'virt_lines': [[['abc'], ['abc']], [['日本'], ['V', 'Search']]], 'virt_lines_leftcol': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 0, {'virt_lines': []})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 1, {'virt_lines': [], 'priority': 1, 'virt_text': [['t']]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 5, {'virt_lines': [], 'virt_text': [['t']]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 0, {'virt_lines': [[['V'], ['V']]], 'virt_text': [['t']]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 4, {'virt_lines': [[['XY', 'Error'], ['é']]], 'virt_lines_leftcol': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 2, {'virt_lines': [[['V', 'Comment']], [['日本', 'Error'], ['abc'], ['a\tb']]], 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 2, {'virt_lines': [[['long virtual line here'], ['→→']], [['é', 'Directory'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['long virtual line here', 'Visual']], [[' ']]], 'priority': 100})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 4, {'virt_lines': [[['→→'], ['V', 'NonText']], [['é', 'Search'], ['long virtual line here', 'Visual'], ['V', 'NonText']], [['long virtual line here', 'Comment'], ['XY', 'Error'], ['a\tb', 'Search']]], 'virt_lines_above': v:true, 'virt_text': [['t']]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 4, {'virt_lines': [[['a\tb']], [[' ']], [['V'], ['日本', 'Todo'], ['a\tb', 'Search']]], 'virt_lines_above': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 5, {'virt_lines': [[['abc', 'Error']], [['→→', 'NonText'], ['long virtual line here', 'Comment'], ['日本']], [['a\tb']]]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 4, {'virt_lines': {}, 'virt_lines_overflow': 'trunc', 'priority': 100})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 2, {'virt_lines': [], 'virt_text': [['t']]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 0, {'virt_lines': [[['a\tb']]], 'virt_lines_leftcol': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 5, {'virt_lines': [], 'virt_lines_above': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 3, {'virt_lines': [[['abc', 'Visual'], ['日本', 'Search']], [[' ', 'Directory'], ['→→']]], 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'bad', 'priority': 1})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 4, {'virt_lines': [[['a\tb', 'Comment'], ['V', 'NonText']], [['V', 'Comment'], ['V', 'Error']]]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 4, {'virt_lines': [[['→→'], ['long virtual line here', 'Comment'], ['日本']], [['XY']], [['é', 'Comment'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ'], [' ']]], 'virt_lines_leftcol': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Todo']], [[' '], ['XY']], [['a\tb']]], 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 4, {'virt_lines': [[['a\tb', 'Comment'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Search'], ['XY', 'NonText']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Visual']], [['XY', 'Search']]], 'virt_lines_above': v:true, 'priority': 100})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 3, {'virt_lines': [], 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'trunc'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 3, {'virt_lines': [], 'virt_lines_leftcol': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 1, {'virt_lines': [[['XY', 'Search'], [' ', 'Todo']]], 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 4, {'virt_lines': [[[' '], ['→→', 'NonText'], ['abc', 'Directory']]], 'priority': 1})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 3, {'virt_lines': 'x', 'virt_lines_above': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 4, {'virt_lines': [[['é'], ['long virtual line here'], [' ']]], 'virt_lines_above': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 3, {'virt_lines': []})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 3, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['a\tb'], ['long virtual line here', 'Search']]], 'virt_lines_leftcol': v:true, 'priority': 4096})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 3, {'virt_lines': [[[' ', 'Todo'], ['long virtual line here', 'Comment'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Visual']], [['→→'], ['→→']], [['XY']]]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 3, {'virt_lines': [[['→→'], ['a\tb', 'Comment']], [['a\tb'], ['V'], ['日本', 'NonText']], [[' ']]], 'virt_lines_above': v:true, 'priority': 100})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 0, {'virt_lines': [[['V'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'trunc', 'priority': 100})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 4, {'virt_lines': [[['long virtual line here'], ['a\tb', 'Error']]], 'virt_lines_above': v:true, 'virt_lines_overflow': 'bad', 'virt_text': [['t']]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 0, {'virt_lines': [[['abc', 'NonText'], ['abc'], ['a\tb']]], 'virt_lines_leftcol': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 5, {'virt_lines': 'x', 'virt_lines_overflow': 'scroll', 'priority': 4096})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 3, {'virt_lines': [[['日本', 'Error'], ['XY', 'Directory'], ['abc']]], 'virt_lines_above': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 0, {'virt_lines': [[['a\tb'], ['abc', 'Search']], [['日本'], ['a\tb']]], 'virt_lines_leftcol': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 2, {'virt_lines': [1], 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll', 'priority': 100})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 0, {'virt_lines': [[['→→', 'NonText']], [['V'], ['a\tb', 'Directory'], ['abc']], [['long virtual line here']]], 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'trunc'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 2, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'virt_lines_leftcol': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 3, {'virt_lines': [], 'virt_lines_above': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 3, {'virt_lines': [[[' ', 'Comment'], ['a\tb']], [['long virtual line here'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Error'], ['→→']], [['abc'], ['a\tb', 'Todo']]], 'virt_lines_above': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 1, {'virt_lines': [[['é', 'Todo']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['a\tb', 'Error'], ['V']], [['a\tb', 'Directory']]], 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 3, {'virt_lines': [], 'virt_lines_above': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 0, {'virt_lines': [[['→→'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'NonText']]], 'virt_lines_above': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 4, {'virt_lines': [], 'priority': 100})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 4, {'virt_lines': [[['a\tb'], ['日本', 'Todo'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 5, {'virt_lines': [[['abc', 'Comment']]], 'virt_lines_overflow': 'trunc'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 3, {'virt_lines': [[['日本'], ['V']], [['→→'], ['abc']]]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 0, {'virt_lines': [[['→→', 'Search']]], 'virt_lines_overflow': 'bad', 'priority': 1})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 5, {'virt_lines': [[['a\tb', 'Error'], ['日本'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'priority': 4096})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 0, {'virt_lines': {}, 'virt_text': [['t']]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 3, {'virt_lines': [[['a\tb']]], 'virt_lines_above': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 2, {'virt_lines': [], 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 0, {'virt_lines': [[['XY', 'Error'], ['abc', 'Directory']], [['abc'], ['é']]], 'priority': 1})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 4, {'virt_lines': [[['a\tb', 'NonText']], [['é'], ['abc', 'Directory'], ['abc', 'Visual']], [['V', 'Directory'], ['V', 'Todo'], [' ']]], 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 5, {'virt_lines': [[['a\tb', 'Todo']], [['V'], ['a\tb'], ['abc', 'Directory']], [['é'], [' ', 'Directory'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'virt_text': [['t']]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 1, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['XY']]], 'virt_lines_above': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 4, {'virt_lines': [], 'virt_lines_leftcol': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 2, {'virt_lines': [1], 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll', 'virt_text': [['t']]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 4, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['→→', 'Comment']]], 'virt_lines_above': v:true, 'virt_lines_overflow': 'trunc', 'priority': 1})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 2, {'virt_lines': [[['日本', 'NonText'], ['abc'], ['→→', 'Error']], [['日本'], ['abc'], ['é']]], 'virt_lines_above': v:true, 'virt_text': [['t']]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 2, {'virt_lines': [[['long virtual line here', 'NonText']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'priority': 1})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 4, {'virt_lines': [[['abc'], [' ', 'Visual'], ['long virtual line here', 'Comment']]], 'priority': 100})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 2, {'virt_lines': [[['a\tb', 'NonText'], ['é'], ['long virtual line here']], [['XY', 'Comment'], ['a\tb']]]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 4, {'virt_lines': [[['abc'], [' ']], [['long virtual line here'], ['a\tb', 'Search'], [' ']]]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 1, {'virt_lines': []})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 2, {'virt_lines': [[['V'], ['abc', 'Visual']], [['long virtual line here', 'Visual']]], 'priority': 100})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 4, 4, {'virt_lines': [], 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll', 'priority': 100})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 3, {'virt_lines': [[['é', 'Visual'], ['é']], [['日本', 'Comment']]], 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 3, 5, {'virt_lines': [[['→→'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Error']]], 'priority': 100})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Todo']]], 'virt_lines_above': v:true, 'virt_lines_overflow': 'trunc'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', '', 'last'])
function! Canon(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
function! Try(F) abort
  try
    return a:F()
  catch
    return v:exception
  endtry
endfunction
let g:ns = nvim_create_namespace('t')
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 3, {'virt_lines': [[['XY']], [['→→', 'Error']]], 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'trunc'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 1, {'virt_lines': []})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 0, {'virt_lines': [[['a\tb', 'Todo'], ['XY', 'Visual']], [['abc']], [['a\tb'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll', 'priority': 1, 'virt_text': [['t']]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', '日本語 text', 'x', 'tab	here	x'])
resize 8
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['long virtual line here', 'Search'], ['XY', 'Directory']], [['XY', 'Comment'], [' ', 'Todo']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['é'], ['V', 'Directory'], ['a\tb']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Error']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! H"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! gg"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', 'tab	here	x', '', '  indented'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['→→', 'Search']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(4, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zz"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', '日本語 text'])
resize 6
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['XY']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[[' '], ['long virtual line here']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Visual'], ['日本']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['日本'], ['abc']], [[' ', 'Todo'], ['a\tb', 'Error'], ['V', 'Directory']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! L"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zb"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', ''])
vsplit
vertical resize 40
resize 14
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['V', 'Search'], ['→→']], [['é'], ['V']], [['long virtual line here']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Todo'], ['a\tb']], [['→→']], [['a\tb', 'Directory']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! L"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'tab	here	x', '  indented', '日本語 text'])
vsplit
vertical resize 20
resize 8
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['é'], ['abc'], ['a\tb', 'Comment']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Directory']], [['a\tb', 'Search'], ['é'], ['abc']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(4, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(4, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! gg"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', 'alpha beta gamma delta epsilon zeta eta theta', 'x', '日本語 text', ''])
vsplit
vertical resize 40
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['abc', 'Visual']], [['日本']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
call cursor(4, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! k"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', 'alpha beta', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 20
resize 8
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['long virtual line here', 'Comment'], [' '], ['V']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['V'], [' '], ['abc']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['→→', 'Visual'], ['XY', 'Error']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zt"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', 'x', 'tab	here	x', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 40
resize 10
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['abc', 'Directory']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['a\tb', 'NonText']], [['abc'], ['XY', 'Visual']], [[' '], ['→→'], [' ']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-u>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-d>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! H"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', 'alpha beta', '日本語 text', ''])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['abc'], ['日本', 'Error']], [['日本', 'Directory']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['é'], ['a\tb'], ['→→', 'Search']], [['é', 'Error']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(4, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', 'alpha beta'])
vsplit
vertical resize 30
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['日本', 'Todo'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['→→'], ['V', 'Search']], [['abc']], [['abc'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['V', 'Error']], [['→→', 'NonText']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['→→', 'Directory'], ['V', 'Visual']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 3\<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', 'alpha beta'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[[' '], ['a\tb', 'Error'], ['long virtual line here']], [['long virtual line here', 'Error'], ['V'], ['XY', 'NonText']], [['a\tb', 'Error'], ['a\tb', 'NonText'], ['V']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['V', 'Visual'], ['a\tb'], ['é', 'Search']], [['é'], ['→→']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['é', 'Error']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zt"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', ''])
vsplit
vertical resize 12
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['日本', 'Todo']], [['XY', 'Directory'], ['XY'], ['日本']], [['V']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Search'], ['V', 'Error']], [['日本', 'Comment'], ['日本']]], 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! H"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', '', 'alpha beta gamma delta epsilon zeta eta theta', '日本語 text'])
resize 6
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[[' ', 'Visual']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['é'], ['abc']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['abc'], ['XY', 'Comment']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['XY'], ['é', 'Comment']], [['abc'], [' ', 'NonText']], [['V', 'Search'], ['→→'], ['abc', 'Search']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(4, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', 'alpha beta gamma delta epsilon zeta eta theta'])
resize 8
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['long virtual line here', 'NonText'], ['a\tb']], [['XY'], ['abc', 'NonText']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['é'], ['日本']], [[' ', 'Directory'], ['→→', 'Search']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['abc', 'Error']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['a\tb'], ['XY', 'Todo']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', ''])
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['→→']], [[' ', 'Visual']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['a\tb', 'Directory']], [['abc', 'Comment'], ['abc', 'Search'], ['日本']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Todo'], ['abc', 'Directory']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-d>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! H"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 3\<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', 'x', '', '  indented', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 30
resize 10
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['日本'], ['→→'], ['→→', 'Search']], [['V'], ['long virtual line here']], [['日本', 'Error'], ['→→', 'Directory']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['a\tb', 'Todo'], [' ', 'Directory'], ['→→', 'Directory']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 4, 0, {'virt_lines': [[['XY', 'Directory']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['V', 'Comment'], ['long virtual line here', 'Search'], ['long virtual line here']], [['→→'], ['日本']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2\<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', 'tab	here	x', '  indented', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 30
resize 8
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[[' '], [' ']], [['V']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['XY', 'Todo']], [['abc'], ['a\tb'], ['abc', 'NonText']], [[' ', 'NonText'], ['abc', 'Search']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['abc']], [['XY', 'Search'], ['a\tb']], [['日本'], ['a\tb', 'Visual']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['日本'], ['V', 'NonText']], [['→→', 'Directory'], ['日本', 'Comment'], ['XY', 'Search']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zz"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 3\<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', 'tab	here	x', 'alpha beta', '日本語 text', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 30
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['日本', 'Visual'], ['long virtual line here'], ['V', 'Search']], [['→→', 'Todo'], ['a\tb'], ['abc']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 4, 0, {'virt_lines': [[['é', 'Todo'], ['XY']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(4, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! k"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zt"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zt"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', 'x', ''])
vsplit
vertical resize 12
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['日本', 'Search'], ['é'], ['long virtual line here', 'Directory']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['V'], ['a\tb']], [['XY'], ['XY', 'Error']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['long virtual line here', 'Directory'], [' ']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['é'], ['V']], [['V', 'Todo'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['XY', 'Directory']], [['é', 'Search'], ['abc', 'Search']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
silent! execute "normal! zb"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', '  indented', '日本語 text'])
vsplit
vertical resize 12
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['a\tb', 'Comment'], ['→→']], [['long virtual line here', 'Error']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['é'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['a\tb'], ['a\tb']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['V', 'Visual'], ['日本', 'Todo']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['日本', 'Todo'], ['日本', 'Todo']], [['a\tb'], ['XY']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', '日本語 text', ''])
vsplit
vertical resize 12
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['long virtual line here'], ['long virtual line here']], [['XY', 'NonText']], [[' ', 'Todo'], ['日本']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[[' '], ['long virtual line here', 'Comment']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['日本', 'Search'], ['日本']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! k"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! gg"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! M"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'x'])
vsplit
vertical resize 20
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['日本']], [['long virtual line here', 'Search'], ['V', 'NonText']]], 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! zz"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-b>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', '  indented', 'alpha beta', '日本語 text'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['→→']], [['日本']], [['日本', 'Error'], [' ', 'NonText']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Todo'], ['abc'], ['V', 'Search']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(3, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(4, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 3k"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', 'alpha beta gamma delta epsilon zeta eta theta', 'tab	here	x'])
vsplit
vertical resize 40
resize 14
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[[' ', 'Todo'], ['long virtual line here', 'Comment']], [['XY', 'Visual'], ['long virtual line here']], [['→→', 'Visual']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['abc', 'Search'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [[' ']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['é']], [['日本', 'Comment'], ['XY', 'Directory'], ['a\tb', 'Todo']], [['XY'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[[' '], ['long virtual line here']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'NonText']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
silent! execute "normal! 3\<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! G"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', 'tab	here	x', '  indented', 'alpha beta', 'x'])
resize 14
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['XY', 'Visual'], ['a\tb', 'Directory'], [' ']], [['é']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['a\tb', 'Error'], ['XY'], ['XY']], [['long virtual line here'], ['V', 'Comment']], [['XY', 'Error'], ['日本'], ['abc']]], 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! zt"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', '', '  indented'])
resize 7
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['→→', 'Todo'], ['V']], [['日本']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['V']], [[' ', 'Comment']], [['XY', 'Error']]], 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! G"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-u>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', 'tab	here	x', 'alpha beta'])
vsplit
vertical resize 20
resize 7
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['日本', 'Search'], [' ']], [['日本', 'Search']], [['V']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['long virtual line here']], [['a\tb']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 4G"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-u>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 4G"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', 'x'])
vsplit
vertical resize 20
resize 14
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['é', 'Visual'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'NonText']], [[' ', 'Search'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['XY']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Todo']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['long virtual line here', 'Directory']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! k"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-f>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! k"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', 'x', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 40
resize 7
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['abc'], ['日本', 'Comment']], [['V', 'NonText'], ['日本'], ['é', 'Search']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['é', 'Visual'], ['XY'], ['V']], [['long virtual line here', 'Comment'], ['long virtual line here', 'Comment']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['long virtual line here'], ['a\tb', 'NonText'], ['a\tb']], [['XY'], ['日本'], ['é']], [['→→', 'Visual']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'x', '日本語 text', '  indented'])
vsplit
vertical resize 40
resize 6
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['abc'], ['abc', 'Todo'], ['日本', 'Todo']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['long virtual line here'], ['XY', 'Directory'], ['é']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
silent! execute "normal! gg"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', 'x', '日本語 text'])
vsplit
vertical resize 20
resize 7
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['é', 'Search'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['→→', 'Error']], [['long virtual line here'], [' '], ['abc']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['a\tb'], ['long virtual line here', 'Todo'], ['XY', 'Todo']], [['日本', 'Error'], ['日本', 'Directory'], ['é']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-f>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', '', 'alpha beta', 'alpha beta gamma delta epsilon zeta eta theta', '日本語 text'])
vsplit
vertical resize 30
resize 10
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 4, 0, {'virt_lines': [[['a\tb'], ['V', 'Comment'], ['abc', 'Visual']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['é', 'Visual'], [' '], ['V', 'Search']], [['a\tb', 'Error'], ['XY']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', 'alpha beta gamma delta epsilon zeta eta theta', '  indented', ''])
vsplit
vertical resize 30
resize 6
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['V']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', '日本語 text'])
vsplit
vertical resize 40
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['V'], ['long virtual line here'], ['日本', 'Search']], [['日本'], ['abc']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['V', 'Directory'], ['日本']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Comment'], ['é']], [['→→', 'NonText'], [' ', 'Search'], ['a\tb']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', ''])
vsplit
vertical resize 20
resize 8
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['é', 'Error'], [' ', 'Error']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['a\tb']], [['long virtual line here', 'Todo'], ['→→'], ['é', 'Search']], [['abc'], ['V', 'Search']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['abc'], ['→→', 'NonText']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', 'x', '  indented'])
vsplit
vertical resize 30
resize 6
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['XY'], ['V']], [['é']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['abc', 'NonText']], [[' ', 'Comment']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['a\tb'], ['a\tb', 'Visual']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['→→', 'Directory']], [['a\tb']]], 'strict': v:false, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-f>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-b>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', 'alpha beta', 'tab	here	x', 'x'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['XY', 'Error'], [' '], [' ']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['→→'], ['long virtual line here']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(4, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(4, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', '', 'x', 'alpha beta'])
vsplit
vertical resize 12
resize 6
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['XY'], ['abc'], ['long virtual line here', 'Search']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(3, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zz"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-f>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! gg"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', '  indented', '日本語 text'])
vsplit
vertical resize 20
resize 14
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['é', 'NonText'], ['XY']], [['é', 'NonText']]], 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! M"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zz"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 3\<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', 'x'])
vsplit
vertical resize 20
resize 10
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['abc'], ['→→']], [['long virtual line here', 'Error']], [['V']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Todo']], [['a\tb', 'Error']], [['XY'], ['long virtual line here', 'NonText']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['abc'], ['a\tb']], [['V', 'Error']], [['long virtual line here', 'NonText'], ['long virtual line here', 'Search']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['é', 'Error']], [[' ', 'NonText']], [['a\tb', 'NonText'], ['→→']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
silent! execute "normal! \<C-u>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', '日本語 text', '  indented'])
vsplit
vertical resize 20
resize 6
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[[' '], ['abc'], ['long virtual line here', 'NonText']], [['XY'], ['long virtual line here', 'NonText']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2\<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-d>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', 'alpha beta', '日本語 text'])
vsplit
vertical resize 20
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['V', 'Comment']], [['V'], ['XY', 'Visual']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! k"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! L"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', 'tab	here	x', '  indented'])
vsplit
vertical resize 20
resize 10
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['V', 'Comment'], ['XY'], ['日本']], [['→→', 'Visual'], ['é', 'Directory'], ['V']], [['é', 'Comment'], [' ', 'Search']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['XY', 'NonText'], [' ', 'Comment']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(3, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 4G"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! gg"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2\<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', ''])
resize 8
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['abc']], [['é']], [['é']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['abc', 'Todo'], ['a\tb', 'Todo']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', 'tab	here	x', '  indented'])
vsplit
vertical resize 12
resize 6
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['→→', 'Directory']], [['日本', 'NonText'], ['é', 'Todo']], [['日本'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['long virtual line here', 'Comment']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['é']], [['a\tb', 'Comment']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['XY']], [['long virtual line here'], ['V', 'Comment']], [['a\tb'], ['a\tb', 'Comment']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Search'], ['V']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
silent! execute "normal! k"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', 'alpha beta', 'x'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['abc'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', '日本語 text', 'x'])
resize 7
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['→→'], ['é', 'Error']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['日本'], [' ', 'Search'], ['XY']], [['long virtual line here', 'Search'], ['a\tb']], [['→→', 'Todo'], ['XY']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(3, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', '日本語 text', 'x', 'alpha beta gamma delta epsilon zeta eta theta', ''])
vsplit
vertical resize 12
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['XY'], ['→→', 'Search'], ['V', 'Error']], [['→→'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Directory']], [['é']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 4, 0, {'virt_lines': [[['é', 'Error'], ['→→'], ['long virtual line here', 'Todo']], [[' ']], [['a\tb'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Error'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['V', 'Search']], [['a\tb', 'NonText'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', 'x', '', '  indented', 'alpha beta'])
vsplit
vertical resize 30
resize 7
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 4, 0, {'virt_lines': [[[' '], ['日本']], [['long virtual line here', 'Todo'], ['XY', 'Directory'], ['é']], [[' ', 'Search'], ['abc', 'Search']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
silent! execute "normal! zb"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zb"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', 'alpha beta gamma delta epsilon zeta eta theta', 'tab	here	x'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['a\tb']], [['XY', 'Visual'], [' '], ['XY', 'Error']], [['→→']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['XY']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[[' ', 'Error'], ['long virtual line here']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[[' ', 'Directory']], [['abc', 'Error'], ['abc', 'Comment']], [['XY', 'NonText']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-u>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zb"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', '  indented', 'x', 'alpha beta', '日本語 text'])
resize 14
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['XY', 'NonText']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['a\tb', 'Todo']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[[' ', 'Error']], [['long virtual line here'], ['é', 'NonText']], [['日本'], ['long virtual line here'], ['é', 'Error']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['long virtual line here'], ['→→']], [['é', 'Todo'], ['a\tb'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Todo']], [['é', 'NonText']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(5, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! M"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 3\<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', 'alpha beta', '日本語 text', 'tab	here	x'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['abc', 'Todo'], ['abc']], [['a\tb', 'Search'], ['long virtual line here', 'Search'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['é', 'Directory']]], 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! zb"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zz"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', 'tab	here	x'])
vsplit
vertical resize 20
resize 10
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Directory']], [['日本'], ['V', 'Visual']], [[' ', 'Search'], [' ', 'Error']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
silent! execute "normal! M"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! H"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', 'tab	here	x', '  indented', 'alpha beta'])
resize 8
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ'], [' '], ['a\tb']], [['V'], ['XY', 'Error'], ['a\tb']], [['V'], ['V']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['→→'], ['日本', 'Comment']], [['é', 'Directory']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['a\tb', 'Todo'], [' ']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['long virtual line here', 'NonText']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(4, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 3k"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', '', '  indented'])
vsplit
vertical resize 12
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['a\tb'], ['é']], [['é'], ['XY'], [' ', 'Directory']], [['abc', 'NonText'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['abc']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['é']], [['a\tb']], [['abc'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['V', 'Error']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
call cursor(3, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', 'alpha beta', '日本語 text', 'tab	here	x'])
resize 10
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['abc', 'Search'], ['abc', 'Directory'], ['abc']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['→→', 'Directory']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['V', 'Search']], [['é'], ['V', 'NonText'], ['日本', 'Error']], [['日本'], ['é']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(3, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! H"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', 'alpha beta gamma delta epsilon zeta eta theta', '', 'tab	here	x'])
vsplit
vertical resize 12
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['日本'], ['a\tb', 'NonText']], [['日本', 'Search'], ['日本']], [['a\tb']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['V'], ['abc', 'Directory']], [['long virtual line here']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['V', 'Comment'], [' ']], [['XY', 'Visual'], ['é', 'Directory'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['日本', 'Directory'], ['V']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['abc']], [['a\tb']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', 'tab	here	x', 'alpha beta', ''])
vsplit
vertical resize 12
resize 7
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['a\tb']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['日本', 'Comment'], ['→→'], ['a\tb']], [['V', 'Visual'], ['long virtual line here']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['é'], ['日本']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['XY']], [['XY']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zt"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', '  indented', '日本語 text'])
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['V'], ['é'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Directory']], [['V', 'Error'], ['a\tb', 'Comment'], ['long virtual line here']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(3, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'alpha beta', 'x', '日本語 text', 'tab	here	x'])
vsplit
vertical resize 30
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['long virtual line here'], ['→→'], ['日本', 'Comment']], [['a\tb', 'Comment']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 4, 0, {'virt_lines': [[['a\tb'], ['→→'], ['XY']], [['→→']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
call cursor(4, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', 'tab	here	x', 'alpha beta gamma delta epsilon zeta eta theta', ''])
vsplit
vertical resize 40
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['→→', 'Error']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['long virtual line here'], ['a\tb'], ['é', 'Directory']], [['é']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['long virtual line here', 'Comment'], ['abc'], ['XY']], [['日本']], [['V'], [' ', 'Comment']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(4, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! H"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', '  indented', 'alpha beta', 'x', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 40
resize 14
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['a\tb', 'Todo'], ['a\tb', 'Error']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['a\tb', 'Search'], ['abc', 'Comment']], [['abc'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['→→', 'Error'], ['→→', 'Search']], [['long virtual line here']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['a\tb']], [['long virtual line here', 'Comment'], ['long virtual line here', 'Visual'], ['V']], [[' ', 'Visual'], ['abc']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
silent! execute "normal! \<C-f>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', 'alpha beta', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 12
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Comment']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['日本']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['XY'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['日本']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Search'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Directory']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Todo'], ['XY'], ['V', 'Search']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zb"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zt"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', '日本語 text', '', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 30
resize 10
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['é'], ['V', 'Visual']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['é', 'Visual']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['long virtual line here'], ['V']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
call cursor(3, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', 'alpha beta gamma delta epsilon zeta eta theta', 'alpha beta', '  indented', 'x'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['é', 'Comment'], ['long virtual line here', 'Error']], [['V'], [' ', 'Error'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['long virtual line here', 'NonText'], ['a\tb']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['XY', 'Search'], [' ', 'Error'], ['long virtual line here']], [['→→'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Directory'], ['abc', 'Search']], [['é', 'Visual'], [' '], [' ', 'Comment']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Error'], ['a\tb', 'Search'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Directory']]], 'strict': v:false, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 4, 0, {'virt_lines': [[['V'], ['long virtual line here'], [' ']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! gg"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! k"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', 'tab	here	x', 'alpha beta gamma delta epsilon zeta eta theta', 'x', '  indented'])
vsplit
vertical resize 40
resize 10
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['a\tb', 'NonText'], ['日本', 'Search']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['a\tb', 'Todo'], ['日本', 'Search']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Directory'], ['é']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['日本', 'Search']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['a\tb'], [' ', 'Todo'], ['a\tb', 'Directory']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', 'alpha beta', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 20
resize 14
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['→→'], ['long virtual line here']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['long virtual line here', 'Visual'], ['V', 'Todo'], ['a\tb']], [['é', 'Error'], ['XY']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['XY', 'Directory'], ['a\tb', 'Error']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['long virtual line here']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
silent! execute "normal! M"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'tab	here	x', 'x'])
vsplit
vertical resize 20
resize 6
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['a\tb']], [['XY', 'Error']], [['long virtual line here', 'Directory']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[[' ']], [['→→', 'Comment'], ['V', 'Visual'], ['V', 'Search']], [['a\tb', 'Error'], ['a\tb', 'Comment']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['→→', 'Search'], ['日本', 'Visual']], [['long virtual line here'], ['V']], [['long virtual line here'], ['V', 'Search'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Todo']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['abc', 'Error'], ['long virtual line here', 'Search']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 3k"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', '  indented'])
resize 7
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['→→'], ['→→']], [['日本'], ['V']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['→→']], [['abc'], ['V'], ['XY']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['long virtual line here', 'Visual']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
silent! execute "normal! 2j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! H"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', '  indented', 'tab	here	x', ''])
vsplit
vertical resize 12
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['é', 'Search'], ['XY']], [['XY', 'Directory'], [' ', 'Todo'], ['V', 'Todo']], [['V']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Todo'], ['→→', 'NonText'], ['é']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['XY', 'Comment']], [['a\tb', 'Comment'], ['日本', 'Directory'], ['a\tb', 'NonText']], [['XY', 'Directory'], [' ']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['é', 'Comment'], ['é', 'Directory']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 3k"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', '日本語 text', 'alpha beta gamma delta epsilon zeta eta theta', 'x'])
vsplit
vertical resize 30
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['a\tb'], ['XY', 'Directory']], [['é', 'Todo'], ['long virtual line here', 'Search'], ['日本']], [['abc']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['é', 'Error'], ['long virtual line here', 'Search']], [['long virtual line here', 'Visual'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['abc']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['日本', 'Todo'], ['日本']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-u>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', 'alpha beta gamma delta epsilon zeta eta theta', 'x', '  indented'])
vsplit
vertical resize 12
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['→→'], ['a\tb'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [[' '], ['a\tb']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['V', 'Directory'], ['日本'], ['é', 'Error']], [['V']], [['V'], ['→→', 'NonText']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zb"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! gg"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', '  indented', ''])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['日本']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! G"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', 'alpha beta gamma delta epsilon zeta eta theta', '日本語 text'])
vsplit
vertical resize 40
resize 6
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[[' '], ['V']], [[' ']], [['XY', 'Comment'], ['abc', 'Directory'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['日本']]], 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! 3k"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! H"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', '日本語 text', 'x', '', 'alpha beta gamma delta epsilon zeta eta theta'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['→→', 'Visual'], ['é', 'Todo'], ['→→', 'Todo']], [['XY']], [[' ', 'Todo']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['V', 'Error']], [['日本', 'Visual'], ['→→', 'Comment'], ['a\tb', 'Comment']], [['日本', 'Comment']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(4, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', ''])
vsplit
vertical resize 12
resize 10
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['→→', 'Comment'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Todo']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[[' '], ['abc', 'Visual'], ['V']], [['abc', 'Comment'], ['a\tb'], ['é', 'Error']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['é', 'Comment'], ['日本', 'Search']], [['long virtual line here', 'Comment'], ['abc']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['→→'], ['a\tb']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Directory'], ['→→', 'Search']], [['V']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zt"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! M"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', 'x', '日本語 text'])
vsplit
vertical resize 12
resize 10
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['long virtual line here'], ['XY']], [['XY']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Search'], ['XY', 'Todo'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Search']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['a\tb']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['→→'], ['a\tb'], ['é']], [['→→']], [['V'], ['→→']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', 'tab	here	x', '  indented', ''])
vsplit
vertical resize 20
resize 8
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Search'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Error']], [['→→', 'Error'], ['abc', 'Comment'], [' ', 'Directory']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['V', 'NonText'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Comment']], [['日本'], ['V', 'Error']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['XY']], [['a\tb', 'Error'], ['a\tb', 'Directory']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['abc'], ['abc', 'Error']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(3, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 4G"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! L"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! G"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', 'alpha beta', 'alpha beta gamma delta epsilon zeta eta theta', 'tab	here	x'])
resize 7
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['é', 'Directory'], ['a\tb']], [['é'], ['é', 'NonText'], ['a\tb', 'Search']], [[' ']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['→→'], ['V', 'Search']], [['V'], ['日本', 'Search'], ['XY', 'Comment']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 4G"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zz"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', '  indented', 'tab	here	x'])
vsplit
vertical resize 30
resize 8
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['XY', 'Comment'], ['long virtual line here'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Directory']], [[' '], ['é']], [['a\tb'], ['long virtual line here'], ['V']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['abc', 'Todo']], [['abc'], ['long virtual line here', 'Search']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['long virtual line here', 'Todo']], [['V'], [' ', 'NonText'], [' ']], [['abc', 'Error'], ['é'], ['long virtual line here', 'Error']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['XY', 'Search'], ['a\tb', 'Visual'], [' ']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 4G"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', '  indented', 'tab	here	x'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['XY', 'NonText'], ['long virtual line here']], [['abc', 'NonText'], [' '], ['V']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['XY', 'Error'], ['é']], [['V']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
silent! execute "normal! \<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zt"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 4G"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', '', '日本語 text'])
vsplit
vertical resize 20
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['a\tb', 'Todo'], ['abc']], [['long virtual line here'], ['XY', 'NonText'], ['é']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['V'], ['long virtual line here'], [' ']], [['→→']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['XY', 'Comment'], ['XY', 'Todo'], ['a\tb', 'Search']], [['日本'], ['日本']], [['abc']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zz"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! k"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', '', 'x'])
vsplit
vertical resize 20
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['XY', 'NonText'], ['→→'], ['日本', 'Directory']], [['é'], [' ', 'Visual']], [['XY', 'Directory'], ['日本', 'NonText'], ['abc', 'Todo']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['a\tb'], ['long virtual line here'], ['V', 'Todo']], [['abc', 'Visual'], ['abc'], ['abc', 'NonText']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[[' ']], [['a\tb'], ['XY', 'Comment'], ['abc']], [['XY', 'Todo'], ['a\tb']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', 'tab	here	x', 'alpha beta gamma delta epsilon zeta eta theta', '  indented'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['é'], ['long virtual line here'], ['XY']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['long virtual line here', 'NonText'], ['日本'], ['V', 'Comment']]], 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! H"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! k"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', 'alpha beta gamma delta epsilon zeta eta theta', '', 'x'])
vsplit
vertical resize 30
resize 10
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['é'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Error'], [' ', 'Error']], [[' '], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Comment'], ['a\tb', 'Todo']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
call cursor(3, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', '  indented', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 30
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['日本', 'NonText'], ['a\tb']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['日本'], ['XY', 'Comment'], ['a\tb']], [['V', 'Error'], ['é'], ['long virtual line here', 'Todo']], [['V', 'Todo'], ['é', 'NonText'], ['→→', 'Error']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['日本'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['日本']], [['XY', 'Visual'], ['abc', 'Error'], ['long virtual line here', 'Visual']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', 'alpha beta', '日本語 text', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 40
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['日本', 'Directory'], ['→→', 'Todo'], ['日本']], [[' ', 'Todo'], ['a\tb']], [['abc', 'NonText'], ['→→']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['V'], ['→→', 'Directory']], [['a\tb'], ['→→']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['→→'], ['long virtual line here']], [['é'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['abc']], [['→→'], ['a\tb']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['é', 'Directory'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['abc', 'Directory']], [[' ']], [['é']]], 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! \<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', 'tab	here	x'])
vsplit
vertical resize 12
resize 14
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['a\tb'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Error'], [' ']], [['→→', 'Visual'], ['XY']], [['abc']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['long virtual line here'], [' ', 'Comment']], [['a\tb', 'Error']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['→→', 'Error'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Directory'], ['→→']], [['日本']], [[' '], [' ']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', 'x', 'alpha beta', 'alpha beta gamma delta epsilon zeta eta theta', 'tab	here	x'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['→→'], ['XY', 'Search']], [['long virtual line here', 'Error']]], 'strict': v:false, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(5, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-u>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! M"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-b>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', '  indented'])
vsplit
vertical resize 12
resize 14
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[[' '], ['V', 'Todo'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[[' ', 'Comment']], [['日本', 'Comment'], ['XY']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 3\<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! gg"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', 'x', '日本語 text', '  indented', ''])
resize 7
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['abc'], ['→→', 'NonText'], ['long virtual line here']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Visual'], ['XY', 'Search']], [['→→', 'NonText'], ['é'], ['abc']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['a\tb', 'Directory']], [['long virtual line here'], ['a\tb'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Error']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(4, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-b>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-f>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', '', 'tab	here	x', '  indented'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['XY', 'Directory'], ['XY', 'Comment']], [[' '], ['a\tb']], [['long virtual line here', 'Search']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['abc'], ['a\tb', 'Search'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['é'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Visual']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['é'], [' ', 'NonText'], ['long virtual line here', 'Error']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
call cursor(3, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zz"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! H"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 12
resize 8
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['→→'], ['XY', 'Comment']], [['abc', 'Todo']], [['日本']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['é'], [' ']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 3k"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', 'tab	here	x', 'alpha beta gamma delta epsilon zeta eta theta', 'alpha beta'])
vsplit
vertical resize 40
resize 10
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['XY', 'NonText'], ['a\tb']], [['日本', 'NonText'], ['XY', 'NonText']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['XY', 'Error']], [[' ']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['V'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Error']], [['é', 'Directory']]], 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! k"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-u>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-f>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', '日本語 text'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['XY'], ['abc', 'Visual']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['→→'], ['long virtual line here', 'Error'], ['é']], [['abc']], [['abc', 'Todo'], ['abc'], ['long virtual line here', 'Directory']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-u>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-b>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 30
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['→→']], [['é', 'Error'], ['V'], [' ', 'Todo']]], 'strict': v:false, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['long virtual line here'], ['long virtual line here', 'NonText'], ['long virtual line here']], [['V', 'Comment']], [['abc']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['long virtual line here', 'Search'], ['XY']], [['→→'], ['日本', 'NonText']], [['日本'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Directory']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
silent! execute "normal! \<C-u>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-f>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', '  indented'])
resize 6
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['→→']], [['日本'], ['→→']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['XY']], [['日本'], ['abc']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['abc', 'Directory'], ['→→'], ['long virtual line here', 'Comment']], [['long virtual line here'], [' ', 'Search']], [['a\tb', 'Todo'], ['a\tb']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
silent! execute "normal! \<C-d>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'tab	here	x', '日本語 text', 'alpha beta', '  indented'])
vsplit
vertical resize 20
resize 6
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['a\tb'], ['V', 'Todo']], [['abc'], ['é', 'Comment'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Search']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Error']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['long virtual line here'], [' ', 'Error']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['V', 'Visual'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! \<C-f>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! M"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zz"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', '', 'alpha beta', 'x'])
vsplit
vertical resize 30
resize 6
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['日本', 'Directory'], ['é', 'NonText']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['abc', 'Visual'], ['日本'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['a\tb'], ['long virtual line here', 'Search'], ['a\tb', 'Error']], [['long virtual line here', 'Search']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['V', 'Todo'], ['XY']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['V'], [' ', 'NonText']], [['a\tb', 'Search'], ['é', 'Directory'], ['→→', 'Visual']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(4, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', 'alpha beta gamma delta epsilon zeta eta theta', ''])
vsplit
vertical resize 30
resize 7
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['XY', 'Visual'], ['é', 'NonText']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['V']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Todo']], [['→→'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['V', 'Visual']], [['V', 'Visual'], ['→→', 'Error']], [['long virtual line here'], ['a\tb']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
silent! execute "normal! \<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! M"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'tab	here	x', 'alpha beta'])
vsplit
vertical resize 40
resize 8
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['a\tb'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
silent! execute "normal! H"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 3\<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', 'x', 'alpha beta gamma delta epsilon zeta eta theta', 'alpha beta'])
vsplit
vertical resize 12
resize 8
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['a\tb']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! H"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zb"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 3\<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', '  indented'])
vsplit
vertical resize 20
resize 8
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['é', 'Todo'], ['a\tb', 'Directory'], ['日本', 'Search']], [['V', 'Search']], [['→→']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[[' ', 'Comment']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['XY', 'Error'], ['é']], [['é', 'Error'], [' '], ['long virtual line here', 'Todo']], [['abc'], ['abc', 'Directory']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['V']], [['XY', 'Search'], ['a\tb']], [['abc'], ['é', 'Visual'], [' ']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zt"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-d>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zz"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'alpha beta', 'tab	here	x', ''])
vsplit
vertical resize 20
resize 10
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['V']], [[' ', 'Search'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Error'], ['V']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['é'], [' '], ['XY']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['long virtual line here', 'Comment'], ['→→'], [' ']], [['日本'], ['abc', 'Error'], ['abc']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['long virtual line here'], ['abc'], [' ']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
silent! execute "normal! 2j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', '日本語 text', 'alpha beta gamma delta epsilon zeta eta theta'])
resize 6
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['XY', 'Comment']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-b>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2\<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zt"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', 'x', 'alpha beta gamma delta epsilon zeta eta theta', 'tab	here	x'])
vsplit
vertical resize 40
resize 7
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['V', 'Search'], ['日本', 'Todo']], [['V']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['XY', 'Search'], ['日本']], [['→→']]], 'strict': v:false, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['日本', 'Search']], [['XY', 'NonText'], ['日本', 'Comment'], ['é', 'Visual']], [['日本'], ['é']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(4, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 4G"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', 'x', '日本語 text'])
vsplit
vertical resize 30
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['abc'], ['日本']], [['→→', 'Directory'], ['→→'], ['abc', 'Search']], [['→→', 'Directory']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! L"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! H"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-f>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', '', '日本語 text', 'alpha beta', 'tab	here	x'])
vsplit
vertical resize 12
resize 14
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['long virtual line here'], ['日本'], ['long virtual line here']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['abc', 'Visual']], [['long virtual line here', 'Visual']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Error'], ['é']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[[' ', 'Directory'], ['V']]], 'strict': v:false, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['é'], [' ', 'Error'], ['→→']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
silent! execute "normal! \<C-d>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2\<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', '', '日本語 text', 'tab	here	x'])
vsplit
vertical resize 40
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['é', 'Visual'], ['XY', 'Error'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['a\tb']], [['→→'], ['V']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zt"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! gg"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zz"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', 'tab	here	x', ''])
vsplit
vertical resize 12
resize 10
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['abc', 'NonText'], ['日本', 'Directory']], [['long virtual line here', 'Directory']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
silent! execute "normal! 4G"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 40
resize 8
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['XY', 'NonText'], ['abc']], [['long virtual line here', 'Search'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Error']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Todo'], ['long virtual line here', 'Directory']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[[' ', 'Todo'], ['V', 'Error']], [[' ', 'Todo']], [['日本'], ['V'], ['日本', 'Error']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['日本', 'Search'], ['a\tb']], [['日本'], ['long virtual line here']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-f>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-u>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'x', 'tab	here	x'])
vsplit
vertical resize 20
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Todo']], [['abc', 'NonText'], ['→→']], [['V', 'Search'], ['日本', 'Visual']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[[' ', 'Error'], ['a\tb'], ['XY']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['XY'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Error']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['long virtual line here']], [['V']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['abc', 'Comment']], [['a\tb', 'NonText'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['→→', 'Directory']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 20
resize 7
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['日本'], ['V', 'Todo']], [['→→', 'Todo']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['日本'], ['日本']], [['abc', 'NonText'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Error'], ['XY', 'NonText']], [['日本', 'Error'], ['日本', 'Comment'], ['a\tb', 'Error']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 3k"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! gg"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', '日本語 text'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['é']], [['XY'], ['XY', 'NonText']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'NonText'], ['V', 'NonText']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['abc'], [' '], ['é']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Search']], [['abc', 'Error']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', ''])
vsplit
vertical resize 12
resize 14
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['V'], ['日本', 'Comment']], [['日本', 'Search'], ['→→'], ['long virtual line here', 'NonText']], [['XY'], ['é', 'Directory'], ['é']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['V'], ['日本'], [' ', 'Search']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['V'], ['é', 'Comment']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'NonText'], ['日本'], ['日本', 'Search']], [['a\tb', 'NonText'], ['XY', 'Search']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Directory'], ['é']], [['long virtual line here']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
silent! execute "normal! \<C-u>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', '  indented'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['abc'], ['é']], [['→→'], ['a\tb', 'NonText'], ['V', 'Error']], [['V'], ['→→', 'Error']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['V'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Search']]], 'strict': v:false, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['→→', 'NonText'], ['XY'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Comment']], [['日本'], ['long virtual line here', 'Search'], [' ', 'NonText']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['V'], ['V', 'Todo'], ['→→', 'Directory']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', 'alpha beta', 'x', '', 'tab	here	x'])
vsplit
vertical resize 20
resize 8
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[[' '], ['ZZZZZZZZZZZZZZZZZZZZZZZZ'], [' ']], [['a\tb', 'Comment']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['XY', 'Visual']], [['XY'], ['日本', 'Todo'], ['é']], [['XY']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 4, 0, {'virt_lines': [[['XY', 'Visual'], ['XY'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Visual']], [[' '], ['日本']]], 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! \<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-f>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', 'alpha beta'])
vsplit
vertical resize 12
resize 10
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[[' ', 'Directory']], [['long virtual line here', 'Todo']], [[' ', 'Search']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['→→', 'Todo'], ['日本'], ['a\tb', 'Directory']], [['é', 'Visual'], ['abc', 'Directory']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 4G"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 3k"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', '', 'x'])
vsplit
vertical resize 12
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[[' ']], [['日本', 'Search'], ['é'], ['a\tb', 'Comment']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['abc', 'Comment'], ['日本', 'Search']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['V', 'Comment'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(3, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', '  indented', 'x'])
vsplit
vertical resize 30
resize 10
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['XY'], ['XY', 'NonText']], [['V'], ['abc']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['V'], ['→→']], [['日本', 'NonText'], ['XY', 'Error'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Error']], [['a\tb'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['XY']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['→→'], ['→→']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
silent! execute "normal! \<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-f>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zz"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', 'tab	here	x', 'alpha beta gamma delta epsilon zeta eta theta', '', 'alpha beta'])
vsplit
vertical resize 12
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['abc'], ['V', 'NonText'], ['é', 'Search']], [['é', 'Comment'], ['abc', 'Todo'], ['abc']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 4, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Todo'], ['long virtual line here', 'Todo'], ['XY']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
call cursor(5, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-d>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-b>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-f>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', 'x', '', '日本語 text'])
vsplit
vertical resize 20
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['a\tb', 'Directory'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['XY']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[[' '], ['a\tb'], ['é']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 12
resize 8
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['XY', 'Search'], ['日本', 'NonText']], [['a\tb'], ['V', 'Visual']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[[' ', 'NonText']], [['V'], [' ']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Search']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['long virtual line here'], ['日本', 'Directory']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['long virtual line here'], [' ', 'Directory']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2\<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', '日本語 text', '  indented', 'tab	here	x'])
vsplit
vertical resize 20
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['XY', 'Error'], ['a\tb'], ['abc', 'Directory']], [['é', 'NonText']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['日本'], ['long virtual line here', 'Search'], ['XY', 'NonText']], [['long virtual line here']], [['long virtual line here', 'Directory'], ['é', 'Visual'], ['XY', 'Search']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(3, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zb"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zt"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-f>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', 'x', '  indented', 'alpha beta gamma delta epsilon zeta eta theta'])
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['V'], ['abc']], [['XY'], ['V', 'NonText']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['XY', 'Todo']]], 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! 3\<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! L"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-u>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', 'tab	here	x', 'x', 'alpha beta', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 12
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 4, 0, {'virt_lines': [[['→→', 'Directory'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'NonText']], [['abc'], ['V'], ['日本']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['日本']], [['abc'], ['→→', 'Directory']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['→→']], [['日本']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['long virtual line here'], ['long virtual line here', 'NonText'], ['abc', 'Error']], [[' '], ['é'], ['é', 'Error']], [['日本', 'Todo']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 4G"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', 'x'])
resize 10
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['abc'], ['a\tb', 'Error']], [['abc', 'Directory']], [['日本']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['→→', 'Visual']], [[' '], ['V'], ['abc']], [['日本', 'NonText']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['→→'], ['日本', 'Search'], ['long virtual line here', 'Error']], [['XY']]], 'strict': v:false, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['abc'], ['é', 'NonText'], ['abc']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-f>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', '  indented', '日本語 text', 'x'])
vsplit
vertical resize 30
resize 10
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['abc'], ['abc']], [[' ', 'Comment']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['long virtual line here'], [' ', 'Error'], ['日本', 'NonText']], [['abc', 'Directory'], [' ']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['日本'], ['é', 'NonText']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['日本'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['XY']], [['日本'], ['é', 'Todo'], ['→→']], [['a\tb'], [' ', 'Directory']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(4, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', ''])
vsplit
vertical resize 30
resize 8
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['V', 'Directory'], ['é', 'Directory']], [['日本'], [' '], ['V']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['abc', 'Directory'], ['abc'], ['abc']], [['XY'], ['abc'], ['a\tb', 'Visual']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', '', 'alpha beta gamma delta epsilon zeta eta theta', '  indented'])
vsplit
vertical resize 30
resize 7
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['long virtual line here', 'Comment'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Visual'], ['abc']], [['V', 'Error'], ['long virtual line here', 'NonText']], [['→→', 'Directory'], ['XY', 'Search'], ['日本', 'Search']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zb"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', '日本語 text', 'alpha beta'])
vsplit
vertical resize 20
resize 10
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[[' ', 'Search']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[[' ', 'Todo'], ['日本', 'Visual'], ['→→', 'Error']], [['a\tb', 'Visual'], ['XY']], [['long virtual line here'], ['V']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(3, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! L"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', 'alpha beta'])
vsplit
vertical resize 12
resize 8
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['日本', 'NonText'], ['日本']], [['long virtual line here']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['abc', 'Comment'], ['é']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', '日本語 text'])
vsplit
vertical resize 30
resize 6
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['V', 'Error'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Todo']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
silent! execute "normal! gg"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', 'x', '日本語 text'])
vsplit
vertical resize 12
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[[' ', 'Todo'], ['é', 'Error']], [['V', 'Comment']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['é', 'Search'], [' ', 'Comment'], ['日本']], [[' ', 'Todo'], [' ']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Directory'], ['V', 'Search']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
silent! execute "normal! j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', '', 'tab	here	x'])
vsplit
vertical resize 30
resize 10
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Error']], [['V', 'Directory'], ['V']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-d>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zt"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', '日本語 text'])
vsplit
vertical resize 40
resize 6
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['abc'], ['V'], ['abc']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['XY']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
silent! execute "normal! \<C-f>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! L"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', '  indented', '日本語 text', ''])
vsplit
vertical resize 20
resize 14
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['V', 'Todo'], ['XY']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
call cursor(4, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! k"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-d>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zt"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', '日本語 text', '  indented', 'alpha beta gamma delta epsilon zeta eta theta'])
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['日本'], ['long virtual line here']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['日本', 'Error'], [' '], ['→→', 'Visual']], [['abc', 'Directory'], ['XY', 'Todo']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[[' ', 'NonText']], [['é']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['abc']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
silent! execute "normal! zt"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', '日本語 text'])
vsplit
vertical resize 30
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['long virtual line here', 'Error'], ['é']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! gg"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', '日本語 text', 'alpha beta gamma delta epsilon zeta eta theta', 'x', 'tab	here	x'])
vsplit
vertical resize 30
resize 14
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 4, 0, {'virt_lines': [[['long virtual line here', 'Error'], ['long virtual line here']], [['V', 'Todo']]], 'strict': v:false, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['日本'], ['XY']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(4, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(4, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! H"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 4G"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', '日本語 text'])
vsplit
vertical resize 20
resize 8
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['long virtual line here', 'Todo']], [['→→', 'NonText'], ['long virtual line here']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['abc', 'Error'], ['abc'], ['abc']], [[' '], ['é', 'Visual']], [['V', 'Comment'], ['a\tb', 'NonText']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! M"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zb"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', 'alpha beta'])
vsplit
vertical resize 12
resize 10
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['V', 'Todo'], ['é'], ['V', 'NonText']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['→→', 'Comment'], ['é']]], 'strict': v:false, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['abc', 'Error'], [' ', 'Todo'], ['abc', 'NonText']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! H"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2\<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', 'alpha beta', 'tab	here	x'])
vsplit
vertical resize 40
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['XY'], ['é', 'Search']], [['abc']], [['XY', 'NonText'], ['XY', 'Directory']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['abc']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
silent! execute "normal! 4G"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! L"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', '  indented'])
vsplit
vertical resize 40
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['→→', 'Search']], [[' ', 'NonText']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[[' ', 'Comment'], ['V']], [['XY', 'Comment'], ['V', 'Error'], ['a\tb']]], 'strict': v:false, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['V', 'Directory'], ['XY']], [['abc', 'Error'], [' ', 'Search']], [[' ']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Error'], ['XY'], ['→→']], [['→→'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ'], [' ', 'Visual']], [['V'], ['XY', 'Search']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zb"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', 'alpha beta'])
vsplit
vertical resize 30
resize 10
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['abc'], ['→→', 'Visual']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-b>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zt"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', '  indented', '日本語 text', 'tab	here	x', 'x'])
vsplit
vertical resize 20
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['long virtual line here', 'Todo'], ['XY'], ['long virtual line here', 'Visual']], [['→→', 'NonText']]], 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! zz"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-u>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', 'tab	here	x', 'alpha beta gamma delta epsilon zeta eta theta', '日本語 text', 'alpha beta'])
vsplit
vertical resize 20
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[[' ', 'Todo'], ['XY', 'Search'], ['abc']], [['→→']]], 'strict': v:false, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 4, 0, {'virt_lines': [[['XY', 'Directory'], [' ', 'Search'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['→→', 'Comment']], [['é'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Search']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(4, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(4, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2\<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', '  indented', '', 'tab	here	x', 'alpha beta'])
vsplit
vertical resize 20
resize 14
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['日本']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['→→']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['é', 'Todo']], [['a\tb'], ['XY']], [['V']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['a\tb', 'Comment']], [['V', 'Search'], ['long virtual line here', 'NonText'], [' ']], [['日本', 'Directory'], ['日本'], ['XY']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(5, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! H"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 30
resize 7
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['V', 'Error'], [' ', 'Visual']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['a\tb', 'NonText']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Comment'], ['V']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['V', 'Directory'], ['XY'], [' ', 'NonText']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', 'x', 'alpha beta', 'alpha beta gamma delta epsilon zeta eta theta', ''])
vsplit
vertical resize 12
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['XY', 'Visual']], [['V', 'Search'], [' '], ['→→']], [['a\tb']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['a\tb'], ['XY']], [['long virtual line here'], [' '], ['abc']], [['日本'], [' ']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['XY', 'Todo'], ['a\tb', 'Error']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['abc'], ['→→'], ['日本']], [['a\tb']], [['é'], ['a\tb'], ['é']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(5, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zt"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 3\<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 3\<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', 'x'])
vsplit
vertical resize 12
resize 14
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['→→']], [['abc', 'Comment'], ['é']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['long virtual line here', 'Search'], ['V'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Search']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['a\tb', 'Search'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Todo']], [['XY'], [' ', 'Directory']], [['日本']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', '  indented', 'alpha beta'])
vsplit
vertical resize 20
resize 14
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['long virtual line here', 'Error'], ['é', 'Visual'], ['long virtual line here', 'Visual']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['long virtual line here', 'Search']], [['XY'], ['XY']], [['long virtual line here'], ['→→', 'Visual'], ['abc']]], 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! 2\<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', 'alpha beta', 'alpha beta gamma delta epsilon zeta eta theta', 'tab	here	x', '  indented'])
vsplit
vertical resize 20
resize 10
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 4, 0, {'virt_lines': [[[' ', 'Directory']], [['XY', 'Visual']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[[' '], ['日本', 'Visual']], [['a\tb'], ['é']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
call cursor(4, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', 'alpha beta gamma delta epsilon zeta eta theta', '日本語 text'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['→→']], [['long virtual line here', 'Error'], ['abc', 'NonText']], [[' '], ['abc', 'Comment']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['V'], ['XY', 'Directory']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['→→', 'Visual']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['XY', 'Search'], ['XY'], ['→→']], [['V', 'Directory'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['日本', 'Comment']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 4G"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'tab	here	x', '日本語 text', 'alpha beta'])
vsplit
vertical resize 20
resize 10
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['XY'], ['abc'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['日本', 'Comment'], [' ']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['V'], ['→→', 'Todo'], ['long virtual line here']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['é'], ['日本'], ['long virtual line here']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
silent! execute "normal! zb"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zt"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', 'alpha beta'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['日本'], ['V'], [' ', 'Comment']], [[' '], ['日本']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['日本', 'NonText'], ['→→', 'Directory']], [['XY']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! k"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! gg"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', 'alpha beta', '  indented', '日本語 text'])
vsplit
vertical resize 20
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['a\tb'], ['a\tb']], [['日本'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Search'], ['日本', 'Search']], [['日本', 'Search'], ['V', 'Comment']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['é', 'Directory']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['long virtual line here'], ['long virtual line here']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['XY'], ['→→']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', 'alpha beta', 'alpha beta gamma delta epsilon zeta eta theta', 'tab	here	x'])
vsplit
vertical resize 40
resize 6
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['日本'], ['é', 'Error'], ['é', 'Visual']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['é'], ['V', 'Directory']], [['V']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Search']], [['→→', 'Todo'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'NonText'], ['XY', 'Error']], [['V', 'NonText'], ['abc'], ['abc', 'Todo']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(3, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! M"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! L"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-u>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', '', 'x', '  indented', 'tab	here	x'])
vsplit
vertical resize 12
resize 8
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['→→'], ['abc'], ['XY', 'Search']], [['V']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Todo'], ['a\tb', 'Directory']], [['é', 'Todo']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2\<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', '', '  indented', '日本語 text'])
vsplit
vertical resize 12
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['日本'], [' ', 'Comment'], ['XY']], [['V', 'Directory'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Search'], ['XY', 'Error']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['abc'], ['XY']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['é'], ['long virtual line here'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['V', 'Directory'], ['a\tb']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['é', 'Visual'], ['日本', 'Comment'], ['日本', 'Search']], [['→→'], ['é']], [['a\tb'], ['a\tb']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', 'alpha beta', '', 'x', '  indented'])
vsplit
vertical resize 30
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['é'], ['abc'], [' ']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['→→']], [['→→'], ['é', 'Error']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['日本', 'Directory'], ['abc'], [' ']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(5, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 3\<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', 'alpha beta gamma delta epsilon zeta eta theta', 'alpha beta', 'tab	here	x', '  indented'])
vsplit
vertical resize 40
resize 6
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['a\tb', 'Comment'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Comment'], [' ']], [['XY'], ['XY', 'Todo']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['→→', 'Todo'], ['é'], ['abc']], [['é', 'Todo'], ['V']], [['a\tb'], ['日本', 'Directory'], ['XY']]], 'strict': v:false, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['long virtual line here', 'Directory'], ['abc'], ['abc']], [['V', 'Search'], ['long virtual line here']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(4, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 3\<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', '  indented'])
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['日本'], ['→→']]], 'strict': v:false, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[[' ', 'Visual']], [['a\tb', 'Comment'], ['a\tb']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', 'tab	here	x', 'alpha beta gamma delta epsilon zeta eta theta', '', 'alpha beta'])
vsplit
vertical resize 30
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['é', 'Todo'], ['a\tb', 'Search'], ['XY', 'Directory']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zz"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zt"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2\<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', 'x'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['é', 'Search']], [['→→'], [' ']], [['long virtual line here', 'Directory'], ['long virtual line here'], [' ']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['XY'], [' ', 'Comment']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 4G"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zb"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', 'tab	here	x', '日本語 text', '  indented'])
vsplit
vertical resize 12
resize 8
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['a\tb', 'Todo'], ['é', 'Visual'], ['→→']], [['é'], ['long virtual line here'], [' ', 'Visual']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['a\tb', 'Visual'], ['abc'], ['é', 'Error']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-d>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 3k"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zb"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', 'alpha beta gamma delta epsilon zeta eta theta', ''])
vsplit
vertical resize 20
resize 14
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['é', 'Visual'], ['→→', 'Error']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['XY', 'Todo'], ['V', 'Error']], [['→→', 'Search'], ['XY', 'Directory']]], 'strict': v:false, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2\<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! L"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-u>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', 'alpha beta gamma delta epsilon zeta eta theta', 'alpha beta', '  indented'])
vsplit
vertical resize 40
resize 10
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['a\tb', 'Directory'], ['日本'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['→→', 'Visual'], ['a\tb', 'Visual'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Search']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['→→'], ['→→'], ['日本', 'Visual']]], 'strict': v:false, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['long virtual line here', 'NonText']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['é', 'Search'], ['a\tb']], [['long virtual line here']], [['→→'], ['→→', 'Search']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
silent! execute "normal! \<C-b>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-b>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', 'x', ''])
vsplit
vertical resize 12
resize 7
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['V']], [['long virtual line here', 'Error'], [' ', 'Error'], ['→→', 'Directory']], [['abc'], [' '], ['a\tb']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['long virtual line here', 'Error']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Todo'], ['→→', 'Comment']], [['XY', 'NonText'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['XY', 'Comment']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Comment'], ['long virtual line here', 'NonText'], ['é', 'Error']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['→→', 'Error'], ['abc'], [' ']], [['abc', 'Todo'], [' ', 'Todo']], [['long virtual line here']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(3, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2\<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! G"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', 'alpha beta gamma delta epsilon zeta eta theta', '  indented', 'alpha beta', '日本語 text'])
vsplit
vertical resize 30
resize 10
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['abc']], [['é'], ['é'], [' ']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Todo']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['é', 'Visual'], ['é']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['é'], [' ', 'NonText']], [['abc'], ['XY'], ['日本']], [['abc']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['é']], [['é'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['abc'], ['é']]], 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! G"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', '', '日本語 text', 'tab	here	x', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 20
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 4, 0, {'virt_lines': [[['XY']], [['XY'], ['V', 'Search'], ['XY']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Visual'], [' ', 'NonText'], ['a\tb']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['V'], ['→→', 'Error']], [['long virtual line here', 'Directory'], ['é'], [' ', 'Comment']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(4, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zz"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-d>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', '  indented', 'alpha beta', 'tab	here	x', '日本語 text'])
resize 7
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['XY', 'Search']], [['→→'], ['é']], [['V', 'Comment']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 4, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['abc'], [' ', 'Comment']], [['long virtual line here']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ'], [' '], ['long virtual line here']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', 'alpha beta', 'alpha beta gamma delta epsilon zeta eta theta', 'tab	here	x', '日本語 text'])
vsplit
vertical resize 20
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['é'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['V']], [['a\tb'], ['a\tb', 'Comment']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['long virtual line here', 'Search'], ['é']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['日本']], [['V']], [['XY'], ['abc', 'Visual'], ['é', 'Error']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 4, 0, {'virt_lines': [[['XY', 'Visual'], [' ']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(3, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-d>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', '  indented', 'tab	here	x', '日本語 text', 'alpha beta gamma delta epsilon zeta eta theta'])
resize 10
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 4, 0, {'virt_lines': [[['日本']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['é', 'Search']], [['long virtual line here']], [['日本'], ['a\tb'], [' ', 'Visual']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['é'], [' ']], [['XY']]], 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! L"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! k"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', 'x'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['a\tb'], ['é'], ['→→']], [['long virtual line here', 'Directory'], ['V', 'Visual'], ['a\tb']], [['V', 'Search']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['→→'], ['V', 'Todo'], ['abc']], [[' ']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
silent! execute "normal! 2j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-u>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', 'x', 'alpha beta gamma delta epsilon zeta eta theta', 'tab	here	x', '  indented'])
vsplit
vertical resize 12
resize 7
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[[' ', 'Search']], [['V', 'Todo']], [['→→', 'Search'], ['a\tb']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
silent! execute "normal! \<C-b>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-f>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', '日本語 text'])
vsplit
vertical resize 12
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Error'], ['→→'], ['abc', 'Visual']], [['V', 'NonText'], ['a\tb']], [['é', 'Todo'], ['a\tb'], ['日本', 'Comment']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['a\tb', 'Visual'], ['a\tb', 'Directory'], ['abc', 'Search']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['V', 'Comment']], [[' '], ['a\tb', 'Error'], ['é', 'NonText']], [['a\tb', 'Search'], ['long virtual line here'], ['V', 'Directory']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['XY'], ['日本']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-u>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', 'tab	here	x'])
vsplit
vertical resize 30
resize 8
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['a\tb', 'Directory'], ['é', 'Todo'], ['日本']], [['XY'], ['XY']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['V', 'Search'], ['long virtual line here', 'Todo']], [[' ', 'Todo']], [[' ', 'Search']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[[' '], ['V', 'NonText'], ['日本']], [[' ', 'Directory'], ['é']], [['é']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! H"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', 'alpha beta gamma delta epsilon zeta eta theta', ''])
vsplit
vertical resize 12
resize 8
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[[' ', 'Visual'], ['é', 'Error'], ['日本']], [['V'], [' ', 'Visual']], [['V']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['é'], ['日本']], [['V'], ['abc']], [['long virtual line here'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['long virtual line here'], ['→→']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['XY', 'Comment'], ['V', 'Visual']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['a\tb']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! H"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'x', '', '日本語 text', 'tab	here	x'])
vsplit
vertical resize 12
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['V']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['long virtual line here'], [' ']], [['V', 'Directory'], ['long virtual line here'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['é'], ['a\tb']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['XY']], [['é', 'Search'], ['V', 'Comment'], ['long virtual line here']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(5, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', 'tab	here	x', 'alpha beta'])
vsplit
vertical resize 20
resize 14
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['a\tb']], [['V']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['→→', 'Directory'], ['日本']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['V', 'Visual'], ['XY'], ['→→', 'Todo']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', 'tab	here	x', '  indented'])
vsplit
vertical resize 12
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[[' ', 'Comment'], [' '], ['→→', 'Todo']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ'], [' '], ['XY']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['long virtual line here'], [' ', 'Error'], ['XY', 'Todo']], [['→→']]], 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! \<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', '', 'tab	here	x', 'x'])
vsplit
vertical resize 30
resize 7
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['日本']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['long virtual line here', 'Visual'], ['long virtual line here', 'Comment']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['abc', 'NonText']], [['abc'], ['XY']], [['XY', 'Search'], ['abc']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['long virtual line here', 'NonText']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(4, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-u>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', '日本語 text', 'alpha beta'])
resize 10
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['→→', 'Todo'], ['V', 'Search']], [['V', 'Todo'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['long virtual line here']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['日本']], [[' '], ['abc'], ['→→']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-f>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', 'alpha beta', 'tab	here	x', 'x'])
vsplit
vertical resize 12
resize 14
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['abc'], ['é', 'Visual']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['XY']], [['→→']], [['XY'], ['abc', 'Search']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['→→', 'Comment'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Error']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', 'alpha beta', 'x'])
vsplit
vertical resize 40
resize 7
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['→→', 'Visual'], ['é']], [['a\tb'], ['V', 'NonText'], ['XY', 'Error']], [['→→', 'Comment'], ['a\tb', 'Error']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'NonText'], ['→→'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Todo']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[[' ']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zt"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', 'tab	here	x'])
vsplit
vertical resize 30
resize 6
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Search'], ['日本', 'Visual'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Directory']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zb"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zz"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'alpha beta', 'tab	here	x', ''])
vsplit
vertical resize 40
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['é', 'Search'], ['XY', 'Search'], [' ']], [['XY', 'Error'], [' '], ['XY', 'Directory']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[[' ', 'Search'], ['a\tb', 'Todo'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Comment']], [['é', 'Error'], ['é'], ['é', 'Comment']], [['long virtual line here'], ['abc'], ['→→', 'Error']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
silent! execute "normal! j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', '日本語 text', 'x', 'tab	here	x', 'alpha beta'])
resize 8
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[[' ', 'Comment'], ['→→', 'Directory']], [['XY']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['é', 'NonText']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['a\tb', 'Comment'], ['a\tb']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['XY'], ['日本', 'Todo']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(4, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(5, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', 'alpha beta', 'x'])
vsplit
vertical resize 40
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['V']], [['a\tb', 'Visual']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['a\tb'], ['XY']], [['é'], ['V'], [' ']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['é', 'NonText'], ['→→', 'Directory']], [['日本', 'Todo'], ['XY', 'NonText']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[[' ', 'Todo'], [' '], ['日本', 'Todo']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', '', '  indented'])
vsplit
vertical resize 12
resize 6
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['→→', 'Directory'], ['a\tb', 'Todo']], [['XY'], ['abc', 'Visual']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['a\tb', 'NonText'], ['V']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
silent! execute "normal! k"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zb"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', '', '日本語 text', 'alpha beta gamma delta epsilon zeta eta theta', 'tab	here	x'])
vsplit
vertical resize 40
resize 8
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 4, 0, {'virt_lines': [[['日本'], ['→→'], ['long virtual line here']], [['日本', 'Todo'], ['→→', 'Search'], ['XY']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['V', 'NonText'], [' ', 'Error']], [['V', 'NonText']], [['V', 'NonText'], ['é', 'Error']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['é'], ['V'], ['V', 'Visual']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 4, 0, {'virt_lines': [[['é']], [[' ']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', '  indented', 'alpha beta', '日本語 text'])
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['日本', 'Todo'], ['é', 'Search'], ['a\tb', 'Error']], [['é', 'Error']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', 'alpha beta gamma delta epsilon zeta eta theta', '日本語 text', '  indented', 'tab	here	x'])
vsplit
vertical resize 12
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 4, 0, {'virt_lines': [[['long virtual line here', 'Search'], ['XY']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['日本', 'NonText'], ['→→']], [['→→', 'Error'], ['→→', 'Error'], ['→→']], [['→→', 'Todo'], ['→→']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 4, 0, {'virt_lines': [[['abc'], ['日本', 'Error'], ['long virtual line here', 'Directory']], [['a\tb'], ['→→', 'Search']], [['abc'], ['long virtual line here']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 4, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [[' ', 'Error'], ['日本', 'NonText'], ['long virtual line here']]], 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! \<C-b>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', 'alpha beta', 'alpha beta gamma delta epsilon zeta eta theta', '日本語 text', 'x'])
vsplit
vertical resize 30
resize 7
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 4, 0, {'virt_lines': [[[' ', 'Error']], [['日本']]], 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! 2j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-b>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', 'x', '  indented', 'tab	here	x'])
vsplit
vertical resize 30
resize 10
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['a\tb'], ['XY', 'Error'], ['XY', 'Visual']], [[' '], ['日本']], [['日本']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['XY', 'NonText']], [['V']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['long virtual line here'], ['long virtual line here']], [['日本', 'NonText'], ['é'], ['é']], [[' ', 'Search']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['long virtual line here']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'alpha beta', 'x', '  indented'])
vsplit
vertical resize 30
resize 14
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['é', 'Todo']], [['abc']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['abc', 'Comment']]], 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! 4G"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! G"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', 'alpha beta gamma delta epsilon zeta eta theta', '日本語 text', 'alpha beta', 'x'])
vsplit
vertical resize 20
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['long virtual line here']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Directory'], ['a\tb'], ['é', 'Directory']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['é', 'Todo'], ['long virtual line here', 'Search']], [['日本', 'NonText']], [['a\tb'], [' ', 'Error']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', 'tab	here	x', 'alpha beta'])
vsplit
vertical resize 30
resize 7
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['a\tb'], ['abc'], ['XY']], [['→→'], ['abc', 'Todo'], [' ', 'Visual']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['日本', 'Visual'], ['日本', 'Comment'], ['a\tb', 'Error']], [[' ', 'Visual'], ['é', 'NonText']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[[' '], ['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['abc', 'Todo']], [['V'], ['日本', 'Comment'], [' ']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! M"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! L"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', '日本語 text', '  indented', ''])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['V']], [['V']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['abc', 'Error'], ['XY']], [['a\tb']]], 'strict': v:false, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['long virtual line here'], [' ', 'Todo'], [' ']], [['a\tb', 'Directory']], [['é', 'Visual'], ['日本']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['V'], ['a\tb']], [['abc', 'Search'], ['V', 'Error'], ['é']]], 'strict': v:false, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(4, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zt"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', '日本語 text', ''])
vsplit
vertical resize 30
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['日本', 'NonText'], ['V', 'Visual']], [[' '], ['→→']]], 'strict': v:false, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['V', 'Todo'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['→→'], ['→→']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2\<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-b>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-b>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', '  indented', '日本語 text', 'x'])
vsplit
vertical resize 30
resize 14
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['é', 'Directory'], ['日本']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Search']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['XY'], [' ', 'Search'], ['abc', 'Visual']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['→→', 'Todo'], [' ', 'Search'], ['XY']], [['é', 'Error']], [['V']]], 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! L"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zt"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 3k"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', '', '  indented', 'tab	here	x'])
vsplit
vertical resize 20
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['→→'], ['日本', 'Directory'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Error']], [['long virtual line here', 'Search']], [['→→'], ['XY', 'Comment']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[[' ', 'NonText'], ['é'], ['XY']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(4, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-f>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zb"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', 'alpha beta gamma delta epsilon zeta eta theta', 'x'])
vsplit
vertical resize 12
resize 6
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['a\tb'], ['日本']], [[' ', 'Error'], [' ']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['V', 'Todo']], [['long virtual line here']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['→→']], [['V'], ['日本', 'NonText'], ['a\tb']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Comment'], [' ', 'NonText'], ['日本', 'Error']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['V'], ['abc', 'Directory'], ['é']], [['long virtual line here', 'NonText'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [[' ', 'Todo'], ['日本'], ['XY', 'Error']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! L"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', 'alpha beta gamma delta epsilon zeta eta theta', 'tab	here	x'])
vsplit
vertical resize 12
resize 8
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[[' '], ['V', 'Todo'], ['日本']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
silent! execute "normal! \<C-u>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! G"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! k"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', 'alpha beta gamma delta epsilon zeta eta theta', '  indented', '', '日本語 text'])
vsplit
vertical resize 40
resize 7
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['→→', 'Error'], ['abc', 'Error']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2\<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', '日本語 text', 'tab	here	x', '  indented', ''])
vsplit
vertical resize 40
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['é'], [' ']], [['→→', 'Error'], [' ', 'Error']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['a\tb', 'NonText']], [[' '], ['V', 'Comment'], ['日本']], [['日本'], ['V']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['abc'], ['日本']], [['日本', 'Directory'], ['long virtual line here']], [['a\tb', 'Visual']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(4, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', '  indented', 'x'])
vsplit
vertical resize 20
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['long virtual line here'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['é']], [['→→', 'Error'], [' ', 'Directory'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['a\tb']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['a\tb', 'Todo'], ['abc', 'Comment'], ['日本']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', 'alpha beta', '日本語 text'])
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['é'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['→→', 'NonText']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', '  indented', 'x'])
vsplit
vertical resize 20
resize 14
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['long virtual line here'], ['abc', 'Error']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', '  indented', 'alpha beta', 'x'])
vsplit
vertical resize 30
resize 7
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['日本', 'Error']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['é'], ['a\tb'], ['日本', 'Error']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['a\tb', 'Todo']], [['V', 'Error'], ['V']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['a\tb', 'Visual']], [['abc', 'Todo']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['日本', 'Error'], ['V', 'Todo'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Error']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ'], [' ']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 3\<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', 'tab	here	x', 'alpha beta', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 12
resize 8
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['a\tb', 'NonText'], ['日本'], ['XY']], [['V'], ['é', 'Comment'], ['V']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(3, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', '', 'alpha beta'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['日本', 'Todo'], ['XY']], [['XY'], ['a\tb', 'Search']], [['abc', 'Error'], ['日本', 'Directory'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Directory']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['long virtual line here', 'Todo']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Todo'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Visual']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 4G"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', 'alpha beta gamma delta epsilon zeta eta theta', '日本語 text', '  indented'])
resize 14
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['abc', 'Error']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[[' ', 'Visual'], ['XY', 'Visual'], [' ']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['é', 'Directory']], [['long virtual line here', 'Directory']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[[' ']], [['→→']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(3, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! L"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 3k"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', 'tab	here	x', '日本語 text'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['abc', 'Search'], ['long virtual line here', 'Directory'], ['abc']], [['a\tb', 'Directory'], ['a\tb', 'Todo']], [['→→'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'NonText'], ['日本', 'Comment']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['a\tb']], [['abc']], [['a\tb'], [' ']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'x'])
vsplit
vertical resize 40
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['a\tb', 'Visual'], [' ']], [['→→', 'Search']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['→→']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-d>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zt"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', 'alpha beta'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['é'], ['a\tb', 'NonText'], ['long virtual line here', 'Error']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['a\tb', 'Search']], [['abc'], ['V'], ['V']], [['V', 'Directory'], ['V', 'Error']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['XY', 'Comment'], ['é'], ['long virtual line here']], [['abc', 'Visual']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ'], [' ', 'Comment']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Search']], [['abc', 'Directory'], ['é'], ['→→', 'Search']], [['V', 'Search'], ['a\tb', 'Todo'], [' ', 'Visual']]], 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! 4G"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zz"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', '  indented', ''])
vsplit
vertical resize 40
resize 7
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Comment'], ['abc', 'NonText']]], 'strict': v:false, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
silent! execute "normal! \<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! k"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', '', '日本語 text', 'tab	here	x'])
vsplit
vertical resize 20
resize 6
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[[' '], [' ', 'Search']], [['XY']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['long virtual line here', 'Search'], [' '], ['XY', 'Error']], [['abc', 'Search']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['V']], [['a\tb', 'Todo'], ['a\tb'], ['long virtual line here']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['abc']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['→→', 'NonText']], [['V'], ['long virtual line here', 'Visual'], ['abc', 'Search']], [['abc'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['long virtual line here', 'Search']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zz"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 3k"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', 'tab	here	x', '  indented', 'x', 'alpha beta'])
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 4, 0, {'virt_lines': [[['XY', 'Comment'], ['V', 'Comment']], [[' ', 'Visual']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['日本'], ['abc', 'Error'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Visual']], [['a\tb'], ['日本', 'NonText']], [['→→'], ['XY', 'Todo']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(4, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(4, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', 'x', 'tab	here	x'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['日本'], ['日本', 'Directory']], [['→→'], ['V', 'Comment']], [[' ', 'Todo']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[[' ', 'Directory'], ['日本'], ['XY']], [['a\tb']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Todo'], ['→→', 'Search'], ['→→']], [['a\tb', 'Search'], ['→→'], ['日本']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(3, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', '日本語 text', 'x', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 12
resize 10
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['long virtual line here']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['a\tb', 'Visual'], ['→→']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['abc'], ['XY', 'Directory']], [['a\tb']], [['XY'], ['abc'], ['日本', 'Search']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[[' ']], [['XY', 'Search'], [' '], ['XY']], [['é'], ['→→', 'Comment'], ['long virtual line here', 'Directory']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
silent! execute "normal! \<C-f>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! gg"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-b>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', 'alpha beta', '', '  indented'])
vsplit
vertical resize 12
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['long virtual line here', 'Directory']], [['XY']], [['日本']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['é', 'Todo']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['long virtual line here'], ['a\tb'], [' ', 'Visual']], [['日本', 'Visual'], ['日本', 'Visual'], ['é']], [['long virtual line here'], ['XY'], ['abc']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['V', 'Todo'], ['→→', 'NonText']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
silent! execute "normal! 2j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', 'alpha beta gamma delta epsilon zeta eta theta', '  indented', 'x'])
vsplit
vertical resize 40
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['long virtual line here', 'Comment'], [' '], ['→→', 'NonText']], [['é'], ['XY', 'Directory']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['→→'], ['V'], ['→→', 'Directory']], [['→→'], ['XY', 'NonText']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['é'], ['abc']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Directory'], [' ', 'NonText']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['a\tb', 'NonText']], [['abc', 'Todo']], [['XY', 'Directory'], ['long virtual line here']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(4, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', '日本語 text'])
vsplit
vertical resize 30
resize 14
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['日本', 'NonText']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Directory'], ['abc']], [['long virtual line here']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! L"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', 'alpha beta gamma delta epsilon zeta eta theta'])
resize 10
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['→→', 'Visual'], [' ', 'Error']], [['é'], ['é'], ['→→']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['XY', 'Error'], ['XY', 'Visual']], [['a\tb']], [['V', 'Directory']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['é'], ['V', 'Visual']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Visual'], [' ', 'Search']], [['XY', 'Directory'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'NonText']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
silent! execute "normal! H"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', '', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['abc']], [['long virtual line here', 'Search'], ['V', 'Todo']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['日本'], ['V', 'Search'], ['XY', 'Todo']], [[' ', 'Visual'], ['long virtual line here']], [['→→', 'NonText'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Visual'], ['é', 'Comment']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zb"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', '  indented'])
vsplit
vertical resize 40
resize 7
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'NonText'], [' ']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Visual'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Visual']], [['日本'], [' ', 'NonText'], ['abc']]], 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! k"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! H"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', '  indented'])
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['→→']], [[' ']], [['日本'], ['V', 'Comment']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['V', 'Todo']], [['V'], ['XY'], ['日本', 'Directory']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Error'], ['é']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['abc', 'Visual']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zb"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 4G"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', 'alpha beta'])
vsplit
vertical resize 20
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['日本', 'Visual']], [['long virtual line here']], [['a\tb'], [' ']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', '日本語 text', '  indented', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 30
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['V', 'Todo'], ['é', 'Error']], [['a\tb'], ['日本']], [['abc', 'Comment'], [' ']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['a\tb'], ['→→'], ['→→', 'Todo']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['V', 'Error']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['long virtual line here', 'Visual']], [['日本'], ['日本'], ['XY']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[[' ', 'Error'], ['a\tb']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(4, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', 'alpha beta', '  indented'])
vsplit
vertical resize 30
resize 7
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['é', 'NonText'], ['V', 'Todo'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Directory']], [['→→', 'Error'], ['→→'], ['V', 'Directory']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 3\<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zt"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! G"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', 'x', 'alpha beta'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['XY'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['é', 'NonText']], [['é', 'Error']], [['a\tb', 'NonText']]], 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! \<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zz"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-b>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', 'alpha beta', '日本語 text', 'x', ''])
vsplit
vertical resize 30
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['long virtual line here', 'Comment']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', '日本語 text', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 30
resize 14
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['é', 'Visual']], [['→→'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['é']], [['abc'], ['→→', 'NonText'], [' ']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[[' ', 'Comment'], ['XY'], ['日本', 'NonText']], [['V'], [' '], ['XY', 'Directory']], [['a\tb']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', '  indented', 'tab	here	x', ''])
vsplit
vertical resize 12
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['XY', 'Comment'], ['é']], [['é', 'Search'], ['XY', 'Visual']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[[' '], [' ', 'Todo'], ['V', 'Comment']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['a\tb'], ['XY', 'Search'], ['a\tb', 'Visual']], [['abc', 'Todo']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
silent! execute "normal! L"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! M"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', 'alpha beta gamma delta epsilon zeta eta theta', 'x'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['日本'], [' ']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['long virtual line here', 'Directory'], ['V'], ['→→']], [['abc', 'NonText'], ['é']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['a\tb', 'Visual']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
silent! execute "normal! 4G"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! L"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zz"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', '日本語 text'])
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['V'], ['→→', 'Search'], ['é']], [['a\tb'], ['abc', 'Error']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'NonText']], [['XY'], ['abc'], ['abc']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Search'], ['abc'], ['V']]], 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! \<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zz"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 30
resize 7
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['abc', 'Todo']], [['日本', 'Search']], [['long virtual line here', 'Search'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Comment']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[[' '], ['V']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['→→', 'Visual'], ['→→', 'Comment'], [' ']], [['日本', 'Visual'], ['a\tb'], ['→→']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['abc']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-d>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-b>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', 'alpha beta', 'alpha beta gamma delta epsilon zeta eta theta', 'x'])
vsplit
vertical resize 40
resize 6
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Visual']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['é'], ['XY', 'Search'], ['XY']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['long virtual line here'], ['→→'], ['→→', 'Directory']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['abc'], ['日本'], ['a\tb', 'Todo']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(4, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zb"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! k"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', 'tab	here	x', 'alpha beta', 'x', ''])
resize 10
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[[' ', 'Visual'], ['é']], [['V', 'Directory'], ['→→']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 4, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'NonText']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(4, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 3k"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 3\<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'x'])
vsplit
vertical resize 12
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[[' ', 'Comment']], [['é'], ['abc']], [[' ']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['→→', 'NonText'], ['é', 'NonText']], [['V', 'NonText'], [' ', 'Error'], ['V', 'Directory']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['é', 'Todo']], [['abc']], [['XY', 'Search'], ['a\tb', 'Visual']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['a\tb']], [['abc'], [' ', 'Directory']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', 'tab	here	x', '  indented'])
vsplit
vertical resize 30
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['V', 'Error']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['XY']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! H"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zb"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', 'x', ''])
vsplit
vertical resize 20
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['a\tb'], [' '], ['日本', 'Directory']], [['long virtual line here', 'NonText'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['é']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['a\tb', 'NonText'], ['XY'], ['V']], [['V'], ['long virtual line here']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! L"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', 'alpha beta'])
vsplit
vertical resize 12
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['abc']], [[' '], ['abc']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['long virtual line here'], ['V', 'NonText'], ['abc', 'NonText']], [['abc', 'NonText']], [['a\tb'], ['V'], ['日本', 'Error']]], 'strict': v:false, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['é']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
silent! execute "normal! \<C-b>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'x', 'alpha beta', '  indented', '日本語 text'])
vsplit
vertical resize 30
resize 14
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['é', 'Comment'], [' '], ['日本']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['abc'], ['→→'], ['long virtual line here', 'NonText']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['→→', 'NonText'], ['V', 'Error'], ['é']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['é', 'Error'], ['é', 'Search']], [['XY', 'Todo']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['日本', 'Error']], [['long virtual line here']], [['long virtual line here'], ['long virtual line here', 'Directory']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
silent! execute "normal! \<C-f>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', 'alpha beta', 'x', '  indented', '日本語 text'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['→→'], ['long virtual line here']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Visual'], ['long virtual line here', 'Directory']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['日本', 'Error'], [' ', 'NonText']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[[' ', 'Todo'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['→→', 'Comment'], [' ', 'Comment']], [['é', 'Search'], ['a\tb', 'Visual']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
silent! execute "normal! \<C-b>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', '', 'alpha beta', '  indented'])
vsplit
vertical resize 20
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['long virtual line here', 'Directory']], [['a\tb']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
silent! execute "normal! 3\<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-b>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 40
resize 8
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['long virtual line here', 'Visual']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['abc', 'Directory'], ['XY', 'Comment'], ['→→']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['XY', 'Todo'], ['é']]], 'strict': v:false, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['→→'], ['abc', 'Error'], [' ']], [['XY', 'NonText']], [['日本'], ['→→']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', '', 'alpha beta'])
vsplit
vertical resize 12
resize 10
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['XY']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', '日本語 text', '  indented', 'tab	here	x'])
vsplit
vertical resize 40
resize 10
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['é', 'Error'], ['XY', 'Error'], ['abc']], [['→→', 'Error'], ['a\tb'], ['abc', 'Search']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['long virtual line here', 'Error'], ['XY']], [['a\tb'], ['XY']], [['XY']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
silent! execute "normal! \<C-f>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! G"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', 'alpha beta gamma delta epsilon zeta eta theta', 'alpha beta', 'tab	here	x'])
vsplit
vertical resize 12
resize 7
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['日本'], ['日本']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['a\tb', 'Error'], ['é']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', 'x', '', '  indented'])
vsplit
vertical resize 40
resize 10
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['日本'], ['long virtual line here'], ['abc']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['abc', 'Comment'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['日本'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['abc', 'Todo']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['XY'], ['XY', 'Directory'], ['→→']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(4, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(4, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', '日本語 text', 'x', '  indented'])
resize 8
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['é', 'Error'], ['a\tb', 'Search']], [['V', 'Error'], ['long virtual line here', 'NonText'], [' ', 'Visual']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['abc', 'Error'], ['a\tb', 'Visual'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Visual']], [['日本', 'Search'], [' ']], [[' ', 'Todo']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[[' ', 'Directory'], ['日本', 'Directory'], ['XY', 'Visual']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
silent! execute "normal! H"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! L"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', '日本語 text', 'x'])
resize 7
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['日本'], ['abc'], ['é', 'Search']]], 'strict': v:false, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-u>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-d>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', 'alpha beta gamma delta epsilon zeta eta theta', '', '  indented'])
vsplit
vertical resize 20
resize 10
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['é']], [[' ', 'Directory'], ['é']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Todo'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Directory'], ['long virtual line here']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['long virtual line here', 'Visual'], ['V', 'Visual'], ['abc', 'Error']], [['é']]], 'strict': v:false, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'NonText'], [' ', 'Todo'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Directory']], [[' ', 'Search'], ['V']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['é', 'NonText'], ['→→'], ['long virtual line here', 'Comment']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 3\<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! L"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 4G"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', 'alpha beta', '', 'alpha beta gamma delta epsilon zeta eta theta', 'x'])
vsplit
vertical resize 30
resize 8
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['abc', 'Search'], ['abc']], [['日本', 'Error'], ['é'], ['XY']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['abc', 'NonText'], ['V'], ['XY']], [[' ', 'NonText'], ['é', 'Comment']], [['é', 'Directory']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['abc'], ['XY']], [[' '], ['日本']], [['é', 'Comment']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(5, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(4, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-u>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! M"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', 'alpha beta', 'tab	here	x', 'alpha beta gamma delta epsilon zeta eta theta', ''])
vsplit
vertical resize 30
resize 6
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['abc', 'Todo'], ['日本']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
call cursor(5, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! gg"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! gg"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', 'x'])
vsplit
vertical resize 12
resize 7
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['→→', 'Search'], ['XY']], [['a\tb'], ['long virtual line here', 'Todo'], ['日本']], [['V'], ['abc', 'Search'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'NonText']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['long virtual line here'], ['XY'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Directory']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['XY', 'Search'], ['日本'], ['a\tb']], [['V'], ['a\tb', 'Todo']], [['XY']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['V', 'Directory']], [['→→']], [['V'], ['XY', 'NonText'], ['XY']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', '', 'alpha beta gamma delta epsilon zeta eta theta', 'x', 'tab	here	x'])
vsplit
vertical resize 40
resize 7
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 4, 0, {'virt_lines': [[['long virtual line here']], [[' '], ['V']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(4, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zz"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 3k"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'x', 'alpha beta'])
vsplit
vertical resize 40
resize 10
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['XY', 'Todo']], [['a\tb', 'Search'], ['XY', 'Todo']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 3k"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', 'x', 'alpha beta', '', '日本語 text'])
vsplit
vertical resize 40
resize 7
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['日本', 'Comment']], [['é', 'Todo']], [[' '], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Todo']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(4, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', '日本語 text'])
vsplit
vertical resize 20
resize 7
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['V'], ['a\tb', 'NonText']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'NonText'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Directory'], ['a\tb', 'Directory']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['→→', 'Todo']], [['abc', 'Error'], ['abc', 'Directory']], [['a\tb']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['V']], [['XY'], ['→→', 'Search']], [['long virtual line here', 'NonText']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['XY', 'NonText'], ['long virtual line here', 'Todo']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zt"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', 'tab	here	x', 'alpha beta gamma delta epsilon zeta eta theta'])
resize 14
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['é', 'Visual'], ['long virtual line here']], [['V']], [['é'], ['V', 'Todo']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['abc', 'Error'], ['XY']], [['é'], ['long virtual line here', 'Search'], ['V', 'Error']], [[' ', 'Directory'], ['abc']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['→→', 'NonText'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Directory'], ['日本']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
silent! execute "normal! zz"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zt"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zt"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', 'alpha beta gamma delta epsilon zeta eta theta', ''])
vsplit
vertical resize 20
resize 6
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['long virtual line here', 'Error'], ['XY', 'Search'], ['日本']], [['é'], ['a\tb'], [' ', 'Directory']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
call cursor(3, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zb"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', '', 'tab	here	x', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 30
resize 10
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['V', 'Directory']], [['long virtual line here'], ['V']], [['long virtual line here'], ['a\tb', 'Visual']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
call cursor(4, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! k"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zz"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 12
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['→→']], [['long virtual line here']], [['é']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zb"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', '', '日本語 text', 'x'])
vsplit
vertical resize 20
resize 14
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['→→'], ['XY'], ['日本', 'Comment']], [['a\tb', 'Error'], ['XY', 'Directory']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Error']], [['V', 'Visual'], ['→→']], [['a\tb', 'Search']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['abc']], [['abc'], ['é']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
call cursor(4, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(4, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', '  indented', 'alpha beta'])
vsplit
vertical resize 30
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['XY', 'Todo'], ['long virtual line here', 'NonText']], [['日本', 'NonText']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['日本'], ['abc', 'NonText'], ['日本']], [['a\tb', 'Error'], ['日本'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'NonText']], [['日本']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['a\tb'], ['abc']]], 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! zt"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', '日本語 text', 'tab	here	x', 'x', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 30
resize 14
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['a\tb', 'NonText']], [['XY', 'Todo']]], 'strict': v:false, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
silent! execute "normal! 2j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! L"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', '  indented'])
vsplit
vertical resize 20
resize 7
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['long virtual line here'], ['日本', 'Comment'], ['→→']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['long virtual line here', 'Search']], [['日本', 'Directory'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['abc', 'Error'], ['V', 'Search']], [[' '], ['long virtual line here', 'Directory'], ['V', 'Search']], [['a\tb', 'Error']]], 'strict': v:false, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! L"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! gg"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', 'tab	here	x', 'x', 'alpha beta gamma delta epsilon zeta eta theta', ''])
vsplit
vertical resize 12
resize 14
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ'], [' '], ['a\tb', 'Todo']], [['日本', 'NonText']]], 'strict': v:false, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['a\tb', 'Directory'], ['abc'], ['V']], [['abc', 'Todo'], ['日本', 'Error']], [['XY', 'Search'], ['V']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 4, 0, {'virt_lines': [[[' '], ['abc', 'Search']], [['→→'], ['XY', 'NonText']], [['→→', 'Directory'], ['a\tb']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['V', 'Visual']], [['long virtual line here', 'Directory'], [' ']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! M"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', '', 'alpha beta', '日本語 text', '  indented'])
vsplit
vertical resize 12
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['V', 'NonText'], ['XY']], [['日本', 'Error'], [' '], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['→→'], ['日本', 'Visual'], ['é', 'Todo']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(4, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! H"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', 'alpha beta'])
vsplit
vertical resize 30
resize 7
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['abc', 'Visual'], [' '], ['a\tb']], [['→→', 'Comment'], [' '], ['日本']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['XY', 'Visual'], ['XY', 'NonText']], [['long virtual line here', 'Todo'], [' '], ['→→', 'NonText']], [['→→', 'Comment'], ['abc']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['日本', 'Search'], ['a\tb', 'Comment'], ['→→', 'NonText']], [['long virtual line here', 'Visual'], ['é']], [['V', 'Comment'], ['é'], ['é']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[[' ', 'Error']], [[' ', 'Comment'], ['abc'], ['long virtual line here']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 4G"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! k"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', '日本語 text', 'tab	here	x', ''])
vsplit
vertical resize 20
resize 10
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['long virtual line here']], [['日本', 'Directory'], [' ']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', '  indented', 'tab	here	x'])
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['a\tb', 'Todo']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['V'], ['abc', 'Comment']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! M"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', 'alpha beta', 'x'])
vsplit
vertical resize 12
resize 6
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['日本']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['V'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! k"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! L"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 3k"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', 'alpha beta gamma delta epsilon zeta eta theta', '', 'tab	here	x', 'x'])
resize 10
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 4, 0, {'virt_lines': [[['V', 'Search'], [' ', 'Comment']], [['long virtual line here']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['abc'], ['abc', 'Search'], ['日本']], [['abc', 'Comment'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ'], [' ']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['long virtual line here', 'Visual']], [['XY', 'Directory'], ['a\tb', 'NonText'], ['日本']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['XY'], ['long virtual line here'], ['XY']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(3, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(4, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! gg"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', '日本語 text', '', 'tab	here	x'])
vsplit
vertical resize 12
resize 7
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['→→', 'Error'], ['long virtual line here'], ['XY']], [[' '], ['abc', 'NonText'], ['日本']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['a\tb'], ['日本', 'Search'], ['long virtual line here', 'Todo']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['long virtual line here']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['XY'], ['abc', 'NonText'], ['long virtual line here', 'Search']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', '', 'alpha beta', 'tab	here	x'])
resize 14
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['V'], ['V', 'Todo'], ['日本', 'Visual']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['abc', 'Directory'], [' ', 'NonText']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['V', 'Comment'], ['V']], [[' '], ['V']], [['long virtual line here', 'Comment']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['日本', 'Visual'], ['XY']], [['→→', 'Visual']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(4, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! L"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', 'tab	here	x', 'alpha beta'])
vsplit
vertical resize 40
resize 8
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['é']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-f>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', 'x', 'alpha beta gamma delta epsilon zeta eta theta', ''])
vsplit
vertical resize 20
resize 8
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['XY', 'Search'], ['XY'], ['V']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['abc'], ['V', 'Comment']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['abc', 'Comment'], ['XY', 'Comment'], ['abc']], [['XY'], ['→→'], ['é']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['a\tb', 'NonText']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[[' ', 'Search'], ['→→', 'Search'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Comment']], [['a\tb', 'NonText']], [['a\tb']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(4, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! M"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', ''])
vsplit
vertical resize 40
resize 10
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['→→'], ['a\tb', 'Visual'], [' ', 'Error']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['V', 'Error'], ['abc', 'NonText']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['a\tb', 'Search'], ['long virtual line here', 'Search'], ['V']], [['日本', 'Error'], ['a\tb']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['é', 'NonText'], ['XY'], ['long virtual line here']], [['abc'], ['abc'], [' ', 'Todo']], [['é', 'Visual'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['→→']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-f>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', '  indented', 'alpha beta gamma delta epsilon zeta eta theta', '日本語 text'])
vsplit
vertical resize 20
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['日本', 'Directory'], ['a\tb'], ['long virtual line here', 'Directory']], [['XY']], [['XY', 'Comment']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
silent! execute "normal! L"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! L"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 12
resize 8
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['a\tb'], ['XY', 'Comment']], [[' ', 'Comment'], ['V', 'Error'], ['a\tb', 'Search']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', 'tab	here	x'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['XY']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[[' ', 'NonText'], ['a\tb'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Visual']], [['→→'], ['a\tb', 'Error'], ['→→', 'Todo']], [['日本'], ['V'], ['→→']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['abc'], ['日本']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['XY', 'Comment'], ['V', 'Todo']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', 'tab	here	x'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['abc']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['a\tb', 'Todo'], ['XY', 'Error'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Directory']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zb"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-d>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! L"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', '日本語 text'])
vsplit
vertical resize 40
resize 8
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['日本'], [' ', 'Comment'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Visual']], [['long virtual line here', 'NonText'], ['abc', 'Search'], ['→→']], [['日本', 'Error']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 4G"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! H"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', ''])
vsplit
vertical resize 40
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['long virtual line here', 'Todo'], ['abc', 'Error']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', '', 'x', 'tab	here	x'])
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['long virtual line here', 'Visual'], ['→→', 'Search'], ['abc', 'Error']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['long virtual line here'], ['a\tb']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['日本', 'Comment']], [['é', 'Search'], ['abc', 'Directory'], ['日本']], [['日本', 'Directory'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['é', 'Error'], ['XY']], [['V', 'Error'], ['é'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Comment']], [['long virtual line here'], ['XY', 'Directory'], ['V', 'Visual']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(3, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', '', 'tab	here	x', 'alpha beta'])
vsplit
vertical resize 30
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[[' ', 'Comment'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Directory'], ['→→', 'Search']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Comment']], [['é', 'Directory'], ['a\tb', 'Search'], ['日本']]], 'strict': v:false, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
silent! execute "normal! k"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 3\<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 3\<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', ''])
vsplit
vertical resize 40
resize 14
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[[' ', 'Error'], [' ']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Visual']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-f>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', 'alpha beta', 'x', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 20
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['é', 'Todo']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['abc'], ['XY', 'Todo'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Comment']], [['long virtual line here'], ['XY'], ['long virtual line here', 'Directory']], [['é'], ['XY'], ['V', 'Visual']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', '', '日本語 text'])
vsplit
vertical resize 40
resize 8
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[[' '], ['a\tb', 'Todo'], ['abc', 'Error']], [['é']]], 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! \<C-b>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', 'alpha beta gamma delta epsilon zeta eta theta', '日本語 text', 'x', 'tab	here	x'])
vsplit
vertical resize 20
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['é', 'Todo']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['XY'], ['é'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Todo'], ['→→'], ['V', 'Directory']], [['a\tb']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[[' ', 'Directory'], [' ', 'Search'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Error']], [['日本', 'Visual'], [' ', 'Todo']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', 'alpha beta', '', 'tab	here	x'])
vsplit
vertical resize 40
resize 7
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[[' ']], [[' ', 'Search'], ['XY'], ['a\tb']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Directory']], [['abc', 'Search']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['日本', 'Visual']], [['a\tb'], ['long virtual line here', 'NonText'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['abc', 'Directory'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Directory'], ['V', 'Search']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['V', 'Todo'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['日本']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Todo'], ['→→', 'Search'], ['é']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', '日本語 text', '  indented', 'alpha beta', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 30
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['日本', 'Todo'], ['abc', 'Search']], [['V'], [' ']], [['long virtual line here', 'Error']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['é']], [['V', 'Visual'], ['日本'], ['long virtual line here', 'Directory']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
silent! execute "normal! \<C-d>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 30
resize 14
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Todo'], ['V', 'Search']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['V', 'Visual']], [[' ', 'Error'], ['XY', 'Comment'], ['V', 'Error']], [[' ']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['a\tb']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! gg"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! M"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! M"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', 'x', '', 'tab	here	x'])
resize 7
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['é', 'Directory'], ['é']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['a\tb']], [['XY', 'Todo']], [['abc'], [' ', 'Todo'], [' ']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-b>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', 'x', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 12
resize 8
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['a\tb', 'Error'], ['→→', 'Search']], [['XY', 'Directory']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(3, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', 'alpha beta', 'alpha beta gamma delta epsilon zeta eta theta', '  indented', 'x'])
vsplit
vertical resize 12
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Visual']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
silent! execute "normal! j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'x', '日本語 text'])
vsplit
vertical resize 20
resize 8
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Todo'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['abc', 'Search']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['XY'], ['V'], ['long virtual line here', 'NonText']], [['V', 'Error']], [['é'], ['a\tb'], [' ']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['é'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', 'alpha beta', 'tab	here	x', 'x'])
vsplit
vertical resize 30
resize 14
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['日本']], [['XY']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Comment']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(4, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-u>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'alpha beta', ''])
vsplit
vertical resize 40
resize 7
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['abc', 'Directory']], [['XY'], ['V'], ['→→', 'Directory']], [['V', 'Comment'], [' ', 'NonText'], ['é']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['abc', 'Todo'], ['V'], ['abc']], [['abc', 'NonText'], ['XY']], [['é'], ['→→', 'Comment'], ['a\tb', 'Error']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-d>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', '', '日本語 text', 'x'])
vsplit
vertical resize 12
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['é', 'Error'], ['XY'], [' ', 'Comment']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['→→', 'Todo'], ['V', 'NonText'], ['XY']], [['→→']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['V'], ['long virtual line here', 'Directory'], ['→→']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', 'alpha beta', 'alpha beta gamma delta epsilon zeta eta theta', '', '日本語 text'])
vsplit
vertical resize 12
resize 7
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['V'], ['日本'], ['XY', 'Todo']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['日本']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
silent! execute "normal! \<C-u>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', 'tab	here	x', 'alpha beta', '  indented'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Search'], ['abc', 'Directory']], [[' ', 'Visual'], ['abc', 'Error'], ['é', 'Error']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
silent! execute "normal! 4G"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', '日本語 text'])
vsplit
vertical resize 12
resize 8
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[[' '], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Search']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['abc', 'Visual'], ['abc', 'Todo']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['abc', 'Directory'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-b>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 3k"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! gg"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', '', '  indented', 'x', 'alpha beta'])
resize 6
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['é']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[[' ', 'Error'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Visual']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
silent! execute "normal! 3\<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-b>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', '日本語 text', ''])
vsplit
vertical resize 20
resize 10
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['a\tb']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['é', 'Directory']], [['abc'], [' ', 'Todo']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['V']], [['→→', 'Comment'], ['XY', 'Comment'], ['a\tb']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(3, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', '  indented', 'alpha beta gamma delta epsilon zeta eta theta'])
resize 10
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[[' ', 'Directory']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['V'], ['é', 'Search']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['日本'], ['V']], [['V', 'Todo'], ['é']], [['日本'], ['é']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['abc'], ['日本', 'Visual']], [[' '], ['V']], [['→→', 'Directory'], ['a\tb'], ['日本']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(3, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', '  indented'])
vsplit
vertical resize 40
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['→→', 'Directory'], ['V', 'Error']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['abc']], [['日本', 'Directory']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['日本', 'Directory'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['XY', 'Search']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['V', 'Todo']], [['XY'], ['XY', 'Todo'], [' ', 'Todo']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ'], [' '], ['XY', 'Directory']]], 'strict': v:false, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zt"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', 'x', 'alpha beta gamma delta epsilon zeta eta theta', '', 'tab	here	x'])
vsplit
vertical resize 40
resize 6
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 4, 0, {'virt_lines': [[['V', 'Directory'], ['V', 'Todo']], [['V', 'Directory'], ['XY', 'Todo']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['long virtual line here']], [['XY', 'Comment'], [' ', 'Comment'], ['→→', 'Directory']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['abc', 'Comment'], [' ']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['XY', 'Search'], [' '], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['V'], ['XY'], ['abc']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
call cursor(4, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(4, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-d>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 3\<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-u>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', '  indented', 'tab	here	x', ''])
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', 'x', '  indented', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 20
resize 7
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['long virtual line here']], [['long virtual line here', 'Todo'], ['→→', 'Search'], ['é', 'Search']], [['é']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(4, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zz"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', 'alpha beta', 'tab	here	x', '日本語 text'])
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['a\tb', 'Visual']], [['long virtual line here', 'Directory'], [' ']], [['a\tb', 'Search']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
silent! execute "normal! zb"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! G"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', 'x'])
vsplit
vertical resize 20
resize 8
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[[' ']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['a\tb'], ['long virtual line here', 'Error']], [['é'], ['abc']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['V', 'NonText'], ['→→', 'NonText']], [[' ', 'Error'], ['abc'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', 'alpha beta gamma delta epsilon zeta eta theta', '日本語 text'])
vsplit
vertical resize 20
resize 7
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['long virtual line here', 'Error']], [['long virtual line here', 'Todo'], ['long virtual line here', 'Todo'], ['é', 'Todo']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['abc', 'Error'], ['→→', 'Visual'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Todo']]], 'strict': v:false})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', '', '  indented', 'x', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 30
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['日本', 'Visual'], ['long virtual line here'], ['abc', 'Comment']], [['é'], ['→→']], [['é', 'NonText'], ['XY'], ['long virtual line here', 'Visual']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 4, 0, {'virt_lines': [[['a\tb'], ['XY'], [' ', 'Search']], [['V', 'Error'], ['long virtual line here'], ['abc']], [['long virtual line here', 'Directory'], [' ']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zz"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! G"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', 'x', 'alpha beta gamma delta epsilon zeta eta theta', 'alpha beta'])
vsplit
vertical resize 40
resize 7
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[[' ', 'Todo'], ['é'], ['日本', 'Todo']], [[' ', 'Search'], ['é', 'Todo'], ['long virtual line here']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['XY', 'Error']], [['→→', 'Visual']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['日本']], [['é']], [['é', 'Visual'], ['→→', 'Error'], ['V', 'Comment']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['XY']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(3, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2\<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', 'tab	here	x', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 20
resize 8
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['long virtual line here', 'Visual'], [' ', 'Todo']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['a\tb', 'Todo']], [['é', 'Directory'], [' ', 'Directory']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[[' ']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', '  indented'])
vsplit
vertical resize 20
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['→→', 'Search'], [' '], ['abc', 'Visual']], [['abc'], ['V', 'Directory'], ['→→']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-d>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! G"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', '日本語 text'])
vsplit
vertical resize 40
resize 8
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['abc'], ['long virtual line here'], ['日本']], [['V', 'Visual']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['V']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['a\tb', 'Search'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Error'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['a\tb']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['long virtual line here', 'Error'], [' ', 'Todo'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['日本', 'Search']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['→→'], ['a\tb']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', '', 'tab	here	x'])
vsplit
vertical resize 12
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['V', 'Visual'], ['→→', 'NonText'], ['→→', 'Todo']], [['a\tb'], ['XY'], ['→→', 'Directory']], [['é'], ['é', 'Search']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['日本', 'NonText']], [['abc'], ['a\tb', 'Todo'], ['é', 'Error']], [['a\tb'], ['é', 'Comment']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['abc', 'Search'], ['é'], ['日本', 'Visual']], [['abc', 'Directory'], ['→→', 'Visual']], [['→→', 'NonText'], ['XY'], ['a\tb', 'Directory']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['abc'], ['abc']], [['日本', 'NonText'], ['é', 'Comment']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-u>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', '', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 12
resize 7
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[[' '], ['long virtual line here'], ['日本']], [['é']]], 'strict': v:false, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['abc']], [['long virtual line here'], ['V', 'NonText']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'NonText'], ['→→'], ['abc', 'Comment']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['V']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[[' '], ['ZZZZZZZZZZZZZZZZZZZZZZZZ'], [' ', 'NonText']], [['V', 'NonText'], ['日本', 'Visual']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! H"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', 'tab	here	x', '日本語 text'])
vsplit
vertical resize 30
resize 6
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['a\tb']], [['abc'], ['→→', 'Error']], [['a\tb'], ['abc'], ['V', 'Search']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['long virtual line here']], [[' ', 'Visual'], [' '], ['a\tb', 'NonText']], [['é', 'Directory'], ['V'], [' ', 'Todo']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['abc', 'Visual'], [' ', 'Todo']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-b>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', 'alpha beta gamma delta epsilon zeta eta theta', 'alpha beta', 'x', 'tab	here	x'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['a\tb']], [['→→', 'Comment'], ['日本', 'Todo']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(5, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 4G"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! gg"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', 'x'])
vsplit
vertical resize 40
resize 10
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['abc'], ['long virtual line here', 'NonText'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Search']], [['é', 'Visual']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Error']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['XY', 'Comment']], [['V', 'Todo'], ['XY']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[[' '], ['V', 'Search']], [['a\tb', 'Error']], [['V'], ['XY', 'Todo']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['日本'], ['XY', 'Comment'], ['abc']], [['long virtual line here', 'Comment']], [['日本'], ['V']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! L"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', 'tab	here	x'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[[' ']], [['é']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['abc'], ['abc']], [['é', 'Directory'], ['XY', 'Directory'], ['a\tb', 'Visual']]], 'strict': v:false, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['abc', 'Comment'], ['long virtual line here', 'Comment'], ['日本', 'Search']], [['a\tb']], [['XY', 'Todo']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['abc']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Search']], [['é', 'Search'], ['→→', 'Comment'], ['long virtual line here']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', 'alpha beta gamma delta epsilon zeta eta theta', 'tab	here	x', '', 'alpha beta'])
vsplit
vertical resize 40
resize 14
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['→→'], ['a\tb']], [['é', 'Visual']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2\<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', 'tab	here	x', 'x', '', '日本語 text'])
vsplit
vertical resize 30
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[[' ']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['V']], [['V', 'Visual'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['V', 'Comment'], [' ', 'Visual']], [['XY']], [['abc', 'Search']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['é'], ['abc']], [['é']], [['a\tb']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[[' ']], [['long virtual line here'], ['日本']], [['→→']]], 'strict': v:false, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 3k"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', 'alpha beta'])
vsplit
vertical resize 20
resize 6
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['→→', 'Directory'], [' ', 'NonText'], ['é']]], 'strict': v:false, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['XY']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['abc', 'Directory'], [' ', 'Search']], [['→→', 'NonText'], ['日本', 'Visual'], ['→→']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['V']], [['long virtual line here', 'Visual'], ['a\tb']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['é']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! M"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', 'alpha beta', '', 'alpha beta gamma delta epsilon zeta eta theta'])
resize 6
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['→→'], ['V', 'Comment'], ['abc']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Visual'], ['XY', 'Comment']], [['→→', 'NonText']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
call cursor(4, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(4, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(4, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 4G"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! k"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! G"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', 'x', 'alpha beta gamma delta epsilon zeta eta theta', 'alpha beta', ''])
vsplit
vertical resize 40
resize 14
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 4, 0, {'virt_lines': [[['abc', 'Visual'], ['V']], [['long virtual line here', 'NonText']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 4, 0, {'virt_lines': [[['abc'], ['a\tb', 'Visual'], ['abc']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['abc'], ['XY']], [['a\tb'], ['long virtual line here', 'Comment']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(3, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-b>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 3k"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! k"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', 'alpha beta', 'tab	here	x'])
vsplit
vertical resize 40
resize 6
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['日本', 'Comment'], ['XY']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['abc', 'Error']], [['é', 'Comment']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zz"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 4G"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', 'tab	here	x', ''])
vsplit
vertical resize 30
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['é'], ['V'], ['→→']], [['abc'], ['a\tb', 'NonText'], [' ', 'Visual']], [['abc'], ['a\tb', 'NonText']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['long virtual line here']], [['a\tb']], [['XY', 'Visual']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['日本']], [['a\tb'], ['XY']], [['日本', 'Visual']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['XY'], ['a\tb']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Directory'], ['long virtual line here'], ['→→']]], 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! \<C-d>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', 'tab	here	x', 'alpha beta', ''])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Search'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Todo']], [['XY'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['a\tb', 'Error']], [['V', 'Error'], ['a\tb'], ['long virtual line here', 'Todo']]], 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! zz"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! L"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zt"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', '日本語 text'])
vsplit
vertical resize 20
resize 6
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['long virtual line here', 'Search'], [' ']], [['long virtual line here'], ['abc', 'NonText'], ['→→', 'Directory']], [['abc', 'Directory'], ['long virtual line here', 'Search'], ['→→', 'Error']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! M"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! G"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zb"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', 'tab	here	x', 'x'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[[' ']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['V', 'Visual'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Directory']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
silent! execute "normal! \<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', '', 'x'])
vsplit
vertical resize 40
resize 14
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['日本'], ['日本'], ['→→', 'Search']]], 'strict': v:false, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['abc']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 3\<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', 'tab	here	x', 'alpha beta gamma delta epsilon zeta eta theta', '日本語 text', '  indented'])
vsplit
vertical resize 12
resize 6
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 4, 0, {'virt_lines': [[['→→'], ['→→']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['a\tb'], ['a\tb']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 4, 0, {'virt_lines': [[['long virtual line here', 'Todo'], ['XY'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [[' ', 'Error'], ['V', 'Search']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['é', 'Search'], ['XY']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(4, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(5, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2\<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'x'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['a\tb', 'Visual'], ['XY', 'Search']], [['XY', 'Directory'], ['V']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['long virtual line here']], [['long virtual line here', 'Error'], ['日本'], ['→→', 'Comment']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', 'alpha beta'])
vsplit
vertical resize 20
resize 10
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['日本', 'Search'], ['long virtual line here', 'Comment']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['a\tb'], ['日本']], [['→→', 'Search'], ['long virtual line here', 'Visual']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['abc'], [' ', 'Todo'], ['é']], [['abc', 'Error'], ['abc', 'NonText']], [[' ']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['V'], ['a\tb', 'Search']], [['XY', 'NonText'], ['XY']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
silent! execute "normal! zt"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! G"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! gg"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', '', 'alpha beta'])
vsplit
vertical resize 12
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[[' ', 'Visual'], ['abc'], ['abc']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['abc', 'Visual']], [['→→', 'Visual'], ['long virtual line here', 'Search'], ['é', 'Visual']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['XY', 'Directory']], [['→→'], ['abc']], [['日本', 'Todo']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['XY', 'Search']], [['XY', 'Error'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Todo'], ['é']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', '日本語 text', 'tab	here	x', 'alpha beta', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 12
resize 10
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['a\tb', 'Comment']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['long virtual line here']], [['日本'], ['a\tb']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['V', 'Search']], [[' ', 'Directory'], ['abc']], [['XY', 'Directory']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(5, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(5, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', 'tab	here	x'])
resize 6
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['XY']], [['abc']], [['a\tb', 'Visual'], ['long virtual line here', 'Directory'], [' ']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['a\tb']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['日本'], ['a\tb']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['V'], [' ', 'Comment']], [['abc'], ['XY'], [' ']], [[' ', 'Error'], ['日本', 'Comment'], ['V']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 3\<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-d>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', 'x', '日本語 text'])
vsplit
vertical resize 40
resize 6
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['XY']], [['→→']], [['V'], ['→→']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['é', 'Error']], [['long virtual line here']], [['é'], ['→→', 'Comment'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 3\<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', '', 'x'])
vsplit
vertical resize 40
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[[' '], ['V'], [' ', 'Todo']], [['abc', 'Search'], ['V'], ['日本', 'Search']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['→→'], ['é', 'NonText']], [['V', 'Error'], ['日本', 'Comment'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Comment']], [['XY'], ['a\tb'], ['日本', 'Comment']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', 'alpha beta', 'tab	here	x'])
vsplit
vertical resize 40
resize 7
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['long virtual line here'], ['V']], [['a\tb', 'Search']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', '  indented', 'alpha beta gamma delta epsilon zeta eta theta', '日本語 text', 'tab	here	x'])
vsplit
vertical resize 12
resize 8
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[[' ', 'Visual'], ['V', 'Todo'], ['V']], [['V', 'NonText']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['é', 'Search']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['→→', 'Error'], ['abc', 'NonText']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 4, 0, {'virt_lines': [[['long virtual line here', 'Search'], ['a\tb'], ['XY', 'Error']], [['XY'], ['日本'], ['日本', 'Comment']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
silent! execute "normal! \<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 3\<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 3\<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', ''])
vsplit
vertical resize 30
resize 14
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[[' ', 'Search'], ['V'], ['é', 'Directory']], [['→→'], ['日本', 'Visual'], ['日本', 'NonText']], [['abc', 'Comment'], [' '], ['é', 'Error']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['日本', 'Comment'], ['a\tb', 'Search']], [['XY'], ['long virtual line here', 'Search'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['a\tb'], ['abc', 'NonText'], [' ']], [['long virtual line here'], ['a\tb']], [['long virtual line here'], [' '], [' ', 'Visual']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zt"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! G"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', '日本語 text', 'alpha beta gamma delta epsilon zeta eta theta', 'tab	here	x'])
vsplit
vertical resize 40
resize 14
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['long virtual line here'], ['a\tb', 'Error']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
call cursor(4, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! L"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! M"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', '  indented', 'x', '', 'alpha beta'])
vsplit
vertical resize 30
resize 14
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['日本', 'Directory']], [['V', 'Comment'], ['a\tb', 'Error'], ['long virtual line here', 'Comment']], [['→→', 'Comment']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['long virtual line here', 'Error'], ['a\tb', 'Search'], ['V', 'Todo']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 4, 0, {'virt_lines': [[['a\tb']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! k"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', 'alpha beta', '  indented'])
vsplit
vertical resize 12
resize 14
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['é', 'NonText'], ['→→', 'Directory']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['XY', 'NonText'], ['XY', 'Directory'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
silent! execute "normal! zb"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! k"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', 'alpha beta'])
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['→→', 'Search'], ['long virtual line here']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['V', 'Search']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['abc', 'Error'], ['a\tb'], ['V', 'Error']], [['V'], [' '], ['abc', 'NonText']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['日本', 'Search'], [' ', 'Visual'], ['V']], [['XY']], [['a\tb', 'Comment'], ['日本', 'Search']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', '', 'alpha beta'])
vsplit
vertical resize 30
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[[' ']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['→→', 'Visual'], ['abc'], ['long virtual line here']], [['日本', 'Comment'], ['a\tb']], [['→→'], ['long virtual line here', 'Directory']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['→→'], ['é', 'Error']], [['V', 'Directory'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Search'], ['long virtual line here']], [['a\tb'], ['long virtual line here', 'NonText']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! gg"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2\<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', '日本語 text', 'alpha beta gamma delta epsilon zeta eta theta', 'x'])
vsplit
vertical resize 20
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['XY', 'Todo'], ['V', 'NonText'], ['long virtual line here']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', 'alpha beta'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['long virtual line here', 'Todo'], ['abc', 'Search'], ['→→', 'Todo']], [['a\tb']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['é'], ['日本']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 3\<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', '  indented', 'alpha beta gamma delta epsilon zeta eta theta', 'tab	here	x', 'alpha beta'])
vsplit
vertical resize 40
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['abc']], [[' ', 'Todo'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Comment']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['日本'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['日本']], [[' '], ['a\tb', 'Comment']], [['日本', 'Search'], ['XY', 'Directory']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', '日本語 text', ''])
vsplit
vertical resize 20
resize 7
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['XY']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['abc']], [['long virtual line here', 'Search'], ['abc', 'Error'], ['V']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(3, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 3k"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', '', '日本語 text'])
vsplit
vertical resize 30
resize 7
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['a\tb', 'Error'], ['XY', 'Search'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['a\tb'], ['é'], ['é', 'Visual']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['→→'], ['abc', 'Directory']], [['XY', 'Visual'], ['V'], [' ']], [['XY', 'Directory']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(3, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', '  indented', 'tab	here	x'])
vsplit
vertical resize 40
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['abc'], [' ']], [['XY', 'Directory']], [['日本'], ['long virtual line here', 'NonText'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Todo']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['XY', 'Error'], ['a\tb', 'Comment']], [[' '], ['a\tb']], [['a\tb', 'Todo']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['V', 'Comment'], ['XY'], ['long virtual line here', 'Comment']], [['long virtual line here', 'Search'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['V', 'Error'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['abc']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['long virtual line here'], ['日本'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Search']], [['long virtual line here', 'Visual']], [['a\tb']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', ''])
vsplit
vertical resize 12
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['a\tb', 'Directory'], ['long virtual line here'], ['XY']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['→→']], [[' ', 'Error'], ['XY']], [['long virtual line here'], ['XY'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Directory']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zb"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', '日本語 text', '', 'tab	here	x', 'alpha beta gamma delta epsilon zeta eta theta'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 4, 0, {'virt_lines': [[['a\tb', 'Comment'], ['a\tb', 'Error'], ['abc']], [['long virtual line here'], ['long virtual line here', 'Error']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['é'], ['日本']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Search']], [['日本'], ['abc', 'Search']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(4, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(4, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zb"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', '', 'x', '  indented', 'alpha beta'])
resize 7
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[[' '], ['abc']]], 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 20
resize 6
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['XY', 'Visual'], ['XY']], [['abc', 'Error'], ['a\tb', 'NonText'], ['long virtual line here']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['XY', 'Search']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['XY', 'Error']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['é', 'Visual'], ['a\tb', 'Comment']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['long virtual line here', 'Comment']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 3\<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! k"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2\<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', '日本語 text', '  indented', 'x'])
vsplit
vertical resize 40
resize 8
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['long virtual line here'], ['é']], [['日本', 'Visual']]], 'strict': v:false, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(4, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2\<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-f>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zt"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', '日本語 text', 'alpha beta', 'tab	here	x'])
resize 8
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['V', 'Visual'], ['abc']], [['abc', 'Todo']], [['日本'], ['XY', 'Todo']]], 'strict': v:false, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
silent! execute "normal! \<C-f>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 3\<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! H"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['V'], ['a\tb'], ['é']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zb"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 3\<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', 'alpha beta gamma delta epsilon zeta eta theta', ''])
vsplit
vertical resize 12
resize 14
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['abc'], ['long virtual line here'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['abc', 'Visual'], ['a\tb', 'Todo'], ['V', 'Comment']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[[' ', 'Directory'], ['abc', 'Search'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [[' '], [' ']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zt"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-d>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! M"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', 'alpha beta gamma delta epsilon zeta eta theta', 'x', 'tab	here	x', ''])
vsplit
vertical resize 12
resize 10
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[[' ', 'Visual'], ['日本', 'Directory'], ['é']], [[' ']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 3\<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! H"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', 'alpha beta gamma delta epsilon zeta eta theta', '  indented', '日本語 text'])
vsplit
vertical resize 20
resize 10
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['long virtual line here', 'Search'], ['é']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', 'tab	here	x', 'alpha beta', '日本語 text', 'alpha beta gamma delta epsilon zeta eta theta'])
resize 7
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['é'], ['abc', 'Error'], ['日本', 'NonText']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(5, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! G"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', '日本語 text', '', 'alpha beta'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['V'], ['日本']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['→→'], [' ', 'Todo'], ['long virtual line here']], [['V'], ['é', 'Error'], ['→→']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', '日本語 text', '  indented'])
vsplit
vertical resize 12
resize 8
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['long virtual line here', 'Comment']], [['é', 'Error']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[[' '], ['abc', 'Error'], ['long virtual line here', 'Search']], [['a\tb'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Comment'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['é'], ['日本']], [['a\tb', 'Comment'], ['a\tb']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[[' ', 'Error'], ['é']], [['XY', 'NonText']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', 'alpha beta gamma delta epsilon zeta eta theta', '日本語 text', '  indented', ''])
vsplit
vertical resize 40
resize 10
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['long virtual line here']], [['V'], ['V', 'Search'], ['V']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! M"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', 'alpha beta', 'tab	here	x'])
vsplit
vertical resize 12
resize 10
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['é', 'Comment'], ['abc', 'Comment'], ['é', 'Directory']], [['XY', 'Search']], [['V', 'Error'], ['é'], ['abc', 'Directory']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['XY'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['long virtual line here', 'Comment'], ['é', 'Visual']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
silent! execute "normal! \<C-d>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'x', '', '日本語 text', 'tab	here	x'])
vsplit
vertical resize 12
resize 8
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['é'], ['XY', 'Comment']]], 'strict': v:false, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
silent! execute "normal! \<C-b>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', '日本語 text', 'tab	here	x', ''])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['XY'], [' ', 'Visual'], ['abc']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(4, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-y>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', '', 'alpha beta', 'x'])
vsplit
vertical resize 20
resize 10
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['XY']], [[' ', 'Directory'], [' ']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Search'], ['abc']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[[' ']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['long virtual line here'], ['日本', 'Todo']], [['abc'], ['XY', 'Directory'], [' ']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['abc', 'Todo'], ['abc', 'Search'], ['日本', 'Directory']], [['V'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['XY', 'NonText'], ['abc', 'NonText'], ['é', 'Error']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
silent! execute "normal! \<C-f>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zt"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! gg"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', 'alpha beta gamma delta epsilon zeta eta theta', '日本語 text', '', 'tab	here	x'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['日本', 'Error'], ['long virtual line here']], [['a\tb', 'NonText'], ['abc', 'Comment'], ['é']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 4, 0, {'virt_lines': [[['a\tb', 'Error'], ['XY']]], 'strict': v:false, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 4, 0, {'virt_lines': [[['abc'], ['é', 'Visual'], ['a\tb', 'NonText']], [['V', 'Visual'], ['XY']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['→→'], ['→→']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(5, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 3\<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-b>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! gg"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', 'tab	here	x', '', '日本語 text', 'alpha beta'])
vsplit
vertical resize 30
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['a\tb'], ['→→', 'Error']], [[' '], ['日本'], ['→→']], [['long virtual line here', 'Directory']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(4, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(4, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', 'alpha beta gamma delta epsilon zeta eta theta', 'alpha beta'])
vsplit
vertical resize 40
resize 8
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['a\tb'], ['abc']], [[' ', 'NonText']], [['abc', 'Visual']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'NonText'], ['é', 'Visual']], [['a\tb'], ['→→', 'Visual']], [['日本']]], 'strict': v:false, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(3, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! L"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', '  indented', 'alpha beta', '日本語 text', ''])
vsplit
vertical resize 20
resize 6
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['V', 'Visual']], [['XY', 'Search'], ['V'], ['long virtual line here']], [['long virtual line here', 'NonText'], ['long virtual line here']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['long virtual line here', 'Visual'], ['é', 'Search'], ['XY', 'Directory']], [['a\tb'], ['日本', 'NonText'], ['XY']], [['é', 'Error'], [' ']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['V'], ['XY']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['日本'], ['é', 'Search']], [['日本'], ['→→']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(4, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-b>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'tab	here	x', 'x', '  indented'])
vsplit
vertical resize 12
resize 6
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['XY']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Error'], ['long virtual line here'], [' ']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['é'], ['日本', 'Visual']], [['XY', 'Todo'], ['long virtual line here']], [['XY', 'NonText']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['V', 'Visual'], ['日本', 'Search']], [['é', 'Visual'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['V']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['V'], ['V'], ['日本', 'Directory']], [['日本', 'Comment'], ['→→'], ['abc', 'Visual']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(3, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(4, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', 'alpha beta gamma delta epsilon zeta eta theta', '日本語 text'])
vsplit
vertical resize 20
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['long virtual line here']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['日本', 'Error']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', 'tab	here	x'])
vsplit
vertical resize 40
resize 14
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['abc']], [['XY']]], 'strict': v:false, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['long virtual line here'], ['XY']], [[' ', 'NonText'], ['long virtual line here']], [[' '], ['→→'], [' ']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['long virtual line here', 'Todo'], ['a\tb']], [['日本', 'Comment'], ['long virtual line here'], ['abc', 'Search']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', '  indented'])
resize 14
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['→→', 'Error']], [[' '], [' '], ['→→', 'Search']], [['é', 'NonText'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['XY']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['XY']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', '  indented'])
vsplit
vertical resize 20
resize 6
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['XY']], [['é', 'Visual'], ['XY'], ['→→', 'Directory']], [['XY', 'Search'], ['é'], ['a\tb']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['a\tb', 'Search']], [['V', 'Directory']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['long virtual line here']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['→→'], ['日本']], [['XY', 'Todo']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! gg"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', 'alpha beta', '', 'x'])
vsplit
vertical resize 12
resize 6
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['é'], ['a\tb']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(3, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(4, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', '日本語 text', '', 'alpha beta gamma delta epsilon zeta eta theta', 'alpha beta'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 4, 0, {'virt_lines': [[['a\tb', 'Visual'], [' '], ['日本', 'Comment']], [['a\tb', 'Comment'], ['→→'], ['日本', 'Search']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['XY']], [['XY']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['abc'], ['日本']], [['é', 'Visual'], ['a\tb']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 4, 0, {'virt_lines': [[['XY'], ['abc']], [['abc', 'Todo']], [['é']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', 'alpha beta gamma delta epsilon zeta eta theta', '  indented'])
vsplit
vertical resize 30
resize 8
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['XY'], [' ', 'Search']], [[' '], ['a\tb'], ['XY']], [['long virtual line here', 'Todo']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['→→'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'NonText']], [['a\tb']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 3k"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', '  indented', '', 'alpha beta', 'x'])
vsplit
vertical resize 20
resize 6
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['long virtual line here', 'Comment'], [' '], ['é', 'Todo']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['é', 'NonText']], [['日本', 'Search'], ['é'], ['V']], [['é'], ['→→'], ['a\tb', 'Todo']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 4, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['XY'], ['V']], [['abc', 'Directory'], ['a\tb', 'Todo']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['abc', 'Search']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['abc']], [['V'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Comment']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(3, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! G"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-d>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', ''])
vsplit
vertical resize 30
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['long virtual line here', 'Comment']], [['日本'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Todo']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['日本'], ['日本', 'Directory']], [['V', 'Search']], [['V']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['XY', 'Search'], ['abc', 'Visual']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['日本'], ['abc'], ['V']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! gg"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! k"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', '日本語 text', '', 'x', 'tab	here	x'])
vsplit
vertical resize 12
resize 6
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['é', 'NonText']], [['V', 'Error'], ['a\tb']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zz"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', '', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[[' ', 'Search'], ['XY', 'NonText']], [['abc', 'Todo'], ['日本', 'Error']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[[' ', 'Visual']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! k"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', 'alpha beta', ''])
vsplit
vertical resize 12
resize 7
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Comment']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'NonText'], ['→→'], ['V', 'Search']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[[' ', 'Directory']], [['日本'], ['→→', 'Todo'], ['XY']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['abc', 'Visual'], ['→→', 'Visual'], ['é']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[[' ', 'Todo']], [['V', 'Comment'], [' ', 'Search']], [['XY', 'Error'], [' ', 'NonText'], ['é']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', '', 'alpha beta'])
vsplit
vertical resize 40
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['a\tb', 'Visual']], [['→→']], [['é', 'NonText'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Error'], ['a\tb', 'Visual']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['V'], ['é', 'Visual']], [['XY']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Todo']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['abc', 'Visual'], ['日本']], [['→→', 'Directory']], [[' '], ['é', 'Directory']]], 'strict': v:false, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['V', 'Directory']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', '  indented', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[[' '], ['XY']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['→→', 'Visual']], [['XY'], ['→→', 'Error'], ['XY', 'Error']], [['long virtual line here', 'NonText'], [' '], ['XY']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
call cursor(3, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', 'x', 'alpha beta'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['V'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['日本', 'Todo'], ['é', 'Visual']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['abc'], ['XY']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['é'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['XY', 'Comment'], ['→→', 'Todo']], [['日本'], ['abc']]], 'strict': v:false, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
silent! execute "normal! M"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zz"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zb"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', 'tab	here	x'])
vsplit
vertical resize 40
resize 10
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['abc'], [' ']], [['abc', 'Search'], ['long virtual line here']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[[' ', 'Todo']], [[' ', 'Search'], [' '], ['XY', 'Comment']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', 'tab	here	x'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['abc', 'Todo']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 3)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 4G"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! L"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zb"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', 'alpha beta', 'x'])
vsplit
vertical resize 30
resize 8
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['→→'], ['abc', 'Error']], [[' '], ['日本', 'Search']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['long virtual line here']], [[' ', 'Error'], [' ', 'Comment'], ['long virtual line here', 'Visual']], [['XY', 'Error'], [' ']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['long virtual line here', 'Directory']], [['V', 'Todo']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['日本']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
silent! execute "normal! M"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'alpha beta', '日本語 text', 'tab	here	x'])
vsplit
vertical resize 40
resize 6
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['é'], ['V', 'Comment'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['long virtual line here', 'Todo'], ['日本'], ['→→']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[[' '], ['long virtual line here', 'Todo'], ['XY']]], 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', 'alpha beta', 'alpha beta gamma delta epsilon zeta eta theta', '  indented'])
vsplit
vertical resize 12
resize 8
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['XY']], [['V']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['abc'], ['→→', 'Comment']], [['é', 'Error']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['日本'], ['→→', 'Todo']]], 'strict': v:false, 'virt_lines_above': v:true})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! G"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented', 'alpha beta gamma delta epsilon zeta eta theta', '日本語 text', ''])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[[' '], [' '], ['XY', 'Directory']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['XY', 'Search'], ['a\tb']], [['a\tb'], ['abc', 'Todo']], [['XY'], ['V'], ['→→', 'Directory']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['日本', 'Directory'], ['→→']], [['long virtual line here', 'Error'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ'], [' ', 'Comment']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Directory']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['é', 'Search']], [['long virtual line here', 'Search'], ['XY'], ['XY']], [['abc'], ['a\tb'], ['→→', 'Search']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
silent! execute "normal! 2j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', '  indented', 'tab	here	x', 'alpha beta', 'x'])
resize 7
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Todo'], ['V'], ['V', 'NonText']], [[' '], ['abc', 'Comment'], ['→→']], [['é'], ['日本', 'Comment']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Visual'], ['XY']], [['long virtual line here'], ['abc'], [' ']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['→→', 'Error'], ['→→', 'Visual'], ['日本']], [['a\tb', 'NonText']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! H"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 3\<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! L"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', 'tab	here	x', '', 'alpha beta gamma delta epsilon zeta eta theta', '日本語 text'])
vsplit
vertical resize 20
resize 14
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['V', 'Directory'], ['a\tb']], [['long virtual line here']], [['a\tb', 'Comment']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['XY'], ['long virtual line here', 'Comment']], [['XY']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['XY', 'Search']], [['long virtual line here', 'Visual'], ['XY']], [['abc']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(5, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(4, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', 'alpha beta gamma delta epsilon zeta eta theta', 'tab	here	x', ''])
vsplit
vertical resize 40
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['V', 'Visual'], ['V'], ['日本', 'Visual']], [['→→'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Comment'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Todo']], [['a\tb']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[[' ']], [['日本', 'Comment'], ['→→'], ['日本', 'Directory']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 3k"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 3\<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zb"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', 'x', 'tab	here	x'])
vsplit
vertical resize 30
resize 14
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['abc', 'NonText'], ['→→']], [['long virtual line here', 'Visual'], [' ', 'Directory']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', 'tab	here	x', 'x', 'alpha beta gamma delta epsilon zeta eta theta', '  indented'])
vsplit
vertical resize 20
resize 6
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['a\tb'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Todo'], ['→→']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['abc', 'NonText']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['日本', 'Directory'], ['long virtual line here', 'Comment']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['→→', 'NonText'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Search'], ['日本', 'Visual']]], 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! gg"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', '  indented', 'alpha beta gamma delta epsilon zeta eta theta', '', 'alpha beta'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[[' ', 'Todo'], ['V']], [['XY', 'Directory']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['é']], [['V']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(4, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(4, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', 'x', 'alpha beta'])
vsplit
vertical resize 12
resize 8
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['a\tb', 'Todo']], [['→→']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['V']], [['long virtual line here', 'Search'], ['long virtual line here', 'Search'], ['abc']], [['a\tb']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['日本', 'Visual'], [' ', 'Visual'], ['é']], [['XY', 'NonText'], ['a\tb'], ['日本']], [[' '], ['→→', 'Todo']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['→→'], ['V', 'Todo'], ['a\tb']], [['abc']]], 'strict': v:false, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
silent! execute "normal! gg"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! k"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', '日本語 text', '', '  indented', 'alpha beta'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 4, 0, {'virt_lines': [[['XY', 'Error']], [['long virtual line here', 'Comment'], ['a\tb'], ['日本']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['V'], ['é']], [['V', 'Search'], ['XY', 'Directory']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['XY', 'Search']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['XY', 'Search'], ['→→', 'Visual']], [['a\tb'], ['é'], [' ', 'Search']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', '  indented', 'x', '', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 12
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['a\tb']], [['日本', 'Comment'], ['é', 'Comment'], ['é']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['ZZZZZZZZZZZZZZZZZZZZZZZZ']], [['→→', 'Comment']], [['→→', 'NonText']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[[' ', 'Visual'], ['日本']], [['abc'], [' '], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Todo']], [['é']]], 'strict': v:false, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['V']], [['日本'], ['日本'], [' ']], [['é'], ['abc', 'Error']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(3, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(3, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(5, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! k"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', '  indented'])
vsplit
vertical resize 40
resize 10
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['→→', 'Visual'], ['long virtual line here', 'Visual'], ['abc']], [['long virtual line here', 'Todo'], [' ', 'Search'], ['a\tb', 'Todo']], [['→→'], ['XY', 'Search'], ['→→']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['日本'], ['abc']], [['long virtual line here'], ['long virtual line here']], [['XY']]], 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! 2j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-b>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', 'x'])
resize 8
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['long virtual line here']], [['日本', 'Comment'], ['é']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['é', 'Directory'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Comment']], [['XY'], ['V', 'Directory']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ'], ['é']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
let g:r = []
normal! gg0
call cursor(2, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! 2j"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! zb"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! gg"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', '', 'tab	here	x', 'alpha beta'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['V', 'Visual'], ['日本'], ['abc']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['日本', 'Error'], ['abc'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Todo']], [['XY', 'Search'], ['abc']], [['XY'], ['é']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['é', 'Comment'], ['a\tb', 'Comment']], [['日本'], ['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Todo'], ['XY', 'Todo']]], 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['→→', 'Search'], ['long virtual line here', 'Search'], ['V']], [['long virtual line here']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ']]], 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(4, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', 'alpha beta gamma delta epsilon zeta eta theta', 'x', '  indented', '日本語 text'])
vsplit
vertical resize 40
resize 5
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_lines': [[['long virtual line here', 'Directory']], [['é'], ['V'], ['XY', 'NonText']], [['ZZZZZZZZZZZZZZZZZZZZZZZZ', 'Directory'], ['XY', 'NonText'], ['a\tb', 'Search']]], 'strict': v:false, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
call cursor(4, 1)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
call cursor(5, 9)
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text', '  indented', '', 'tab	here	x', 'x'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['é', 'Visual'], ['long virtual line here', 'Todo'], ['XY', 'Error']]], 'strict': v:false, 'virt_lines_leftcol': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_lines': [[['→→', 'NonText'], ['a\tb']], [['abc', 'Visual']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_lines': [[['V', 'Visual']]], 'strict': v:false, 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_lines': [[['→→'], ['XY', 'NonText']]], 'strict': v:false, 'virt_lines_above': v:true, 'virt_lines_leftcol': v:true, 'virt_lines_overflow': 'scroll'})
let g:r = []
normal! gg0
silent! execute "normal! \<C-d>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
silent! execute "normal! \<C-e>"
redraw
call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])
let g:d = Win()
echo g:r
echo g:d
