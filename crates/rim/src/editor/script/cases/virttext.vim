set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 1, {'virt_text': {}, 'virt_text_pos': 'eol_right_align', 'priority': 5000})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 8, {'virt_text': [['→→']], 'hl_mode': 'blend'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 1, {'virt_text': [], 'virt_text_pos': 'eol_right_align'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 6, {'virt_text': [['·', ['Comment', 'Search']], ['→→', ['NonText', 'Error']]], 'virt_text_pos': 'eol', 'virt_text_win_col': 1, 'virt_text_hide': v:true, 'priority': 4096})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 2, {'virt_text': [], 'hl_mode': 'replace', 'hl_group': 'Todo'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 5, {'virt_text_pos': 'bad', 'virt_text_repeat_linebreak': v:true, 'priority': 1})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 3, {'virt_text': [['abc', ['Directory', 'Todo']], [''], ['ZZZZZZ']], 'virt_text_pos': 'overlay', 'virt_text_win_col': 11, 'hl_mode': 'bad', 'virt_text_hide': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 7, {'virt_text': [['abc', 'Todo'], ['x', 'Search'], ['·', 12]], 'virt_text_repeat_linebreak': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 7, {'virt_text': [['a\tb'], ['long text here', 'Error'], ['x']], 'virt_text_pos': 'right_align', 'virt_text_win_col': 4, 'priority': 5000})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'highlight'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 5, {'virt_text': [['abc', 'Search'], [' ']], 'virt_text_pos': 'overlay', 'priority': 5000})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 5, {'virt_text': [['日本', 'Comment']], 'hl_mode': 'replace', 'hl_group': 'Comment', 'end_col': 0})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 3, {'hl_mode': 'bad', 'virt_text_hide': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 6, {'virt_text': []})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'highlight'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 1, {'virt_text': [['long text here', ['Directory', 'NonText']]], 'virt_text_pos': 'eol_right_align', 'priority': 1, 'end_col': 5})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 2, {'virt_text': [['日本', ['NonText', 'Search']]], 'priority': 4096, 'hl_group': 'Visual', 'end_col': 2})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 5, {'virt_text': [], 'hl_mode': 'blend', 'virt_text_repeat_linebreak': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 4, {'virt_text_pos': 'inline', 'hl_mode': 'combine', 'end_col': 8})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'highlight'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 1, {'virt_text_win_col': 2, 'virt_text_repeat_linebreak': v:true, 'priority': 1})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 0, {'virt_text': [['', ['Directory', 'Comment']], [' '], ['é']], 'virt_text_win_col': 2, 'hl_mode': 'bad', 'virt_text_hide': v:true, 'hl_group': 'Error'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 4, {'virt_text': [['日本', 8], ['long text here', 5]], 'virt_text_hide': v:true, 'priority': 5000})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 9, {'virt_text': [[' ', 'Visual'], ['é', 7]], 'virt_text_repeat_linebreak': v:true, 'hl_group': 'Visual'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 6, {'virt_text': [['é', 'NonText'], ['x'], ['é', ['Search', 'NonText']]], 'hl_mode': 'replace'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 8, {'virt_text': [[1]]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 3, {'virt_text': [['abc', 10], ['·', 'Error'], ['ZZZZZZ', 'NonText']], 'virt_text_pos': 'inline', 'virt_text_win_col': 11})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 9, {'virt_text': [], 'virt_text_pos': 'right_align'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 4, {'virt_text': [['é'], ['·']], 'virt_text_pos': 'eol_right_align', 'virt_text_win_col': 2, 'hl_mode': 'blend'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 9, {'virt_text': [['x'], ['x', 'Comment']], 'hl_mode': 'replace'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 6, {'virt_text': [['é']], 'virt_text_pos': 'right_align', 'virt_text_win_col': 11, 'hl_group': 'Error'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 9, {'virt_text_pos': 'right_align', 'virt_text_repeat_linebreak': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 4, {'virt_text': [], 'virt_text_pos': 'eol', 'hl_mode': 'replace', 'virt_text_repeat_linebreak': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 7, {'virt_text': [['é']], 'hl_group': 'Visual'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'highlight'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 7, {'virt_text': [['a\tb'], ['日本', 8]], 'virt_text_win_col': 2, 'virt_text_hide': v:true, 'virt_text_repeat_linebreak': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 2, {'virt_text': [['a\tb', 'NonText'], ['·']], 'virt_text_pos': 'eol', 'virt_text_win_col': 8})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 9, {'virt_text': [[' ', 'NonText'], ['日本']], 'virt_text_pos': 'bad', 'virt_text_win_col': -2, 'hl_group': 'Search'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'highlight'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 5, {'virt_text': [['·', 6], ['日本', ['Error', 'Error']], ['é', ['Visual', 'Search']]], 'virt_text_pos': 'bad', 'priority': 100, 'hl_group': 'Search'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 0, {'virt_text': [], 'virt_text_pos': 'overlay', 'hl_group': 'Error', 'end_col': 0})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 3, {'virt_text': [['a\tb', ['Visual', 'Todo']], ['abc', 'Directory'], ['', ['Comment', 'Directory']]], 'virt_text_pos': 'eol_right_align', 'virt_text_win_col': 4, 'virt_text_hide': v:true, 'priority': 1})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 3, {'virt_text': [['·']], 'virt_text_pos': 'overlay', 'hl_mode': 'blend', 'virt_text_repeat_linebreak': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 8, {'virt_text': [['abc', 'Directory'], ['', 'Error'], ['long text here']], 'virt_text_hide': v:true, 'priority': 5000})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 0, {'virt_text': []})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 4, {'virt_text': [['abc', 'Visual'], ['abc', 12], ['abc', 'Error']], 'virt_text_pos': 'bad', 'virt_text_win_col': 7})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 2, {'virt_text': [['→→', 'Visual'], ['long text here', 'Todo'], ['ZZZZZZ']], 'virt_text_pos': 'right_align'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 9, {'virt_text': [['long text here', 10], ['é', 'Visual']], 'virt_text_win_col': 7, 'end_col': 1})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 4, {'virt_text': [['·', ['Comment', 'Directory']]], 'virt_text_pos': 'eol', 'hl_mode': 'combine', 'priority': 1, 'end_col': 5})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 1, {'virt_text': [], 'priority': 5000, 'end_col': 8})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 6, {'virt_text': [[' ', ['NonText', 'Comment']], ['abc', 'Directory']], 'hl_mode': 'bad'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 1, {'virt_text': [], 'virt_text_pos': 'inline', 'hl_mode': 'blend', 'virt_text_hide': v:true, 'hl_group': 'Visual', 'end_col': 8})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'highlight'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 4, {'virt_text': [['XY'], ['a\tb', 'Comment'], ['a\tb', ['Search', 'Visual']]], 'virt_text_pos': 'bad', 'end_col': 5})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 4, {'virt_text': [['XY', 'Directory'], [' ', 11]], 'virt_text_win_col': 0, 'hl_mode': 'blend', 'priority': 100})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 0, {'virt_text': [['a', v:true]], 'virt_text_pos': 'overlay'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 9, {'virt_text': [['ZZZZZZ', 'Search'], ['XY', ['Visual', 'Directory']]], 'priority': 100, 'end_col': 6})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 1, {'virt_text': [['x', ['Directory', 'Todo']]], 'virt_text_pos': 'inline'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'highlight'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 0, {'virt_text': [], 'virt_text_repeat_linebreak': v:true, 'priority': 1})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 2, {'virt_text': [['a', 'b', 'c']], 'virt_text_pos': 'overlay', 'hl_mode': 'replace', 'priority': 100})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 8, {'virt_text_win_col': 9, 'hl_mode': 'combine', 'end_col': 5})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 1, {'virt_text': [['abc'], ['é'], ['é']], 'virt_text_hide': v:true, 'priority': 1})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'highlight'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 2, {'virt_text': [['', 2], ['abc', ['NonText', 'Directory']], [' ', 'Directory']], 'virt_text_pos': 'eol_right_align', 'virt_text_repeat_linebreak': v:true, 'hl_group': 'Todo'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 3, {'virt_text': [['→→', 'Search'], ['a\tb', 'Search'], [' ']], 'virt_text_repeat_linebreak': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 1, {'virt_text': [['日本', ['Directory', 'Search']]], 'priority': 4096, 'end_col': 8})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 0, {'virt_text': [['', 5], ['ZZZZZZ', 'Error']], 'virt_text_hide': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 1, {'virt_text': [['XY', 9]], 'hl_mode': 'bad', 'virt_text_hide': v:true, 'priority': 100, 'end_col': 3})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 4, {'virt_text': [], 'virt_text_pos': 'inline'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 4, {'virt_text': [['', 'Todo'], ['·', 'Search'], ['·', 'Comment']], 'hl_mode': 'bad'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 2, {'virt_text': [], 'virt_text_pos': 'eol', 'priority': 100})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 7, {'virt_text': [], 'virt_text_pos': 'inline'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 0, {'hl_mode': 'blend'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 5, {'virt_text': [['→→', 7], ['x', 'Todo'], [' ', 'Error']], 'virt_text_pos': 'inline'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 1, {'virt_text': [['·', 'Visual'], ['é', 'Directory']], 'hl_mode': 'blend'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 1, {'virt_text': [['a', 'b', 'c']], 'virt_text_pos': 'bad', 'end_col': 0})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'highlight'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 6, {'virt_text': [['→→', 'Todo'], ['日本', 'Comment']]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 0, {'virt_text': [['a', v:true]], 'virt_text_pos': 'eol_right_align'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'highlight'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 3, {'virt_text': [['abc'], ['é'], ['a\tb', ['NonText', 'NonText']]], 'hl_mode': 'bad', 'virt_text_hide': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 6, {'virt_text': [], 'priority': 100})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'highlight'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 0, {'virt_text_pos': 'bad', 'hl_mode': 'replace', 'virt_text_hide': v:true, 'virt_text_repeat_linebreak': v:true, 'priority': 4096})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 3, {'virt_text': [['a\tb'], ['XY', 'Todo'], ['ZZZZZZ', ['Visual', 'NonText']]], 'priority': 1})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 8, {'virt_text': [['→→', 'NonText'], ['long text here', ['NonText', 'Visual']]], 'hl_group': 'Comment'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 5, {'virt_text_pos': 'right_align'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 8, {'virt_text': [['x'], ['x', 'Directory']], 'hl_mode': 'bad', 'end_col': 0})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 1, {'virt_text': [], 'virt_text_pos': 'bad', 'virt_text_repeat_linebreak': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 1, {'virt_text': [], 'virt_text_pos': 'eol_right_align', 'hl_mode': 'bad', 'priority': 100})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'highlight'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 4, {'virt_text_win_col': 0, 'virt_text_hide': v:true, 'hl_group': 'Comment'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 0, {'virt_text': [['XY', 'Visual'], ['abc', 'Visual']], 'virt_text_pos': 'overlay', 'hl_mode': 'blend', 'priority': 5000, 'end_col': 2})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 7, {'virt_text': [['é', 'Directory'], ['·', 'Search'], ['a\tb', 'Directory']], 'virt_text_win_col': 8, 'hl_group': 'Search'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 4, {'virt_text': [], 'virt_text_repeat_linebreak': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 1, {'virt_text': [['abc']], 'virt_text_pos': 'overlay', 'virt_text_win_col': 5})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 1, {'virt_text': [['·']], 'virt_text_hide': v:true, 'virt_text_repeat_linebreak': v:true, 'priority': 100})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 2, {'virt_text': [['·', 'Error'], ['é'], [' ', ['Comment', 'Directory']]], 'virt_text_pos': 'eol'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 5, {'virt_text': [[' ', 'Comment'], ['→→', 'Error'], ['日本']], 'hl_mode': 'blend'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 0, {'virt_text': [], 'virt_text_hide': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 0, {'virt_text': [['x', 'Visual']], 'virt_text_pos': 'eol_right_align', 'hl_group': 'NonText'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 5, {'virt_text': [], 'virt_text_pos': 'eol', 'hl_mode': 'combine', 'priority': 4096, 'hl_group': 'Search'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 2, {'virt_text': [['x']], 'virt_text_pos': 'right_align', 'virt_text_repeat_linebreak': v:true, 'hl_group': 'Todo'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 2, {'virt_text': [], 'virt_text_win_col': 4, 'priority': 5000})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 9, {'virt_text': [['XY', ['Todo', 'Todo']]], 'virt_text_pos': 'eol_right_align', 'virt_text_win_col': 5})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 3, {'virt_text': [['→→'], ['é', 'Comment'], ['XY', 'Error']], 'hl_mode': 'blend', 'virt_text_repeat_linebreak': v:true, 'priority': 5000})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 5, {'virt_text': [['XY', 'Visual'], ['abc'], ['abc', 'Search']], 'end_col': 8})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 3, {'virt_text': [['日本', 'Comment'], ['x']], 'virt_text_pos': 'overlay', 'hl_group': 'Search'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 9, {'virt_text': [['·', ['Visual', 'Todo']], ['long text here', 'Todo'], [' ', ['Search', 'Visual']]], 'virt_text_pos': 'inline'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 0, {'virt_text': []})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 7, {'virt_text': [[' '], ['', 'Directory']], 'virt_text_win_col': 9, 'virt_text_hide': v:true, 'priority': 1, 'hl_group': 'Todo'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 9, {'virt_text': [], 'virt_text_pos': 'right_align', 'hl_group': 'Directory', 'end_col': 7})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 3, {'virt_text_pos': 'overlay', 'virt_text_hide': v:true, 'priority': 1})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 5, {'virt_text': [['a\tb'], ['·', 'Todo']]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 0, {'priority': 4096, 'end_col': 3})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 3, {'virt_text': [['·', ['Todo', 'Visual']], ['', 'Directory']], 'hl_mode': 'blend', 'end_col': 6})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 8, {'virt_text': [[' ', 3], ['x', 'Todo']], 'virt_text_pos': 'overlay', 'virt_text_win_col': 12})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 5, {'virt_text': [['a\tb', 'Search'], ['日本', 12], ['·', ['Todo', 'Visual']]], 'end_col': 0})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 8, {'virt_text': [['日本', 'Todo'], ['XY', 'Search']], 'virt_text_pos': 'inline', 'virt_text_win_col': 12, 'priority': 5000})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 8, {'virt_text': [['a', 'b', 'c']], 'hl_mode': 'replace'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 2, {'virt_text': [['日本']], 'virt_text_hide': v:true, 'priority': 1, 'hl_group': 'Comment'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 3, {'virt_text': [], 'virt_text_pos': 'inline', 'hl_mode': 'bad', 'virt_text_hide': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 0, {'hl_mode': 'combine', 'virt_text_hide': v:true, 'priority': 100})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 1, {'virt_text': [['', 'Search']]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 0, {'virt_text': [['·', 'Search'], ['é']]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 8, {'virt_text': [['a\tb', 'Error'], ['', 'Visual']], 'virt_text_pos': 'eol_right_align', 'hl_mode': 'combine', 'virt_text_repeat_linebreak': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 2, {'virt_text': []})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 4, {'virt_text': [['a', 'b', 'c']]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 4, {'virt_text': [['ZZZZZZ'], ['abc', 'Error'], ['XY']]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 0, {'virt_text': [['a\tb', 'Error']], 'virt_text_pos': 'overlay', 'priority': 1, 'hl_group': 'Comment', 'end_col': 3})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 4, {'virt_text': [[' ', 'Comment'], ['abc'], ['x', 'Comment']], 'virt_text_pos': 'bad', 'priority': 4096})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 7, {'virt_text': [], 'virt_text_pos': 'right_align', 'virt_text_hide': v:true, 'priority': 1, 'end_col': 2})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 4, {'virt_text': [], 'hl_mode': 'combine'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 6, {'priority': 100, 'hl_group': 'Comment'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 0, {'virt_text': [], 'hl_group': 'Search'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 3, {'virt_text': [['日本', 'Comment'], ['abc', 'Directory'], ['']], 'virt_text_hide': v:true, 'hl_group': 'Visual'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'highlight'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 1, {'virt_text': [[]], 'virt_text_pos': 'right_align', 'priority': 4096})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 0, {'virt_text': [['x']], 'priority': 1})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 8, {'virt_text': [], 'virt_text_pos': 'eol', 'hl_group': 'Todo', 'end_col': 6})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 0, {'virt_text': [['a', v:true]], 'virt_text_pos': 'overlay', 'virt_text_hide': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'highlight'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 3, {'hl_group': 'Todo'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 2, {'virt_text': [['·', ['Directory', 'NonText']], ['ZZZZZZ', 'Comment']], 'virt_text_pos': 'eol', 'priority': 4096})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 6, {'virt_text': [['a', 'b', 'c']], 'virt_text_hide': v:true, 'end_col': 5})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 2, {'virt_text_pos': 'eol', 'priority': 1, 'end_col': 0})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 3, {'virt_text': [['日本', 'Search']], 'virt_text_pos': 'inline'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 0, {'virt_text': [['日本'], ['é', 'Error']], 'virt_text_pos': 'bad', 'priority': 1, 'hl_group': 'Directory', 'end_col': 5})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 0, {'virt_text': [['abc', 'Directory'], ['·', 'NonText']], 'virt_text_pos': 'eol', 'end_col': 1})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 0, {'virt_text': [['XY'], [' ', ['Directory', 'Directory']], ['', ['Comment', 'Comment']]], 'virt_text_pos': 'eol_right_align', 'hl_mode': 'blend'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 5, {'virt_text': [['·', 'Directory'], ['日本']], 'virt_text_pos': 'overlay', 'virt_text_win_col': 3, 'hl_mode': 'bad', 'virt_text_repeat_linebreak': v:true, 'priority': 5000, 'hl_group': 'Comment'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 7, {'virt_text': [], 'priority': 1})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 3, {'virt_text': [['long text here'], ['', 'Directory'], ['a\tb', 'Visual']], 'virt_text_pos': 'inline', 'priority': 100})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 3, {'virt_text_pos': 'overlay', 'hl_mode': 'bad', 'priority': 4096, 'end_col': 0})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 4, {'virt_text': [[' ', 'Visual']], 'hl_mode': 'replace'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'highlight'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 5, {'virt_text': [['日本', 'Comment']], 'hl_mode': 'bad'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 8, {'virt_text_pos': 'inline', 'hl_mode': 'bad', 'virt_text_repeat_linebreak': v:true, 'hl_group': 'Todo', 'end_col': 0})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 5, {'virt_text': [], 'virt_text_pos': 'right_align', 'hl_mode': 'bad'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 7, {'virt_text': [], 'virt_text_pos': 'eol_right_align', 'priority': 1})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 6, {'hl_group': 'NonText'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 0, {'virt_text': [], 'hl_mode': 'combine', 'priority': 1})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 6, {'virt_text': [['ZZZZZZ'], ['é']], 'virt_text_pos': 'eol_right_align'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 0, {'virt_text': [], 'virt_text_pos': 'inline', 'virt_text_win_col': 3, 'priority': 5000, 'end_col': 4})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 6, {'virt_text': [['XY', 'Todo']], 'virt_text_pos': 'bad', 'hl_mode': 'replace', 'end_col': 0})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 3, {'virt_text': [['a\tb', 'Error'], [' ', 'Todo']]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 8, {'virt_text': [['abc'], ['XY', 'Comment'], ['·']], 'hl_mode': 'replace'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 7, {'virt_text': [['a', v:true]], 'hl_mode': 'blend'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 7, {'virt_text': [['a\tb', 'Comment'], ['·'], ['', 'Visual']]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 0, {'virt_text': [['→→']], 'end_col': 4})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 8, {'virt_text': [['é'], ['é', ['NonText', 'Comment']]], 'hl_mode': 'combine', 'priority': 1})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 1, {'virt_text': [['日本', 'Error']], 'hl_mode': 'blend'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 0, {'virt_text': [['long text here', 'Directory']], 'virt_text_pos': 'right_align', 'virt_text_repeat_linebreak': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 5, {'virt_text': [['é', ['Directory', 'Directory']], ['ZZZZZZ']], 'virt_text_repeat_linebreak': v:true, 'hl_group': 'Directory', 'end_col': 7})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 1, {'virt_text': [[' ', 'Visual'], ['é', 'Comment']], 'virt_text_pos': 'inline'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 2, {'virt_text': [], 'virt_text_pos': 'eol', 'virt_text_repeat_linebreak': v:true, 'hl_group': 'Search', 'end_col': 8})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 0, {'virt_text_pos': 'overlay', 'virt_text_win_col': 6})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 7, {'virt_text': [['XY', 'Comment'], ['日本', 'Visual']], 'virt_text_pos': 'eol_right_align', 'priority': 5000})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 5, {'virt_text': [['abc', 'Search'], ['abc'], [' ', 'Visual']], 'virt_text_repeat_linebreak': v:true, 'end_col': 3})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 9, {'virt_text': [['·', 9], ['a\tb', 'Search']], 'virt_text_pos': 'bad', 'hl_mode': 'replace', 'end_col': 6})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 2, {'virt_text': [['long text here'], ['x', 'Comment'], [' ', 'Visual']], 'virt_text_pos': 'bad'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 0, {'virt_text': [['abc', 7]], 'virt_text_pos': 'overlay', 'hl_group': 'Todo'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 0, {'priority': 1, 'hl_group': 'Visual'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'highlight'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 0, {'virt_text': [['abc', 'NonText'], ['→→', 'Todo']], 'hl_mode': 'blend', 'priority': 4096, 'end_col': 7})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 4, {'virt_text': [['long text here'], [' ', 'Search'], ['a\tb', 12]], 'virt_text_pos': 'eol', 'virt_text_hide': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 8, {'virt_text': [['→→', 3]], 'hl_mode': 'combine', 'priority': 100})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 3, {'virt_text': [['XY', 'Visual'], ['a\tb', 6], ['日本', 'Comment']], 'hl_mode': 'replace'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 7, {'virt_text': [['日本'], ['é', 11], ['x', 'Todo']], 'hl_mode': 'bad', 'end_col': 5})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 8, {'virt_text': [[' ', ['Directory', 'Search']], ['é', ['NonText', 'Directory']], ['é', 'Error']], 'virt_text_pos': 'eol_right_align', 'hl_mode': 'blend'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 9, {'virt_text': [['é']], 'virt_text_pos': 'eol'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 9, {'hl_mode': 'bad', 'hl_group': 'Directory'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 9, {'virt_text': [], 'hl_mode': 'replace', 'virt_text_hide': v:true, 'end_col': 3})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 5, {'virt_text': [['abc', 'NonText'], ['a\tb'], ['日本', 'Comment']], 'virt_text_repeat_linebreak': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 7, {'virt_text': [], 'virt_text_win_col': 12})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'highlight'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 5, {'virt_text': [], 'hl_group': 'Directory'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 9, {'virt_text': [['ZZZZZZ', 'Search'], ['long text here', 'Search']], 'virt_text_pos': 'right_align', 'virt_text_win_col': 0})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 6, {'virt_text': [['→→'], ['XY'], ['·', 'Search']], 'virt_text_pos': 'eol', 'virt_text_hide': v:true, 'hl_group': 'Todo'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 1, {'virt_text': [['é', 'Directory']]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 9, {'virt_text_pos': 'eol_right_align', 'hl_mode': 'blend'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 6, {'virt_text': [['a', 'b', 'c']], 'hl_mode': 'combine'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 8, {'virt_text': [], 'virt_text_pos': 'overlay', 'hl_mode': 'bad', 'virt_text_repeat_linebreak': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 3, {'virt_text': [['XY', 'NonText'], ['long text here']], 'virt_text_repeat_linebreak': v:true, 'priority': 4096})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 4, {'virt_text': [['a', v:true]], 'virt_text_pos': 'inline', 'priority': 4096, 'hl_group': 'Error', 'end_col': 1})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 8, {'virt_text_pos': 'bad', 'virt_text_repeat_linebreak': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 6, {'virt_text': [['', 'Search'], ['abc', ['Todo', 'Search']]], 'virt_text_pos': 'bad', 'hl_mode': 'replace', 'virt_text_repeat_linebreak': v:true, 'end_col': 8})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 3, {'virt_text': [], 'virt_text_pos': 'overlay', 'end_col': 5})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 2, {'virt_text': [['abc'], ['·', 'Visual']], 'virt_text_pos': 'eol', 'virt_text_repeat_linebreak': v:true, 'priority': 5000, 'hl_group': 'Visual', 'end_col': 6})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 0, {'virt_text': [], 'virt_text_pos': 'eol', 'hl_mode': 'blend'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 1, {'virt_text': [[' ', 'Search']]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 5, {'virt_text': [['ZZZZZZ', 'NonText'], ['→→', 'NonText'], [' ']]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 4, {'virt_text': [[' ', 'NonText']], 'virt_text_pos': 'inline', 'virt_text_win_col': -1, 'priority': 4096})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 2, {'virt_text': [['a\tb', 'Visual'], ['·'], ['·', 'NonText']], 'virt_text_pos': 'eol', 'virt_text_win_col': 6})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 3, {'virt_text': [], 'virt_text_pos': 'inline', 'virt_text_win_col': 6, 'hl_group': 'NonText'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 8, {'virt_text': [['日本']], 'virt_text_pos': 'overlay'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 3, {'virt_text': [['XY', 'Directory'], ['x', ['Todo', 'Visual']], ['日本', 'NonText']], 'virt_text_pos': 'inline'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 5, {'virt_text': [['→→', 'Visual'], ['a\tb']], 'hl_mode': 'blend'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 8, {'virt_text': [[' ', 'Visual'], [' ', 'Search']], 'virt_text_pos': 'overlay', 'virt_text_win_col': 6, 'hl_mode': 'bad'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 2, {'virt_text': [[' ', 'Search'], ['→→', 'Search'], ['x']], 'virt_text_hide': v:true, 'priority': 4096, 'hl_group': 'Error'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 0, {'virt_text': [['é', 'Directory'], ['日本', 'Comment'], ['abc', 'Todo']], 'end_col': 2})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 6, {'virt_text': [['a\tb'], [' ']], 'virt_text_repeat_linebreak': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 9, {'virt_text': [], 'virt_text_pos': 'eol', 'virt_text_hide': v:true, 'virt_text_repeat_linebreak': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 7, {'virt_text_pos': 'right_align', 'virt_text_repeat_linebreak': v:true, 'priority': 1})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 1, {'virt_text': [['ZZZZZZ', 'Comment'], ['long text here', ['Directory', 'Search']]], 'virt_text_pos': 'right_align', 'hl_mode': 'bad'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'highlight'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 2, {'virt_text': [['', 'Todo'], ['·', 'Error'], ['é', 'Error']], 'virt_text_pos': 'overlay', 'priority': 100})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 5, {'virt_text_pos': 'bad', 'virt_text_win_col': 1})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 4, {'virt_text': [], 'virt_text_pos': 'eol', 'hl_group': 'Visual'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 7, {'virt_text': [['→→', 'Todo'], [' ', 'Error']], 'virt_text_win_col': 6, 'hl_mode': 'combine'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 1, {'priority': 100, 'hl_group': 'Todo'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 4, {'virt_text': [['XY', 'NonText']], 'virt_text_pos': 'right_align', 'virt_text_repeat_linebreak': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 0, {'virt_text': [['', 'Todo'], [' ', 'Search']], 'virt_text_win_col': 6, 'virt_text_repeat_linebreak': v:true, 'priority': 5000})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'highlight'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 3, {'virt_text': [['a', v:true]], 'virt_text_pos': 'inline', 'virt_text_repeat_linebreak': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 7, {'virt_text': [['·', 'Directory']], 'virt_text_pos': 'bad'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 3, {'virt_text': [], 'virt_text_pos': 'right_align'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 0, {'virt_text': [['XY'], ['日本'], ['日本', 'Search']], 'virt_text_hide': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 2, {'virt_text': [[]], 'virt_text_pos': 'overlay', 'virt_text_hide': v:true, 'priority': 100})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 9, {'virt_text': [['é'], ['·', 'Comment'], ['a\tb']], 'virt_text_repeat_linebreak': v:true, 'end_col': 6})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 9, {'virt_text': [['XY'], ['ZZZZZZ', 'NonText']], 'hl_mode': 'replace'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 6, {'virt_text': [['', 'Search']]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 9, {'virt_text': [['x']], 'virt_text_pos': 'right_align', 'end_col': 4})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 2, {'virt_text': [], 'hl_mode': 'combine'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 0, {'virt_text': [['·', ['Error', 'Error']]], 'virt_text_repeat_linebreak': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 4, {'virt_text': [['x'], ['日本', 9], ['XY', ['Comment', 'Search']]], 'virt_text_pos': 'overlay'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 2, {'virt_text': [['long text here', 'Directory'], ['→→']], 'end_col': 8})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 1, {})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 4, {'virt_text': 'x', 'end_col': 7})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 7, {'virt_text': [], 'virt_text_pos': 'overlay', 'end_col': 7})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 2, {'virt_text': [['·', 'Comment']], 'virt_text_pos': 'overlay'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 6, {'virt_text': [1], 'hl_group': 'NonText'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 4, {'virt_text_pos': 'eol', 'hl_mode': 'bad', 'end_col': 2})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 8, {'virt_text': [['a\tb', 'Visual']], 'hl_mode': 'replace', 'hl_group': 'Todo'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 1, {'virt_text': 'x'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 7, {'virt_text': [['', ['NonText', 'Error']], ['·'], ['XY', 'Comment']], 'virt_text_pos': 'inline', 'hl_mode': 'blend', 'priority': 1})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 3, {'virt_text_pos': 'eol', 'hl_group': 'NonText'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 3, {'virt_text': [['a\tb', 'Comment'], ['ZZZZZZ', 'Search'], ['日本', 'Search']]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 5, {'virt_text': [], 'hl_mode': 'replace'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'highlight'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 2, {'virt_text': [['日本', 'Todo'], ['日本', 'Comment']], 'hl_mode': 'combine'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 8, {})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 1, {'virt_text': [['·', 4]], 'virt_text_pos': 'eol'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 1, {'virt_text': [['abc', 'Error']], 'virt_text_win_col': 3})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 6, {'virt_text': [['abc'], ['é']], 'virt_text_hide': v:true, 'priority': 4096})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 1, {'virt_text': [], 'virt_text_pos': 'eol', 'virt_text_repeat_linebreak': v:true, 'priority': 4096})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 7, {'virt_text': [], 'virt_text_win_col': 3, 'hl_mode': 'blend', 'end_col': 0})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 2, {'virt_text': [['日本'], ['XY']], 'virt_text_pos': 'inline', 'virt_text_win_col': 12, 'hl_mode': 'blend', 'hl_group': 'NonText'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 9, {'virt_text': [['', 'Todo'], ['a\tb', 'Comment'], ['x', ['Directory', 'Visual']]], 'hl_mode': 'blend'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 6, {'virt_text': [[' ', 9], ['·', 'Comment'], [' ', 'Comment']], 'end_col': 7})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 5, {'virt_text': [], 'hl_group': 'Comment', 'end_col': 5})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 3, {'virt_text': [['abc', 'NonText'], ['→→', 'NonText'], [' ', 'Error']], 'virt_text_win_col': 3, 'hl_mode': 'blend'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 2, {'virt_text': [['日本', 'Directory']], 'virt_text_pos': 'overlay', 'virt_text_hide': v:true, 'end_col': 8})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 5, {'virt_text': [['ZZZZZZ']], 'hl_mode': 'blend'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'highlight'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 9, {'virt_text': [['日本', 'Directory'], ['→→', 'NonText']], 'virt_text_pos': 'bad', 'hl_mode': 'blend', 'priority': 5000})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 4, {'virt_text': [], 'virt_text_pos': 'eol', 'hl_mode': 'bad', 'priority': 4096, 'hl_group': 'Visual'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 3, {'virt_text': [['long text here']], 'virt_text_hide': v:true, 'priority': 100})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 8, {'virt_text_pos': 'eol', 'virt_text_win_col': 0, 'hl_mode': 'blend', 'end_col': 0})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 5, {'virt_text': [], 'hl_mode': 'bad', 'virt_text_hide': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 1, {'virt_text': [['é', 'NonText'], ['', 5]], 'virt_text_pos': 'eol_right_align', 'end_col': 2})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 9, {'virt_text': [], 'virt_text_pos': 'inline'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 3, {'virt_text_pos': 'inline'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 7, {'virt_text': [[' '], ['·', ['Todo', 'Comment']]], 'virt_text_win_col': 10, 'virt_text_repeat_linebreak': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 6, {'virt_text': [[1]], 'virt_text_hide': v:true, 'virt_text_repeat_linebreak': v:true, 'priority': 4096, 'end_col': 6})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 3, {'virt_text': [['ZZZZZZ'], ['long text here', 'Directory'], ['abc', 'NonText']], 'virt_text_pos': 'inline', 'virt_text_hide': v:true, 'virt_text_repeat_linebreak': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 7, {'virt_text': [['日本', ['NonText', 'Todo']], ['long text here']], 'virt_text_pos': 'eol', 'virt_text_repeat_linebreak': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 1, {'virt_text': [['XY', 'NonText'], ['x', 10], ['a\tb']], 'virt_text_pos': 'bad', 'virt_text_win_col': -2, 'hl_mode': 'combine', 'hl_group': 'Directory'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 7, {'virt_text_pos': 'right_align', 'hl_mode': 'replace', 'virt_text_repeat_linebreak': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 8, {'virt_text': [[]], 'virt_text_pos': 'bad', 'hl_mode': 'blend'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 0, {'virt_text': [['a\tb'], ['XY'], ['a\tb', 'Visual']], 'virt_text_pos': 'right_align'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 3, {'virt_text': [['ZZZZZZ', 'Visual']], 'virt_text_pos': 'inline', 'virt_text_repeat_linebreak': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 6, {'virt_text': [['long text here', ['NonText', 'Directory']], [''], ['XY']], 'virt_text_pos': 'inline', 'end_col': 1})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'highlight'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 8, {'virt_text': [['a\tb', 'Visual'], ['a\tb', 'Search']], 'hl_mode': 'combine'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 9, {'priority': 1, 'end_col': 8})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 2, {'virt_text': [['日本', ['Directory', 'NonText']], ['a\tb', 'Error']], 'virt_text_hide': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 3, {'virt_text': [], 'virt_text_hide': v:true, 'end_col': 4})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 9, {'virt_text': [], 'virt_text_pos': 'eol'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 9, {'virt_text': [['long text here', ['Comment', 'Visual']], ['x', 'Visual'], ['x', 1]], 'virt_text_pos': 'eol_right_align', 'virt_text_win_col': 7, 'end_col': 5})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 2, {'virt_text_pos': 'bad', 'virt_text_win_col': 6, 'priority': 100})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 4, {'virt_text_pos': 'eol', 'virt_text_win_col': 9, 'hl_mode': 'replace', 'virt_text_repeat_linebreak': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'highlight'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 0, {'virt_text': [['a', 'b', 'c']], 'hl_mode': 'replace'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 7, {'virt_text': [['a\tb']]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 6, {'virt_text': 'x', 'virt_text_pos': 'overlay', 'virt_text_win_col': 9})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 6, {'virt_text_pos': 'eol'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 5, {'virt_text_pos': 'eol_right_align', 'priority': 100, 'hl_group': 'Error'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 2, {'virt_text': [[1]], 'end_col': 5})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 6, {'virt_text': [['ZZZZZZ', 'Search']]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'highlight'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 5, {'virt_text': {}, 'virt_text_pos': 'eol_right_align', 'hl_group': 'Todo'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 0, {'virt_text': [['é'], ['x', ['Comment', 'NonText']]], 'virt_text_repeat_linebreak': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 4, {'virt_text': [['XY']], 'virt_text_pos': 'overlay'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 9, {'virt_text_pos': 'overlay', 'hl_mode': 'bad', 'priority': 100})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 5, {'virt_text': [['·', 'Error']], 'virt_text_win_col': 12, 'priority': 5000})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 1, {'virt_text': [], 'virt_text_pos': 'eol_right_align', 'end_col': 7})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 1, {'virt_text': {}, 'virt_text_pos': 'eol_right_align', 'virt_text_repeat_linebreak': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 0, {'virt_text': [['ZZZZZZ', 'Search']], 'virt_text_pos': 'overlay'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 1, {'virt_text': 'x'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 8, {'virt_text_pos': 'inline', 'hl_mode': 'bad', 'priority': 100, 'end_col': 4})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 2, {'virt_text': [['abc', 'Search'], ['·', 'Search'], ['→→', 'Comment']], 'virt_text_pos': 'right_align'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 6, {'virt_text': [], 'virt_text_pos': 'right_align'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 4, {'virt_text': [['']], 'virt_text_pos': 'overlay', 'priority': 5000, 'end_col': 6})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 1, {'virt_text': [['·', ['NonText', 'NonText']], ['XY', 'Directory'], ['日本']], 'virt_text_pos': 'eol', 'hl_mode': 'blend', 'hl_group': 'Error'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 2, {'virt_text_repeat_linebreak': v:true, 'priority': 4096})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 3, {'virt_text': [[' ', 'Visual'], ['']], 'virt_text_win_col': 8, 'hl_mode': 'bad'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 5, {'hl_mode': 'bad', 'virt_text_repeat_linebreak': v:true, 'priority': 100})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'highlight'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 2, {'virt_text': [], 'hl_mode': 'bad', 'virt_text_repeat_linebreak': v:true, 'hl_group': 'NonText'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 1, {'virt_text': [['', 0]], 'virt_text_repeat_linebreak': v:true, 'hl_group': 'Comment'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'highlight'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 8, {'virt_text': [['日本', ['Search', 'Directory']]], 'hl_mode': 'blend'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 9, {'virt_text': [], 'virt_text_pos': 'bad', 'priority': 100, 'hl_group': 'Error'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 0, {'virt_text': []})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 1, {'virt_text': [['ZZZZZZ', 'NonText'], ['long text here', 'Search'], ['→→', 3]], 'virt_text_pos': 'inline', 'priority': 5000, 'hl_group': 'Todo'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 2, {'virt_text': [], 'virt_text_pos': 'inline', 'virt_text_repeat_linebreak': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 5, {'virt_text': [['x', 'Search'], ['·', ['Comment', 'Comment']]], 'priority': 1})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 6, {'virt_text': [['→→']], 'hl_mode': 'bad'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 4, {'virt_text': 'x', 'virt_text_pos': 'inline', 'priority': 100})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 1, {'virt_text': [[' ', ['Directory', 'Comment']]], 'virt_text_hide': v:true, 'priority': 4096, 'end_col': 3})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 2, {'virt_text': [['', 'Todo']], 'hl_mode': 'bad', 'virt_text_hide': v:true, 'virt_text_repeat_linebreak': v:true, 'hl_group': 'Visual', 'end_col': 7})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 0, {'virt_text': [['é', 'Error'], ['→→', 'Todo']], 'hl_mode': 'bad', 'virt_text_repeat_linebreak': v:true, 'priority': 4096})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 5, {'virt_text': [['ZZZZZZ', 'Visual'], ['abc', 'Comment'], ['→→']], 'hl_group': 'Search'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 4, {'virt_text': [['long text here', ['Directory', 'Search']]], 'hl_group': 'Todo', 'end_col': 7})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 9, {'virt_text': [['x', 'Todo'], ['abc', 'Todo'], ['→→', 'Error']], 'virt_text_pos': 'overlay', 'virt_text_hide': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 0, {'priority': 4096})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 4, {'virt_text': [['a\tb', 'Todo'], ['', 'Search']], 'virt_text_pos': 'bad', 'hl_mode': 'blend', 'priority': 4096})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 0, {'virt_text': [['long text here'], ['é', 'Todo'], ['', ['Comment', 'Todo']]], 'virt_text_pos': 'right_align', 'virt_text_hide': v:true, 'priority': 100})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 1, {'virt_text': [[' ', 12], ['long text here'], ['long text here', ['Search', 'Directory']]], 'virt_text_pos': 'bad', 'virt_text_win_col': -2, 'hl_mode': 'combine', 'priority': 1, 'hl_group': 'Directory'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 4, {'virt_text': [['a\tb', 'NonText']], 'virt_text_repeat_linebreak': v:true, 'priority': 4096, 'end_col': 8})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'highlight'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 4, {'virt_text': [['é'], [' ', 'Error'], ['long text here', ['NonText', 'Error']]], 'virt_text_pos': 'inline'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'highlight'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 0, {'virt_text': [['x', 'Visual']], 'hl_mode': 'blend', 'virt_text_hide': v:true, 'hl_group': 'Comment', 'end_col': 3})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 5, {'hl_mode': 'blend'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 4, {'virt_text': [['ZZZZZZ', 'Todo'], ['é', 'Search']], 'virt_text_pos': 'bad', 'hl_group': 'Todo'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 1, {'virt_text': [], 'virt_text_pos': 'eol', 'virt_text_hide': v:true, 'hl_group': 'Todo'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 2, {'virt_text': [], 'virt_text_pos': 'bad', 'virt_text_win_col': 10})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 5, {'virt_text': [['x', 'Search']], 'virt_text_pos': 'eol', 'virt_text_win_col': -2, 'hl_mode': 'blend', 'virt_text_repeat_linebreak': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 1, {'virt_text': [], 'virt_text_pos': 'inline', 'hl_mode': 'bad', 'priority': 1})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 8, {'virt_text': [['x', 'NonText'], ['long text here', 'Comment']], 'virt_text_pos': 'eol_right_align', 'hl_mode': 'blend'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 9, {'virt_text': [], 'priority': 4096, 'hl_group': 'Todo'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 1, {'virt_text': [], 'virt_text_pos': 'right_align', 'priority': 100})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 3, {'virt_text': [['x', 'Error'], ['long text here', 'Todo']], 'hl_mode': 'combine', 'priority': 5000, 'hl_group': 'Todo'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'highlight'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 4, {'virt_text': [], 'priority': 1})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 4, {'virt_text_pos': 'right_align'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'highlight'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 3, {'virt_text': [], 'hl_mode': 'replace', 'hl_group': 'Search'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 9, {'virt_text': [['x', ['Comment', 'Comment']], ['long text here', 'Directory'], ['', 'Search']], 'virt_text_pos': 'eol', 'virt_text_win_col': 6, 'priority': 1})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 8, {'virt_text': [[' ', 'Error'], ['', 'Todo']]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 3, {'virt_text': [['é']]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 0, {'virt_text': [['·', 'Visual'], ['long text here', 'Todo']]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 3, {'virt_text': {}, 'virt_text_win_col': 0, 'virt_text_hide': v:true, 'priority': 100})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 5, {'priority': 4096, 'hl_group': 'NonText'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 8, {'virt_text': [], 'virt_text_pos': 'eol', 'hl_mode': 'blend', 'priority': 4096})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 4, {'virt_text': [], 'virt_text_pos': 'overlay', 'priority': 4096, 'hl_group': 'Search'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 3, {'virt_text': [[''], ['→→']], 'virt_text_pos': 'eol', 'priority': 5000})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 0, {'virt_text': [], 'virt_text_pos': 'overlay', 'priority': 1, 'end_col': 5})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 9, {'virt_text': [['x', 'Error'], [''], ['abc', 8]], 'hl_mode': 'combine', 'priority': 5000, 'end_col': 0})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 9, {'virt_text': [], 'virt_text_pos': 'bad', 'virt_text_win_col': 5, 'virt_text_hide': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 1, {'virt_text': [['→→', 'Directory'], ['ZZZZZZ', 'Directory'], ['XY']], 'virt_text_win_col': 11})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 7, {'virt_text': [['é'], ['x', 'Error']], 'virt_text_pos': 'eol_right_align'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 8, {'virt_text': [['a\tb', 'Search'], ['é', 'NonText'], ['a\tb']], 'end_col': 7})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 3, {'virt_text': [['x']], 'virt_text_pos': 'bad', 'end_col': 2})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 9, {'virt_text': [['long text here', 'Visual'], ['abc', 'Visual'], ['日本', 'Comment']], 'virt_text_win_col': -2, 'virt_text_hide': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 0, {'virt_text': []})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 9, {'virt_text': [['XY', 'Error']], 'virt_text_hide': v:true, 'priority': 100})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 0, {'virt_text': [['·'], ['ZZZZZZ', 'Todo']], 'virt_text_pos': 'right_align', 'virt_text_win_col': -2})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 5, {})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 1, {'virt_text': 'x', 'virt_text_win_col': 9, 'hl_mode': 'combine'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 5, {'virt_text': [['→→', 'Todo']], 'virt_text_pos': 'eol', 'hl_mode': 'combine', 'hl_group': 'Error'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'highlight'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 6, {'virt_text': [['abc'], ['a\tb', ['Search', 'Error']]], 'virt_text_pos': 'overlay', 'virt_text_win_col': 9, 'virt_text_repeat_linebreak': v:true, 'priority': 1, 'end_col': 7})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 3, {'virt_text': [['日本', 'Error'], ['é', ['Search', 'Search']]], 'virt_text_pos': 'bad', 'hl_group': 'Comment'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 7, {'virt_text': [['x', 'Search'], ['→→']], 'virt_text_pos': 'overlay', 'virt_text_win_col': -2, 'priority': 100, 'hl_group': 'Error'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 4, {'virt_text_pos': 'overlay', 'hl_mode': 'replace'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'highlight'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 8, {'virt_text': [['x', 'Todo'], ['日本', 'Todo'], ['·']], 'hl_mode': 'bad'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 2, {'virt_text': [], 'virt_text_pos': 'inline', 'priority': 4096})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 0, {'virt_text': [], 'virt_text_pos': 'right_align', 'virt_text_repeat_linebreak': v:true, 'priority': 5000})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 6, {'virt_text': [['é', ['Directory', 'Todo']], [' ', 'Directory'], ['', 'Error']], 'virt_text_pos': 'overlay'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 5, {'virt_text': [['→→'], ['']], 'virt_text_repeat_linebreak': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 9, {'virt_text': [['日本', 'NonText'], ['a\tb', 'Error'], ['é', 2]], 'virt_text_pos': 'bad'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'highlight'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 8, {'virt_text': [['long text here']], 'priority': 4096, 'end_col': 7})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 6, {'virt_text': [['long text here'], ['', ['Visual', 'Visual']], ['long text here', 'NonText']]})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'highlight'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 9, {'virt_text': [['a\tb', 'Todo'], ['abc', 3], ['long text here', 'Visual']], 'hl_mode': 'bad', 'hl_group': 'Visual', 'end_col': 3})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 7, {'virt_text': [], 'virt_text_pos': 'eol_right_align', 'hl_mode': 'blend', 'priority': 100})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 4, {'virt_text': [['é', 'Comment'], [' '], ['XY', 'Todo']], 'end_col': 8})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 3, {'virt_text': [['日本', 'Comment']], 'virt_text_pos': 'overlay'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 5, {'virt_text': [['long text here'], ['abc', 4]], 'hl_mode': 'blend'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 7, {'virt_text': [['a\tb', 'Search'], ['', 'Todo'], ['']], 'virt_text_pos': 'inline', 'virt_text_hide': v:true, 'virt_text_repeat_linebreak': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 1, {'virt_text': [['abc', 'Todo']], 'virt_text_pos': 'overlay', 'virt_text_win_col': -2, 'hl_mode': 'bad', 'priority': 5000, 'hl_group': 'Visual'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 6, {'virt_text': [['→→', 0], ['', 'Todo']], 'virt_text_pos': 'eol', 'hl_mode': 'replace', 'priority': 4096, 'end_col': 0})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 3, {'virt_text': [], 'end_col': 5})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'highlight'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 7, {'virt_text': [['XY', 'Comment'], ['é', 'Comment']], 'virt_text_pos': 'eol', 'priority': 100, 'hl_group': 'Error'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 0, {'virt_text': [['日本', 'NonText']]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 1, {'virt_text': [], 'virt_text_pos': 'eol', 'virt_text_win_col': 4})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 2, {'virt_text_pos': 'inline', 'virt_text_repeat_linebreak': v:true})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 2, {'virt_text': [['日本'], ['abc', 12]], 'priority': 1})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 3, {'virt_text': [['XY', 'Directory']], 'virt_text_win_col': 10, 'hl_mode': 'blend', 'virt_text_repeat_linebreak': v:true, 'hl_group': 'Error'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'highlight'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 2, {'virt_text_pos': 'right_align'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 3, {'virt_text': [['é', 'NonText']], 'hl_mode': 'bad', 'virt_text_repeat_linebreak': v:true})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 4, {'virt_text': [], 'virt_text_pos': 'eol', 'virt_text_hide': v:true, 'priority': 1})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 1, {'virt_text': [['long text here', 'Search'], ['日本', 'Search'], ['日本', ['Search', 'Error']]], 'hl_mode': 'blend'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 4, {'virt_text_pos': 'eol_right_align', 'virt_text_hide': v:true, 'priority': 4096, 'hl_group': 'Visual'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 9, {'virt_text': [['日本'], ['→→', 'Search']]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 8, {'virt_text': [['x', 'Visual'], ['→→', 'Directory'], ['·', ['NonText', 'Directory']]], 'virt_text_pos': 'inline', 'hl_mode': 'combine'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 7, {'virt_text': [], 'hl_mode': 'bad', 'virt_text_hide': v:true, 'priority': 5000})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 0, 5, {'virt_text': [['x'], ['XY'], ['→→', 'Todo']]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 2, {'hl_mode': 'blend'})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 7, {'virt_text': [['', 'Search']]})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 7, {'virt_text': [], 'virt_text_repeat_linebreak': v:true, 'priority': 5000})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_text'}))
"---
set report=1000
call setline(1, ['alpha beta', 'second line', ''])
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
echo Try({-> nvim_buf_set_extmark(0, g:ns, 1, 4, {'virt_text': [[' ', ['Search', 'Todo']], ['long text here', 'Search']], 'virt_text_win_col': 9})})
echo Try({-> nvim_buf_set_extmark(0, g:ns, 2, 0, {'virt_text': 'x', 'virt_text_pos': 'right_align'})})
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))
echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'highlight'}))
"---
set nonu noru nosc
set nowrap
set list
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['·', 'Directory'], ['→→'], ['é', 10]], 'virt_text_pos': 'overlay', 'strict': v:false, 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['→→']], 'virt_text_pos': 'eol', 'strict': v:false, 'virt_text_repeat_linebreak': v:true})
call nvim_buf_set_extmark(0, ns, 1, 1, {'virt_text': [[' ']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['x', 'Error'], ['→→', 'Search'], ['x']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_mode': 'replace', 'priority': 4096})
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
call setline(1, ['日本語 text ünï with wide'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 30, {'virt_text': [['→→', 'Search'], ['ZZZZZZ', ['Directory', 'Todo']]], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 0, 14, {'virt_text': [['x', 'Directory'], ['→→']], 'virt_text_pos': 'right_align', 'strict': v:false})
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
call setline(1, ['aaaaaaaaaaaaaaaaaaaa', '', '  indented line'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['·', 'Todo']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 17, {'virt_text': [['', 'Visual'], ['ZZZZZZ', 'Visual']], 'virt_text_pos': 'right_align', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['é', 'Directory'], ['a\tb', 4], ['日本', 'Visual']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine', 'priority': 10})
call nvim_buf_set_extmark(0, ns, 0, 16, {'virt_text': [['→→', 'Visual'], ['→→', 'Todo'], ['x', ['Comment', 'Directory']]], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 10})
let g:r = []
normal! gg0
call cursor(2, 9)
call add(g:r, Where())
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
call setline(1, ['alpha beta', 'tab	here	x', 'bbbbbbbbbbbbbbbbbbb', 'x'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [['abc', 'Directory'], ['·']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_group': 'Directory', 'end_col': 8})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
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
call setline(1, ['  indented line'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 15, {'virt_text': [['abc', 'Visual']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 7, {'virt_text': [['x', 12], ['XY', 'Search'], ['é', 'Todo']], 'virt_text_win_col': 3, 'strict': v:false, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 0, 8, {'virt_text': [['x', 'Todo'], [' ', 'Search']], 'virt_text_win_col': 4, 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [['→→', 4], ['long text here', 'Comment']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 10, 'hl_group': 'Todo', 'end_col': 9})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set cul
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', '', 'cccccccccccccccccc', 'aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 13, {'virt_text': [[' '], ['long text here', 'Directory']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 24, {'virt_text': [['long text here', 'Error']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 2, 8, {'virt_text': [['abc', 'Comment']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 3, 18, {'virt_text': [['日本', 'Directory'], ['é', 'Visual'], ['a\tb', 'NonText']], 'virt_text_pos': 'eol', 'strict': v:false})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(4, 20)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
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
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 2, {'virt_text': [['long text here'], [''], ['·', 'Todo']], 'virt_text_win_col': 15, 'strict': v:false, 'priority': 4096})
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(1, 3)
call add(g:r, Where())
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
call setline(1, ['  indented line', 'bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 8, {'virt_text': [['日本', 6]], 'virt_text_pos': 'eol', 'strict': v:false})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(2, 9)
call add(g:r, Where())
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
call setline(1, ['aaaaaaaaaaaaaaaaaaaa', '日本語 text ünï with wide'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['·']], 'virt_text_pos': 'eol', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'hl_group': 'Visual', 'end_col': 14})
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(2, 3)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text ünï with wide', 'bbbbbbbbbbbbbbbbbbb', 'alpha beta', 'aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_text': [['·', 'Todo'], ['日本', 'Directory'], ['abc']], 'virt_text_pos': 'right_align', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 29, {'virt_text': [['日本', 'Directory']], 'virt_text_pos': 'eol', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'priority': 4096})
let g:r = []
normal! gg0
call cursor(2, 9)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set list
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 18, {'virt_text': [['→→', ['Directory', 'Visual']], ['ZZZZZZ', 'Comment'], ['é', 'Search']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 0, 8, {'virt_text': [['long text here'], ['long text here']], 'virt_text_pos': 'right_align', 'strict': v:false, 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['é', ['Comment', 'NonText']], ['abc', ['Search', 'Todo']], ['é', 'Visual']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [['é', 7], ['·'], ['é', 'Comment']], 'virt_text_win_col': 5, 'strict': v:false, 'hl_mode': 'combine', 'hl_group': 'NonText', 'end_col': 11})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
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
call setline(1, ['  indented line', 'aaaaaaaaaaaaaaaaaaaa', 'cccccccccccccccccc', ''])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 18, {'virt_text': [['·', 'Todo'], ['→→', ['Search', 'Visual']]], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 1, 5, {'virt_text': [['long text here'], ['abc', 'Comment']], 'virt_text_pos': 'right_align', 'strict': v:false, 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 1, 7, {'virt_text': [['·'], ['é', 'NonText'], ['ZZZZZZ']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'hl_group': 'NonText', 'end_col': 18})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where())
call cursor(1, 9)
call add(g:r, Where())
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
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [['', 'Directory'], ['XY', 'Error']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_group': 'Error', 'end_col': 6})
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set nowrap
set list
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented line', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 14, {'virt_text': [['x', ['Visual', 'Search']]], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 12, {'virt_text': [['XY', ['Visual', 'Comment']], ['long text here'], ['']], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 1, 32, {'virt_text': [[' '], [' ', 'Directory']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['→→', 'Search']], 'virt_text_win_col': 14, 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'priority': 5000})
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
call setline(1, ['bbbbbbbbbbbbbbbbbbb', '日本語 text ünï with wide', 'dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 38, {'virt_text': [['']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [['→→'], ['', 'Todo'], ['é', 'Visual']], 'virt_text_pos': 'right_align', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 24, {'virt_text': [['a\tb', ['Error', 'Todo']], ['é', 'NonText'], ['XY']], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_group': 'Todo', 'end_col': 24})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where())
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
call setline(1, ['  indented line', 'alpha beta', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 8, {'virt_text': [['', 'Todo'], ['', 12], ['ZZZZZZ']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'virt_text_repeat_linebreak': v:true})
call nvim_buf_set_extmark(0, ns, 1, 4, {'virt_text': [['XY', 'Todo']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 4, {'virt_text': [['日本'], ['XY', 'Visual'], ['ZZZZZZ']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 2, 20, {'virt_text': [['a\tb', ['Todo', 'Visual']], ['a\tb', 9]], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_group': 'NonText', 'end_col': 24})
let g:r = []
normal! gg0
call cursor(2, 9)
call add(g:r, Where())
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd', 'alpha beta'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 4, {'virt_text': [[' ', 'Error'], ['日本'], ['XY', ['NonText', 'Search']]], 'virt_text_pos': 'overlay', 'strict': v:false, 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 0, 39, {'virt_text': [['x', 8]], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace', 'priority': 10})
call nvim_buf_set_extmark(0, ns, 1, 7, {'virt_text': [['日本', 'Search'], ['·', 1]], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 1, 4, {'virt_text': [['long text here', 1], ['é']], 'virt_text_win_col': 3, 'strict': v:false, 'hl_group': 'Comment', 'end_col': 4})
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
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
call setline(1, ['alpha beta', 'alpha beta gamma delta epsilon zeta eta theta', 'dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 13, {'virt_text': [['·', 'NonText']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_group': 'NonText', 'end_col': 30})
call nvim_buf_set_extmark(0, ns, 2, 23, {'virt_text': [['a\tb', 'Directory']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 24, {'virt_text': [['XY', ['Directory', 'Directory']], ['→→', ['Search', 'Todo']]], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine', 'virt_text_repeat_linebreak': v:true})
call nvim_buf_set_extmark(0, ns, 2, 3, {'virt_text': [['·'], ['XY']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_mode': 'replace', 'hl_group': 'Todo', 'end_col': 25})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where())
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
call setline(1, ['x', '日本語 text ünï with wide', 'bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 12, {'virt_text': [['·'], ['ZZZZZZ', 'Comment'], ['', 'Comment']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine', 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 2, 8, {'virt_text': [['x', 'Search']], 'virt_text_pos': 'eol', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(3, 9)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd', '', 'cccccccccccccccccc', 'bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [[''], ['·'], ['', 'Comment']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 3, 8, {'virt_text': [[' ', 'Visual'], ['a\tb'], ['', 'Visual']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace', 'priority': 4096, 'hl_group': 'Visual', 'end_col': 12})
call nvim_buf_set_extmark(0, ns, 3, 10, {'virt_text': [['', 'Todo']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 2, 18, {'virt_text': [['', ['Search', 'Todo']]], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_mode': 'replace', 'priority': 5000, 'hl_group': 'Search', 'end_col': 18})
let g:r = []
normal! gg0
call cursor(4, 1)
call add(g:r, Where())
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 25, {'virt_text': [['abc'], ['·'], ['·', 'NonText']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine', 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['·']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'priority': 4096, 'hl_group': 'Error', 'end_col': 25})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbbbbbbbbbbbbbbbbbb', 'aaaaaaaaaaaaaaaaaaaa'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['→→', 'Directory']], 'virt_text_pos': 'eol_right_align', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 6, {'virt_text': [['ZZZZZZ', 'Todo']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine', 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 1, 16, {'virt_text': [['é']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace'})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(2, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented line', 'tab	here	x', '日本語 text ünï with wide', ''])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 8, {'virt_text': [['XY', ['Search', 'Search']], ['', 'Search'], ['é', 'Directory']], 'virt_text_pos': 'right_align', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'priority': 10, 'hl_group': 'Search', 'end_col': 10})
call nvim_buf_set_extmark(0, ns, 2, 30, {'virt_text': [['', 'NonText'], ['abc', 'Comment']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_mode': 'combine', 'virt_text_repeat_linebreak': v:true})
let g:r = []
normal! gg0
call cursor(4, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aaaaaaaaaaaaaaaaaaaa', 'x', '日本語 text ünï with wide', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 16, {'virt_text': [['ZZZZZZ'], ['日本', 'Error']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine'})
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
call setline(1, ['alpha beta'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['', 'NonText'], ['x'], ['a\tb', ['Error', 'Visual']]], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['·', 'Search'], ['abc']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 0, 10, {'virt_text': [['long text here', ['Visual', 'Visual']], [' ', 'Todo'], [' ', 'Search']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 0, 10, {'virt_text': [['·']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 4096, 'hl_group': 'Visual', 'end_col': 10})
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
call setline(1, ['bbbbbbbbbbbbbbbbbbb'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['日本', 'NonText'], ['é']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['a\tb', 'Todo']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_group': 'Search', 'end_col': 3})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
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
call setline(1, ['tab	here	x', 'dddddddddddddddddddddddddddddddddddddddd', 'alpha beta', '日本語 text ünï with wide'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['ZZZZZZ']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['ZZZZZZ', 'Directory'], ['XY', 'Search'], ['·', ['Error', 'Error']]], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_group': 'Todo', 'end_col': 3})
call nvim_buf_set_extmark(0, ns, 1, 31, {'virt_text': [['日本'], ['日本', 'Directory'], ['ZZZZZZ', 'NonText']], 'virt_text_pos': 'right_align', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'hl_group': 'Directory', 'end_col': 39})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where())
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
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 10, {'virt_text': [['', 'NonText'], ['é', 'Error'], ['é', 'Search']], 'virt_text_pos': 'overlay', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aaaaaaaaaaaaaaaaaaaa', 'cccccccccccccccccc'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 9, {'virt_text': [['·', ['Todo', 'Search']], ['long text here']], 'virt_text_pos': 'right_align', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'hl_group': 'Todo', 'end_col': 9})
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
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
call setline(1, ['tab	here	x'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [[' ', 5], ['abc', 'Directory'], ['XY', 'Directory']], 'virt_text_win_col': 16, 'strict': v:false, 'hl_mode': 'replace', 'priority': 4096, 'hl_group': 'Todo', 'end_col': 9})
call nvim_buf_set_extmark(0, ns, 0, 8, {'virt_text': [['abc', 'Todo'], [' ', ['Visual', 'Directory']]], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_group': 'Error', 'end_col': 10})
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [[' ']], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [[' ', 9], ['ZZZZZZ', ['Directory', 'Todo']], ['·', 'Search']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_mode': 'combine'})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where())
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
call setline(1, ['  indented line', 'bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['XY', 'Directory']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 5000})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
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
call setline(1, ['日本語 text ünï with wide'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['long text here', 'Visual'], ['日本', 11]], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['日本']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 26, {'virt_text': [['long text here'], ['a\tb']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 10})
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
call setline(1, ['日本語 text ünï with wide', 'alpha beta gamma delta epsilon zeta eta theta'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 32, {'virt_text': [['日本', 'Directory'], ['a\tb']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace', 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 1, 36, {'virt_text': [['a\tb'], ['', 'Search']], 'virt_text_win_col': 19, 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 1, 6, {'virt_text': [['é'], ['é'], ['ZZZZZZ', ['Error', 'Directory']]], 'virt_text_pos': 'eol', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 9)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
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
call setline(1, ['x'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['abc'], ['abc', 'Todo']], 'virt_text_win_col': 9, 'strict': v:false, 'hl_mode': 'replace', 'priority': 5000})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', '  indented line', 'alpha beta'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [['XY', 'NonText'], ['x', 'Error']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 2, 5, {'virt_text': [['long text here', 5], ['long text here', 'Visual'], ['→→', 4]], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine', 'hl_group': 'NonText', 'end_col': 9})
call nvim_buf_set_extmark(0, ns, 1, 13, {'virt_text': [['·', 'Directory'], ['ZZZZZZ', 'Comment'], ['XY']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['é'], [' ', 5], ['·', 'Search']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'priority': 10})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where())
call cursor(3, 9)
call add(g:r, Where())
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
call setline(1, ['', 'alpha beta', 'x'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 2, {'virt_text': [['ZZZZZZ', 'NonText']], 'virt_text_pos': 'right_align', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 5, {'virt_text': [['ZZZZZZ'], ['·', 'NonText'], ['']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_repeat_linebreak': v:true})
let g:r = []
normal! gg0
call cursor(3, 3)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set nowrap
set list
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', 'dddddddddddddddddddddddddddddddddddddddd', '日本語 text ünï with wide'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 24, {'virt_text': [['·'], ['é', 'Visual']], 'virt_text_pos': 'overlay', 'strict': v:false, 'priority': 10, 'hl_group': 'Error', 'end_col': 25})
call matchadd('Search', 'a')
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd', 'cccccccccccccccccc'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 12, {'virt_text': [['ZZZZZZ', 'NonText'], ['abc', 'Error']], 'virt_text_pos': 'eol_right_align', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['ZZZZZZ', ['Todo', 'Comment']]], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_group': 'Comment', 'end_col': 15})
call nvim_buf_set_extmark(0, ns, 1, 18, {'virt_text': [[' ', 8]], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 20, {'virt_text': [[' '], ['x', 'Visual']], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_mode': 'replace', 'priority': 4096})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where())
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
call setline(1, ['  indented line'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 7, {'virt_text': [['abc', 'Directory'], [' ', 'Comment']], 'virt_text_pos': 'right_align', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 13, {'virt_text': [['XY', 'Todo']], 'virt_text_win_col': 11, 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'hl_group': 'Comment', 'end_col': 14})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cul
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', 'cccccccccccccccccc', 'tab	here	x'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 2, {'virt_text': [['é', 'Comment'], ['x', 'Directory']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 4096})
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
call setline(1, ['cccccccccccccccccc', 'alpha beta gamma delta epsilon zeta eta theta', '  indented line'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 11, {'virt_text': [['XY', 4], ['é', 'Directory'], ['x']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 25, {'virt_text': [['日本', 'NonText'], ['·', 'NonText']], 'virt_text_pos': 'eol_right_align', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 4, {'virt_text': [['é', 'Search']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_mode': 'replace', 'hl_group': 'Directory', 'end_col': 15})
call nvim_buf_set_extmark(0, ns, 0, 18, {'virt_text': [['é'], ['a\tb', 'NonText'], ['·', 'Error']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'priority': 4096, 'hl_group': 'NonText', 'end_col': 18})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where())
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
call setline(1, ['alpha beta'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 7, {'virt_text': [['x'], ['ZZZZZZ']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 7, {'virt_text': [['→→'], ['XY']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace', 'virt_text_repeat_linebreak': v:true})
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['XY', 'Comment'], ['é']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace', 'virt_text_repeat_linebreak': v:true})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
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
call setline(1, ['cccccccccccccccccc', 'dddddddddddddddddddddddddddddddddddddddd', 'x', 'tab	here	x'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 1, {'virt_text': [['XY', ['Error', 'NonText']]], 'virt_text_pos': 'right_align', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'hl_group': 'Comment', 'end_col': 1})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_text': [['ZZZZZZ']], 'virt_text_win_col': 10, 'strict': v:false, 'hl_mode': 'replace', 'priority': 10})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_text': [['ZZZZZZ'], ['ZZZZZZ'], [' ', 'Search']], 'virt_text_win_col': 9, 'strict': v:false, 'hl_mode': 'replace', 'hl_group': 'Visual', 'end_col': 1})
call matchadd('Search', 'a')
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
call setline(1, ['aaaaaaaaaaaaaaaaaaaa', 'bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 15, {'virt_text': [['', 'Directory']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [['a\tb', ['Visual', 'Comment']], ['日本']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 9, {'virt_text': [['ZZZZZZ'], ['long text here', ['NonText', 'Todo']]], 'virt_text_pos': 'overlay', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 9)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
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
call setline(1, ['bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['日本']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [['→→', 'NonText'], ['·'], ['a\tb']], 'virt_text_win_col': 10, 'strict': v:false, 'hl_mode': 'replace', 'hl_group': 'Search', 'end_col': 9})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set cul
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented line', 'dddddddddddddddddddddddddddddddddddddddd', 'x'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [['ZZZZZZ', 'Visual'], [' ']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 15, {'virt_text': [['日本', 'Search']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['XY', 'Error'], ['ZZZZZZ', 'Directory']], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_group': 'Comment', 'end_col': 1})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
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
call setline(1, ['', 'aaaaaaaaaaaaaaaaaaaa', 'bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['XY']], 'virt_text_pos': 'right_align', 'strict': v:false})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'cccccccccccccccccc', 'x'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_text': [['ZZZZZZ', ['Comment', 'NonText']], ['é', ['Error', 'Directory']]], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine'})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where())
call cursor(1, 9)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text ünï with wide', 'cccccccccccccccccc'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 18, {'virt_text': [['·', ['NonText', 'Visual']], ['ZZZZZZ', ['Search', 'Todo']], ['long text here', ['Todo', 'Directory']]], 'virt_text_win_col': 3, 'strict': v:false, 'hl_mode': 'replace', 'virt_text_repeat_linebreak': v:true})
call nvim_buf_set_extmark(0, ns, 0, 18, {'virt_text': [['é', 'Visual']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'priority': 4096, 'hl_group': 'Directory', 'end_col': 23})
call nvim_buf_set_extmark(0, ns, 0, 22, {'virt_text': [['日本']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 29, {'virt_text': [['·', 'Visual'], ['é', 10], ['', 'NonText']], 'virt_text_pos': 'eol', 'strict': v:false})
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
call setline(1, ['日本語 text ünï with wide', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 18, {'virt_text': [['ZZZZZZ', 'Search'], ['ZZZZZZ', 'Comment']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 10, {'virt_text': [['日本', 'NonText']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 18, {'virt_text': [['XY', 4], ['ZZZZZZ', 'Comment'], ['long text here']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_group': 'NonText', 'end_col': 30})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(2, 9)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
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
call setline(1, ['cccccccccccccccccc', '  indented line', 'tab	here	x', 'bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_text': [['ZZZZZZ', 'NonText']], 'virt_text_pos': 'eol', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 9)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', 'dddddddddddddddddddddddddddddddddddddddd', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 19, {'virt_text': [['ZZZZZZ', 'Visual']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_group': 'NonText', 'end_col': 26})
call nvim_buf_set_extmark(0, ns, 0, 7, {'virt_text': [['→→', 'Visual'], ['·', ['NonText', 'Todo']], [' ', 7]], 'virt_text_win_col': 6, 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 1, 40, {'virt_text': [['abc', ['NonText', 'Todo']], ['·', 'Comment']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 4096, 'hl_group': 'Comment', 'end_col': 40})
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [[' ', 'Directory']], 'virt_text_pos': 'eol', 'strict': v:false})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented line'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 15, {'virt_text': [['é', 'Directory']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 0, 13, {'virt_text': [['é', 'Todo'], [' '], ['x', 'Visual']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_group': 'Visual', 'end_col': 13})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd', 'aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 7, {'virt_text': [['ZZZZZZ']], 'virt_text_pos': 'right_align', 'strict': v:false})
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
call setline(1, ['x'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['abc', 'NonText'], ['abc'], ['日本', 'Visual']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['XY', 'Directory']], 'virt_text_pos': 'overlay', 'strict': v:false, 'priority': 5000, 'hl_group': 'Comment', 'end_col': 1})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['日本', ['Search', 'Search']]], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_group': 'Directory', 'end_col': 0})
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
call cursor(1, 9)
call add(g:r, Where())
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
call setline(1, ['tab	here	x', 'bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 15, {'virt_text': [['→→', 'Visual'], ['', 'Visual']], 'virt_text_win_col': 9, 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'priority': 4096})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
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
call setline(1, ['alpha beta'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['abc'], ['·']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 10})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [['·']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'hl_group': 'Visual', 'end_col': 18})
call nvim_buf_set_extmark(0, ns, 0, 18, {'virt_text': [['日本', 'Directory'], ['日本', 'Directory'], ['long text here']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 4096})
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
call setline(1, ['', '  indented line'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 2, {'virt_text': [['ZZZZZZ'], ['ZZZZZZ'], ['→→', 'Directory']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 3, {'virt_text': [['', 'Todo'], [' ', ['Search', 'Todo']]], 'virt_text_win_col': 6, 'strict': v:false, 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 1, 1, {'virt_text': [['long text here', 'Visual'], ['→→', 2]], 'virt_text_pos': 'overlay', 'strict': v:false, 'priority': 4096})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where())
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd', 'alpha beta', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['日本']], 'virt_text_win_col': 15, 'strict': v:false, 'hl_mode': 'combine', 'priority': 10})
let g:r = []
normal! gg0
call cursor(3, 3)
call add(g:r, Where())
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
call setline(1, ['日本語 text ünï with wide', 'bbbbbbbbbbbbbbbbbbb', '  indented line', 'tab	here	x'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 8, {'virt_text': [['→→', ['NonText', 'Visual']]], 'virt_text_win_col': 2, 'strict': v:false, 'hl_mode': 'replace', 'priority': 4096})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where())
call cursor(3, 20)
call add(g:r, Where())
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
call setline(1, ['tab	here	x', '  indented line'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 10, {'virt_text': [['x', ['Comment', 'Error']]], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 0, 9, {'virt_text': [['XY', 'Search'], ['a\tb', 'Visual'], ['x', 'Visual']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_group': 'NonText', 'end_col': 10})
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['日本', ['Todo', 'Directory']], ['x', 'NonText'], ['long text here', ['Visual', 'Comment']]], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 4, {'virt_text': [['abc', 3], ['abc', ['Search', 'Error']], ['ZZZZZZ', 'Comment']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_mode': 'replace'})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where())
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
call setline(1, ['alpha beta'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['long text here', 'Error'], ['日本', 'Directory']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 8, {'virt_text': [['é', 'Directory']], 'virt_text_pos': 'eol', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'priority': 10})
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
call cursor(1, 9)
call add(g:r, Where())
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
call setline(1, ['日本語 text ünï with wide', 'cccccccccccccccccc', '', 'dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_text': [['XY', 'Search'], ['long text here', 'Visual']], 'virt_text_win_col': 18, 'strict': v:false, 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 0, 29, {'virt_text': [[' ', 'NonText']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace', 'virt_text_repeat_linebreak': v:true})
call nvim_buf_set_extmark(0, ns, 1, 16, {'virt_text': [[' ']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 4096, 'hl_group': 'Todo', 'end_col': 16})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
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
call setline(1, ['', 'dddddddddddddddddddddddddddddddddddddddd', 'aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['é', 'Search'], ['abc', 6]], 'virt_text_win_col': 5, 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['x', 'Visual'], ['é', 'NonText']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_mode': 'replace', 'hl_group': 'Search', 'end_col': 0})
call nvim_buf_set_extmark(0, ns, 1, 1, {'virt_text': [['abc', 'NonText'], ['x']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine', 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 2, 6, {'virt_text': [['·'], ['', 'Error']], 'virt_text_pos': 'eol', 'strict': v:false})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
call cursor(2, 3)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', 'aaaaaaaaaaaaaaaaaaaa', 'alpha beta', ''])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_text': [['abc', 'NonText']], 'virt_text_win_col': 20, 'strict': v:false, 'hl_mode': 'combine', 'virt_text_repeat_linebreak': v:true, 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['x', 'Directory'], ['ZZZZZZ', 'Directory']], 'virt_text_pos': 'eol_right_align', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [[' ', 'Directory'], ['·'], ['x', 'Error']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 13, {'virt_text': [[' ', 10], ['a\tb'], ['abc', 'Error']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_mode': 'combine', 'priority': 4096})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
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
call setline(1, ['x'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['→→', ['NonText', 'Todo']], ['abc', 'Error']], 'virt_text_win_col': 19, 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['ZZZZZZ', 'Error'], ['XY', 'Visual']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine', 'virt_text_repeat_linebreak': v:true})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aaaaaaaaaaaaaaaaaaaa'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [['·']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 15, {'virt_text': [['ZZZZZZ', 'Comment'], ['a\tb', ['Search', 'Error']]], 'virt_text_pos': 'eol', 'strict': v:false})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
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
call setline(1, ['alpha beta', '  indented line', 'aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 11, {'virt_text': [['XY', ['NonText', 'Todo']], ['abc'], ['XY', 0]], 'virt_text_pos': 'right_align', 'strict': v:false, 'priority': 10})
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented line', 'bbbbbbbbbbbbbbbbbbb', 'x', 'alpha beta'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 9, {'virt_text': [['XY', 'NonText']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_text': [[''], ['ZZZZZZ', 'Error']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 5000})
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
call cursor(3, 20)
call add(g:r, Where())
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd', 'alpha beta'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 4, {'virt_text': [['→→', 'Comment'], ['é', 'Todo'], [' ', 'Todo']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 5000})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where())
call cursor(2, 9)
call add(g:r, Where())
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
call setline(1, ['  indented line', 'alpha beta'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 10, {'virt_text': [['日本', 'Todo'], ['long text here', ['NonText', 'Directory']], ['abc']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_group': 'Directory', 'end_col': 14})
call nvim_buf_set_extmark(0, ns, 0, 9, {'virt_text': [['long text here', 'Directory'], [' ', 'Search'], ['long text here', 'Todo']], 'virt_text_win_col': 5, 'strict': v:false, 'virt_text_repeat_linebreak': v:true})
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd', 'tab	here	x'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 1, {'virt_text': [['a\tb', 6], ['é', 'Directory']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 15, {'virt_text': [['long text here']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 19, {'virt_text': [['x', 'Search'], ['abc']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_group': 'Error', 'end_col': 30})
call nvim_buf_set_extmark(0, ns, 0, 39, {'virt_text': [['·', ['Visual', 'Comment']]], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'hl_group': 'Directory', 'end_col': 39})
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aaaaaaaaaaaaaaaaaaaa', 'cccccccccccccccccc', 'bbbbbbbbbbbbbbbbbbb', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 2, {'virt_text': [[' ', 'Error']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 1, 3, {'virt_text': [['→→', ['Search', 'NonText']], ['→→', 'NonText'], ['é']], 'virt_text_pos': 'right_align', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 3, 10, {'virt_text': [[''], ['·'], ['abc', 'Comment']], 'virt_text_pos': 'right_align', 'strict': v:false})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
set nowrap
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', 'cccccccccccccccccc', 'bbbbbbbbbbbbbbbbbbb', '日本語 text ünï with wide'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 18, {'virt_text': [['ZZZZZZ', 'Directory']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace', 'virt_text_repeat_linebreak': v:true})
call nvim_buf_set_extmark(0, ns, 2, 18, {'virt_text': [['日本', 'Visual'], ['→→', ['Comment', 'NonText']], ['é', 'Todo']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_group': 'Directory', 'end_col': 18})
call nvim_buf_set_extmark(0, ns, 3, 3, {'virt_text': [['long text here', 'Directory'], ['', 'Todo']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['a\tb', 'Comment'], ['·', 'Comment']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'virt_text_repeat_linebreak': v:true})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set list
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', '', '  indented line'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['', 'Comment']], 'virt_text_pos': 'right_align', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 31, {'virt_text': [['日本', 7], ['', 'NonText'], ['日本', 'Error']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 4096, 'hl_group': 'Error', 'end_col': 45})
call nvim_buf_set_extmark(0, ns, 0, 26, {'virt_text': [['→→', 'Comment'], ['é'], ['', 'Comment']], 'virt_text_pos': 'eol', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(3, 9)
call add(g:r, Where())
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
call setline(1, ['日本語 text ünï with wide'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 21, {'virt_text': [[' ', 'Comment'], ['']], 'virt_text_win_col': 14, 'strict': v:false, 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['日本', 'Error'], ['ZZZZZZ', 'Todo']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 10, 'hl_group': 'NonText', 'end_col': 30})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where())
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
call setline(1, ['bbbbbbbbbbbbbbbbbbb', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 13, {'virt_text': [['·'], [' ']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_mode': 'combine', 'virt_text_repeat_linebreak': v:true})
call nvim_buf_set_extmark(0, ns, 1, 26, {'virt_text': [['long text here', 1], ['·', 'Comment']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 5000})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(2, 9)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cccccccccccccccccc', 'aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 11, {'virt_text': [['ZZZZZZ', 'Error'], ['日本']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 18, {'virt_text': [['x'], ['x', 4], ['']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'virt_text_repeat_linebreak': v:true})
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text ünï with wide', 'alpha beta', ''])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_text': [['long text here', 'Search'], ['ZZZZZZ', 'Search']], 'virt_text_pos': 'eol', 'strict': v:false, 'virt_text_repeat_linebreak': v:true})
call nvim_buf_set_extmark(0, ns, 0, 28, {'virt_text': [['·'], ['日本', 'Visual'], ['·']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [[' '], ['XY']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_group': 'Visual', 'end_col': 22})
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
call setline(1, ['bbbbbbbbbbbbbbbbbbb', 'alpha beta gamma delta epsilon zeta eta theta', '日本語 text ünï with wide', '  indented line'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [['ZZZZZZ']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 3, 5, {'virt_text': [['日本', 'Search'], ['→→', 'Error']], 'virt_text_pos': 'right_align', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 23, {'virt_text': [['', 'Directory'], ['XY']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 0, 9, {'virt_text': [['ZZZZZZ', ['Search', 'Search']], ['abc'], ['é', 'Visual']], 'virt_text_pos': 'eol', 'strict': v:false})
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [[' ', 'NonText'], ['long text here'], ['']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 0, 11, {'virt_text': [['ZZZZZZ', ['NonText', 'Directory']], ['日本', 'Comment']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['→→', 12], ['→→']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_mode': 'replace'})
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
call cursor(1, 9)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', '  indented line'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 25, {'virt_text': [['a\tb', 1]], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_mode': 'combine'})
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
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
call setline(1, ['alpha beta'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['·', 'Visual'], ['é'], ['a\tb', 3]], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 0, 9, {'virt_text': [['·'], ['日本']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_mode': 'combine', 'hl_group': 'Search', 'end_col': 10})
call nvim_buf_set_extmark(0, ns, 0, 7, {'virt_text': [[' ', 'NonText'], ['日本', 'Visual'], ['é', 'Directory']], 'virt_text_pos': 'right_align', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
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
call nvim_buf_set_extmark(0, ns, 1, 9, {'virt_text': [['日本'], ['→→']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['', 'Error'], ['·']], 'virt_text_pos': 'right_align', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['x', 'Todo']], 'virt_text_pos': 'eol', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where())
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
call setline(1, ['aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['', 5], ['·']], 'virt_text_pos': 'eol_right_align', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 17, {'virt_text': [[' ', ['Error', 'Todo']]], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'hl_group': 'Error', 'end_col': 17})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['XY', 'Search'], ['abc', 'Directory'], ['XY', ['Visual', 'Directory']]], 'virt_text_win_col': 16, 'strict': v:false, 'priority': 10})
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
call setline(1, ['', 'x', 'aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['abc', 'Search'], ['XY', 'Todo'], ['', 'Comment']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 2, 7, {'virt_text': [['XY', ['Visual', 'Directory']], ['x']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_repeat_linebreak': v:true})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
set list
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', 'alpha beta', 'x', '日本語 text ünï with wide'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 1, {'virt_text': [['abc', 'Visual']], 'virt_text_win_col': 16, 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [['', 'Directory'], ['é', 'NonText']], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 3, 14, {'virt_text': [['日本', 'Comment'], ['é'], [' ']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_mode': 'replace', 'priority': 4096})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbbbbbbbbbbbbbbbbbb', ''])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [[' '], ['·', 'Comment'], ['→→', 'Error']], 'virt_text_pos': 'right_align', 'strict': v:false, 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['é', 'Comment'], ['long text here', 'Directory']], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 9, {'virt_text': [['abc', ['Visual', 'Visual']], ['·'], ['a\tb']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_group': 'Visual', 'end_col': 14})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [[' '], ['', 'Comment'], ['x', 3]], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'priority': 4096})
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cccccccccccccccccc', 'x'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 11, {'virt_text': [['·', ['NonText', 'Directory']], ['XY', 'Comment'], ['a\tb', 'NonText']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace', 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 1, 1, {'virt_text': [['a\tb']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_group': 'Comment', 'end_col': 1})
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd', 'aaaaaaaaaaaaaaaaaaaa', ''])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 9, {'virt_text': [['long text here', 'Visual'], ['ZZZZZZ', 'Todo'], ['·']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_text': [['long text here', 'Directory'], ['abc', 'Todo']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 9, {'virt_text': [['', 'Directory'], ['日本', ['Todo', 'Directory']]], 'virt_text_pos': 'right_align', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [['é', 'Visual']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'priority': 5000})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set list
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented line', 'cccccccccccccccccc', 'bbbbbbbbbbbbbbbbbbb', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 38, {'virt_text': [['→→', 'Comment'], [''], [' ', 'Directory']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_group': 'Visual', 'end_col': 40})
call nvim_buf_set_extmark(0, ns, 1, 13, {'virt_text': [['ZZZZZZ', 'Comment'], ['a\tb'], ['ZZZZZZ']], 'virt_text_win_col': 0, 'strict': v:false, 'hl_group': 'Search', 'end_col': 14})
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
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
call setline(1, ['cccccccccccccccccc'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['XY', 'Visual'], ['x', 'Search']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [['x', 12], ['é', 'Error'], ['·', 9]], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_group': 'Todo', 'end_col': 17})
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [[' ', 'Error']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'priority': 10, 'hl_group': 'Comment', 'end_col': 10})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd', 'alpha beta'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 10, {'virt_text': [[''], ['·', ['Todo', 'Search']]], 'virt_text_win_col': 4, 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 7, {'virt_text': [['a\tb', ['Todo', 'Comment']], ['long text here']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_repeat_linebreak': v:true})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set cul
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', '', 'aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 22, {'virt_text': [['日本', ['Visual', 'Visual']], ['x', ['Visual', 'Search']], ['long text here', ['Error', 'Directory']]], 'virt_text_pos': 'eol', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'priority': 4096, 'hl_group': 'Directory', 'end_col': 43})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['日本'], ['ZZZZZZ', 'Todo'], ['x', ['Todo', 'NonText']]], 'virt_text_win_col': 14, 'strict': v:false, 'hl_mode': 'combine', 'hl_group': 'NonText', 'end_col': 0})
call nvim_buf_set_extmark(0, ns, 0, 27, {'virt_text': [['ZZZZZZ']], 'virt_text_pos': 'eol', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'hl_group': 'Comment', 'end_col': 31})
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
call setline(1, ['  indented line', '日本語 text ünï with wide', 'x'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['日本', ['Directory', 'Search']]], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_group': 'NonText', 'end_col': 5})
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
call cursor(2, 20)
call add(g:r, Where())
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd', 'cccccccccccccccccc'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 15, {'virt_text': [[' ', 'Comment'], [' ', 'Visual'], ['·', 'Search']], 'virt_text_pos': 'overlay', 'strict': v:false, 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 0, 40, {'virt_text': [['é'], ['é']], 'virt_text_win_col': 12, 'strict': v:false, 'hl_group': 'Visual', 'end_col': 40})
call nvim_buf_set_extmark(0, ns, 1, 6, {'virt_text': [['a\tb', 9]], 'virt_text_pos': 'eol_right_align', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 2, {'virt_text': [['x', 2], ['é']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_mode': 'replace', 'priority': 5000})
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'dddddddddddddddddddddddddddddddddddddddd'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 23, {'virt_text': [['XY', 'Error'], ['ZZZZZZ', 'Visual'], ['XY', 2]], 'virt_text_win_col': 16, 'strict': v:false, 'hl_mode': 'replace'})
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd', 'aaaaaaaaaaaaaaaaaaaa', '', 'alpha beta'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 9, {'virt_text': [['→→', 'Directory']], 'virt_text_win_col': 17, 'strict': v:false, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_text': [['日本', 'Todo'], ['long text here']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_group': 'NonText', 'end_col': 0})
call nvim_buf_set_extmark(0, ns, 1, 8, {'virt_text': [['a\tb', 'NonText']], 'virt_text_win_col': 1, 'strict': v:false, 'hl_group': 'Visual', 'end_col': 11})
call nvim_buf_set_extmark(0, ns, 0, 21, {'virt_text': [['→→', 'Visual'], [' '], ['é']], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_mode': 'combine'})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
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
call setline(1, ['alpha beta', 'dddddddddddddddddddddddddddddddddddddddd', 'cccccccccccccccccc'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 20, {'virt_text': [['·', 'Directory']], 'virt_text_pos': 'right_align', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where())
call cursor(3, 3)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set nowrap
set list
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbbbbbbbbbbbbbbbbbb', 'alpha beta', 'tab	here	x', '  indented line'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 14, {'virt_text': [[' ', 'NonText'], ['日本'], ['', 'Error']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine', 'priority': 10, 'hl_group': 'Directory', 'end_col': 17})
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
call setline(1, ['tab	here	x', 'alpha beta', 'dddddddddddddddddddddddddddddddddddddddd', 'aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 8, {'virt_text': [[''], ['·', 'Comment'], ['→→', ['Visual', 'Todo']]], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 2, 38, {'virt_text': [['日本', 'Error'], ['日本', 'Search']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [['é', 6], [' ', 'Error']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_group': 'Visual', 'end_col': 6})
call nvim_buf_set_extmark(0, ns, 3, 12, {'virt_text': [['long text here', 'Todo']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_group': 'Visual', 'end_col': 12})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where())
call cursor(4, 20)
call add(g:r, Where())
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
call setline(1, ['x', 'aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['ZZZZZZ'], ['x', 'Todo']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['日本', 'Search'], ['·', 'Directory'], ['ZZZZZZ', 'NonText']], 'virt_text_pos': 'right_align', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 1, 18, {'virt_text': [['a\tb', 'NonText']], 'virt_text_pos': 'eol', 'strict': v:false})
call matchadd('Search', 'a')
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 11, {'virt_text': [['é'], ['é', 'Todo']], 'virt_text_pos': 'right_align', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 5, {'virt_text': [['→→'], ['a\tb', 'Search'], ['→→']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 28, {'virt_text': [['XY'], ['x', 'Directory']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine', 'hl_group': 'Comment', 'end_col': 34})
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where())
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 11, {'virt_text': [['', ['Todo', 'Directory']], ['long text here', 'Directory'], ['XY', 'NonText']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 14, {'virt_text': [['日本', 'Visual']], 'virt_text_pos': 'eol_right_align', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where())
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
call setline(1, ['aaaaaaaaaaaaaaaaaaaa', 'x', 'alpha beta', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 13, {'virt_text': [['abc', 8], ['a\tb', 'Visual'], ['x', ['Error', 'Directory']]], 'virt_text_win_col': 8, 'strict': v:false, 'hl_mode': 'replace'})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['', 'Search'], ['ZZZZZZ', 'Search']], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_group': 'NonText', 'end_col': 0})
let g:r = []
normal! gg0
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
call setline(1, ['aaaaaaaaaaaaaaaaaaaa', 'tab	here	x', 'x', ''])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_text': [['a\tb', 4], ['a\tb', 'Visual']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 5000})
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', '', 'tab	here	x', 'bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 9, {'virt_text': [['→→'], ['a\tb', 'Search']], 'virt_text_pos': 'right_align', 'strict': v:false, 'priority': 4096, 'hl_group': 'Directory', 'end_col': 9})
call nvim_buf_set_extmark(0, ns, 3, 11, {'virt_text': [['abc', 'Search']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['a\tb', 'Visual'], ['x', 'Directory'], ['abc', ['Todo', 'Error']]], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_group': 'Todo', 'end_col': 0})
let g:r = []
normal! gg0
call cursor(4, 3)
call add(g:r, Where())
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', '  indented line'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 15, {'virt_text': [['é', 'Directory']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['abc', ['Search', 'Visual']], ['abc'], ['x']], 'virt_text_win_col': 0, 'strict': v:false, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 0, 34, {'virt_text': [['→→', 9], ['é'], ['ZZZZZZ', 'Error']], 'virt_text_pos': 'eol', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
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
call setline(1, ['日本語 text ünï with wide', 'cccccccccccccccccc', 'alpha beta', 'x'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 6, {'virt_text': [['', 7]], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_mode': 'combine', 'virt_text_repeat_linebreak': v:true, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 1, 3, {'virt_text': [['·', 'Directory'], ['abc'], ['x']], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_group': 'Search', 'end_col': 8})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cul
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'cccccccccccccccccc', 'dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 35, {'virt_text': [['long text here', 0]], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_group': 'Visual', 'end_col': 37})
call nvim_buf_set_extmark(0, ns, 2, 32, {'virt_text': [['→→', 'Visual'], ['a\tb', 'Search']], 'virt_text_win_col': 8, 'strict': v:false, 'hl_mode': 'combine', 'priority': 10, 'hl_group': 'NonText', 'end_col': 36})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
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
call setline(1, ['tab	here	x', 'aaaaaaaaaaaaaaaaaaaa', '日本語 text ünï with wide'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 10, {'virt_text': [['日本', 'Search'], ['XY', 'Todo']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine'})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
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
call setline(1, ['tab	here	x', 'alpha beta', '日本語 text ünï with wide', 'aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [['é', 'NonText'], ['·', 'Comment']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 2, 24, {'virt_text': [['']], 'virt_text_pos': 'right_align', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 6, {'virt_text': [['x']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_mode': 'combine'})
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
call setline(1, ['  indented line'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 9, {'virt_text': [['日本'], ['·', 'Visual'], ['ZZZZZZ', 7]], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'hl_group': 'Todo', 'end_col': 12})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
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
call setline(1, ['alpha beta', 'aaaaaaaaaaaaaaaaaaaa', '  indented line', 'bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['·']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 8, {'virt_text': [['·'], [' ', 'NonText'], ['long text here', 'Visual']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace', 'virt_text_repeat_linebreak': v:true})
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['é', ['Visual', 'Todo']]], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_group': 'Visual', 'end_col': 8})
call nvim_buf_set_extmark(0, ns, 1, 10, {'virt_text': [['a\tb', 'Visual'], ['日本', 'Error'], ['x']], 'virt_text_pos': 'eol', 'strict': v:false, 'virt_text_repeat_linebreak': v:true})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aaaaaaaaaaaaaaaaaaaa', 'dddddddddddddddddddddddddddddddddddddddd', 'alpha beta'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 16, {'virt_text': [['a\tb', ['Todo', 'NonText']], ['', 'Directory'], ['long text here']], 'virt_text_win_col': 16, 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 6, {'virt_text': [['→→'], ['→→', 'Error']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_mode': 'replace', 'priority': 4096, 'hl_group': 'Comment', 'end_col': 6})
call nvim_buf_set_extmark(0, ns, 0, 7, {'virt_text': [['日本']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_mode': 'combine', 'hl_group': 'NonText', 'end_col': 16})
call nvim_buf_set_extmark(0, ns, 1, 37, {'virt_text': [['long text here', 4], ['·', 'Todo']], 'virt_text_pos': 'right_align', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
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
call setline(1, ['aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [[''], ['日本', 'Search'], ['ZZZZZZ']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 0, 19, {'virt_text': [['ZZZZZZ'], ['x']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_mode': 'replace', 'hl_group': 'Todo', 'end_col': 20})
call nvim_buf_set_extmark(0, ns, 0, 17, {'virt_text': [['·'], ['long text here']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'priority': 10})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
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
call setline(1, ['', 'aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['·', 'Comment'], ['long text here', 'Comment']], 'virt_text_win_col': 12, 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 1, 8, {'virt_text': [['XY'], ['a\tb']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_group': 'Visual', 'end_col': 12})
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aaaaaaaaaaaaaaaaaaaa', 'tab	here	x'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 9, {'virt_text': [['日本', 'Comment'], ['日本', ['NonText', 'Visual']], ['→→', 'Search']], 'virt_text_pos': 'right_align', 'strict': v:false})
call matchadd('Search', 'a')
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
call setline(1, ['cccccccccccccccccc'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 18, {'virt_text': [['·', 'Error'], ['', ['Error', 'Error']], ['long text here']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine', 'priority': 5000, 'hl_group': 'Visual', 'end_col': 18})
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['·', 'Error'], ['long text here', 'NonText'], ['·', 'Error']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [[' ', 11], ['日本', ['NonText', 'Comment']]], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine', 'hl_group': 'Todo', 'end_col': 12})
call nvim_buf_set_extmark(0, ns, 0, 7, {'virt_text': [['é', 'Search']], 'virt_text_pos': 'overlay', 'strict': v:false, 'priority': 4096, 'hl_group': 'Comment', 'end_col': 8})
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'tab	here	x', '日本語 text ünï with wide'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 9, {'virt_text': [['a\tb'], [''], ['·']], 'virt_text_win_col': 12, 'strict': v:false})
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
call setline(1, ['cccccccccccccccccc', 'bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 6, {'virt_text': [['abc', ['Comment', 'Comment']], ['é', 'Comment'], ['·', 'Error']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_group': 'Comment', 'end_col': 19})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['日本']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['XY'], ['→→']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 9, {'virt_text': [['x', 'Todo']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 5000})
call matchadd('Search', 'a')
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
call setline(1, ['  indented line'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 10, {'virt_text': [['long text here', 'Error'], ['日本', 'Error']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 0, 13, {'virt_text': [['x', 'Comment']], 'virt_text_win_col': 7, 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
call cursor(1, 9)
call add(g:r, Where())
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
call setline(1, ['x', '  indented line', 'dddddddddddddddddddddddddddddddddddddddd', ''])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['·', 'Search'], ['XY', 'Visual'], ['abc', 'Todo']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace', 'virt_text_repeat_linebreak': v:true})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['XY', 'Error']], 'virt_text_pos': 'eol_right_align', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 20, {'virt_text': [['abc'], ['→→']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace'})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', '', 'alpha beta', '  indented line'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 7, {'virt_text': [['x', 'Comment']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_mode': 'combine', 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['·', 'Todo'], ['→→', ['Error', 'Comment']]], 'virt_text_win_col': 3, 'strict': v:false, 'hl_mode': 'replace', 'hl_group': 'Todo', 'end_col': 0})
let g:r = []
normal! gg0
call cursor(3, 3)
call add(g:r, Where())
call cursor(4, 9)
call add(g:r, Where())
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 43, {'virt_text': [[' ', 'Error'], ['日本', 'Visual']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 7, {'virt_text': [['XY', 'Comment'], ['ZZZZZZ', 6], ['日本', 'Todo']], 'virt_text_win_col': 21, 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 33, {'virt_text': [['', ['Error', 'NonText']], ['long text here']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_group': 'Todo', 'end_col': 40})
call nvim_buf_set_extmark(0, ns, 0, 15, {'virt_text': [['abc'], ['→→', 'Error'], ['long text here']], 'virt_text_pos': 'right_align', 'strict': v:false})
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'cccccccccccccccccc', 'alpha beta'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 4, {'virt_text': [['é', 'NonText'], ['·']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace'})
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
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
call setline(1, ['tab	here	x', 'bbbbbbbbbbbbbbbbbbb', 'x', '日本語 text ünï with wide'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 7, {'virt_text': [['ZZZZZZ', 'Todo']], 'virt_text_pos': 'eol', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(4, 20)
call add(g:r, Where())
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
call setline(1, ['alpha beta', 'bbbbbbbbbbbbbbbbbbb', '日本語 text ünï with wide', 'dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 36, {'virt_text': [['x', 'NonText'], ['long text here', 'NonText']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine', 'virt_text_repeat_linebreak': v:true, 'hl_group': 'Search', 'end_col': 40})
call nvim_buf_set_extmark(0, ns, 2, 14, {'virt_text': [['é', ['Directory', 'Visual']]], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine', 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 2, 3, {'virt_text': [['日本', ['Error', 'Todo']]], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'hl_group': 'Search', 'end_col': 22})
call nvim_buf_set_extmark(0, ns, 0, 9, {'virt_text': [['abc']], 'virt_text_pos': 'right_align', 'strict': v:false})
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd', 'tab	here	x', 'x', ''])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 1, {'virt_text': [['→→']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace', 'virt_text_repeat_linebreak': v:true})
call nvim_buf_set_extmark(0, ns, 2, 1, {'virt_text': [['日本'], ['→→']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 1, 5, {'virt_text': [['ZZZZZZ'], ['long text here']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['long text here']], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_group': 'Comment', 'end_col': 11})
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text ünï with wide', 'cccccccccccccccccc', 'alpha beta gamma delta epsilon zeta eta theta', 'bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 4, {'virt_text': [[''], ['long text here', ['Todo', 'NonText']], ['', 'NonText']], 'virt_text_win_col': 12, 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 3, 11, {'virt_text': [['abc', 'Visual'], ['long text here', ['Search', 'Error']]], 'virt_text_pos': 'eol', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where())
call cursor(4, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set cul
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'dddddddddddddddddddddddddddddddddddddddd', '  indented line'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 1, {'virt_text': [['ZZZZZZ', 2]], 'virt_text_win_col': 24, 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 16, {'virt_text': [['XY', ['Visual', 'Visual']]], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 38, {'virt_text': [['é', 'Comment'], ['a\tb'], ['→→']], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_mode': 'replace', 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 1, 1, {'virt_text': [['a\tb', 11]], 'virt_text_pos': 'eol', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'priority': 10, 'hl_group': 'Todo', 'end_col': 10})
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text ünï with wide'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 26, {'virt_text': [['XY', ['Search', 'Visual']], ['a\tb'], ['x', 1]], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_mode': 'replace', 'priority': 10})
call nvim_buf_set_extmark(0, ns, 0, 13, {'virt_text': [['a\tb', 'Search'], ['', 'Todo'], ['', ['NonText', 'Error']]], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 29, {'virt_text': [['ZZZZZZ', 'Comment'], ['é', ['Todo', 'Error']], ['x', 'Todo']], 'virt_text_pos': 'right_align', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 22, {'virt_text': [['é', 'Search']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 4096})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where())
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
call setline(1, ['x', 'aaaaaaaaaaaaaaaaaaaa', 'dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['XY', 'Directory']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 16, {'virt_text': [['ZZZZZZ'], ['é', 'Search']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_repeat_linebreak': v:true})
call nvim_buf_set_extmark(0, ns, 1, 14, {'virt_text': [['x'], ['a\tb', 'NonText']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine', 'priority': 10})
call nvim_buf_set_extmark(0, ns, 2, 25, {'virt_text': [['ZZZZZZ'], ['long text here', 'Visual'], ['·']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 10})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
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
call setline(1, ['bbbbbbbbbbbbbbbbbbb', '  indented line', 'cccccccccccccccccc', 'alpha beta'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['é'], ['XY']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 1, 6, {'virt_text': [['abc', 'Visual']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine', 'hl_group': 'NonText', 'end_col': 12})
call nvim_buf_set_extmark(0, ns, 2, 12, {'virt_text': [['→→', 'Directory'], ['日本']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_mode': 'replace', 'hl_group': 'Comment', 'end_col': 12})
call nvim_buf_set_extmark(0, ns, 2, 15, {'virt_text': [['x'], ['→→', ['Comment', 'Todo']]], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'virt_text_repeat_linebreak': v:true})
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
call setline(1, ['  indented line', 'dddddddddddddddddddddddddddddddddddddddd'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 19, {'virt_text': [['ZZZZZZ']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_repeat_linebreak': v:true})
call nvim_buf_set_extmark(0, ns, 1, 18, {'virt_text': [['abc', 'Todo'], ['', 'Visual'], ['日本', 10]], 'virt_text_win_col': 10, 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['long text here', 'Error'], ['XY', 5], ['abc']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace'})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where())
call cursor(1, 3)
call add(g:r, Where())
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
call setline(1, ['cccccccccccccccccc', '  indented line', ''])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 17, {'virt_text': [['']], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_mode': 'combine', 'hl_group': 'Todo', 'end_col': 17})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['abc', 'Todo'], ['ZZZZZZ', 'Todo']], 'virt_text_win_col': 25, 'strict': v:false, 'hl_mode': 'combine', 'priority': 4096})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where())
call cursor(3, 20)
call add(g:r, Where())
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
call setline(1, ['tab	here	x', 'dddddddddddddddddddddddddddddddddddddddd', 'alpha beta gamma delta epsilon zeta eta theta', '日本語 text ünï with wide'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 14, {'virt_text': [['日本']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['XY', 'Visual'], ['·', 'Directory']], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_group': 'Directory', 'end_col': 10})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['long text here', 0], ['日本']], 'virt_text_pos': 'eol', 'strict': v:false, 'virt_text_repeat_linebreak': v:true})
let g:r = []
normal! gg0
call cursor(3, 3)
call add(g:r, Where())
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
call setline(1, ['bbbbbbbbbbbbbbbbbbb', 'alpha beta', '', 'dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 8, {'virt_text': [['é', 'NonText'], ['XY', 'Directory']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 18, {'virt_text': [['abc', 'Error']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_group': 'Visual', 'end_col': 18})
call nvim_buf_set_extmark(0, ns, 1, 6, {'virt_text': [['', 'Search'], ['x', 'Directory']], 'virt_text_pos': 'eol', 'strict': v:false})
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
call setline(1, ['', 'cccccccccccccccccc'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 11, {'virt_text': [['→→'], ['·', 'Error']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 1, 8, {'virt_text': [['a\tb', 'Visual']], 'virt_text_pos': 'eol', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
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
call setline(1, ['x', '日本語 text ünï with wide', ''])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_text': [['a\tb'], ['x', ['Todo', 'Visual']], ['', 0]], 'virt_text_pos': 'overlay', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where())
call cursor(1, 9)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', 'alpha beta gamma delta epsilon zeta eta theta', '', 'tab	here	x'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_text': [['', 'Comment']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_text': [['x', 'Todo'], [' '], ['XY', ['Search', 'Visual']]], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_mode': 'combine'})
let g:r = []
normal! gg0
call cursor(3, 9)
call add(g:r, Where())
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 29, {'virt_text': [['abc']], 'virt_text_pos': 'right_align', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 0, 19, {'virt_text': [['→→', ['Todo', 'NonText']], ['ZZZZZZ', 'Directory']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 0, 11, {'virt_text': [['ZZZZZZ', 'Todo'], ['x', 'Error']], 'virt_text_win_col': 8, 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 42, {'virt_text': [['·', 'Todo'], ['·', 'Directory']], 'virt_text_pos': 'eol', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'priority': 10, 'hl_group': 'Error', 'end_col': 44})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where())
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
call setline(1, ['tab	here	x'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [['a\tb', 6], [' ', 'NonText'], ['a\tb', 'Comment']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'hl_group': 'Error', 'end_col': 6})
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['→→', 'Visual'], ['é']], 'virt_text_pos': 'eol', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'hl_group': 'Error', 'end_col': 7})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['·'], ['·', 'Directory'], ['é', 'Comment']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 4096})
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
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
call setline(1, ['  indented line'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['XY', 'Directory']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_group': 'Error', 'end_col': 8})
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['→→', 'Error'], ['x', 'Visual'], ['long text here', 'Comment']], 'virt_text_pos': 'overlay', 'strict': v:false, 'priority': 4096, 'hl_group': 'Visual', 'end_col': 15})
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['é', ['Error', 'NonText']]], 'virt_text_win_col': 9, 'strict': v:false, 'hl_group': 'Visual', 'end_col': 2})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where())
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 29, {'virt_text': [['→→'], ['é']], 'virt_text_pos': 'right_align', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'hl_group': 'Visual', 'end_col': 42})
call nvim_buf_set_extmark(0, ns, 0, 31, {'virt_text': [['日本', 'Search']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine', 'virt_text_repeat_linebreak': v:true, 'hl_group': 'Comment', 'end_col': 32})
call nvim_buf_set_extmark(0, ns, 0, 7, {'virt_text': [['é']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace', 'virt_text_repeat_linebreak': v:true})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 9)
call add(g:r, Where())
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
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [['→→', 10], [' ', 'Visual'], [' ', 'Directory']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace', 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['é', 'NonText'], ['ZZZZZZ', 'NonText']], 'virt_text_pos': 'eol_right_align', 'strict': v:false})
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'aaaaaaaaaaaaaaaaaaaa', '  indented line', '日本語 text ünï with wide'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 10, {'virt_text': [['é', 2], ['ZZZZZZ', 'Todo'], ['long text here', 'Comment']], 'virt_text_win_col': 11, 'strict': v:false})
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
call setline(1, ['tab	here	x'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 7, {'virt_text': [['→→', 'NonText'], ['a\tb', 'Directory'], ['ZZZZZZ']], 'virt_text_win_col': 8, 'strict': v:false, 'priority': 10, 'hl_group': 'Error', 'end_col': 7})
call nvim_buf_set_extmark(0, ns, 0, 9, {'virt_text': [['x', 'Error'], ['x', ['Todo', 'NonText']]], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 10})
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
call setline(1, ['', 'aaaaaaaaaaaaaaaaaaaa', 'bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 1, {'virt_text': [['', ['Error', 'NonText']]], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 4096, 'hl_group': 'Comment', 'end_col': 12})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_text': [['XY', 'Comment'], ['ZZZZZZ']], 'virt_text_win_col': 24, 'strict': v:false, 'hl_group': 'Search', 'end_col': 4})
call nvim_buf_set_extmark(0, ns, 2, 17, {'virt_text': [['a\tb', ['Comment', 'Directory']], ['', 'Search'], ['XY', ['Visual', 'NonText']]], 'virt_text_pos': 'eol', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'priority': 4096})
let g:r = []
normal! gg0
call cursor(3, 3)
call add(g:r, Where())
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'dddddddddddddddddddddddddddddddddddddddd'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 24, {'virt_text': [['x']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 1, 36, {'virt_text': [['ZZZZZZ', 'Search']], 'virt_text_pos': 'eol', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'hl_group': 'NonText', 'end_col': 38})
call nvim_buf_set_extmark(0, ns, 1, 19, {'virt_text': [[' '], ['']], 'virt_text_pos': 'eol', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set list
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['é', 5]], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 10, 'hl_group': 'Directory', 'end_col': 0})
call nvim_buf_set_extmark(0, ns, 0, 7, {'virt_text': [[' ', 'NonText'], ['x', 'NonText'], ['·', 'Todo']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['x'], ['abc', 12], ['日本', 1]], 'virt_text_pos': 'right_align', 'strict': v:false, 'priority': 4096, 'hl_group': 'Comment', 'end_col': 0})
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where())
call cursor(2, 3)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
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
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 8, {'virt_text': [['ZZZZZZ', 'Directory'], ['ZZZZZZ'], ['x']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_group': 'Directory', 'end_col': 8})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented line', 'alpha beta gamma delta epsilon zeta eta theta', '', 'cccccccccccccccccc'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_text': [['→→', 'Directory'], ['→→', 'Search'], ['']], 'virt_text_win_col': 17, 'strict': v:false, 'hl_mode': 'replace', 'hl_group': 'Error', 'end_col': 0})
call nvim_buf_set_extmark(0, ns, 0, 10, {'virt_text': [['long text here']], 'virt_text_win_col': 21, 'strict': v:false, 'priority': 5000})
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
call setline(1, ['aaaaaaaaaaaaaaaaaaaa', 'dddddddddddddddddddddddddddddddddddddddd', 'x', '  indented line'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 6, {'virt_text': [['·', 'Comment'], ['XY'], ['日本', 'Search']], 'virt_text_pos': 'eol', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'hl_group': 'Todo', 'end_col': 31})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_text': [['→→', 'Directory']], 'virt_text_pos': 'eol', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'hl_group': 'NonText', 'end_col': 0})
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where())
call cursor(2, 3)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', 'x', 'bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['日本'], ['a\tb', 1], ['']], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 1, 1, {'virt_text': [['a\tb', 'Directory'], [' ', 'NonText']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 1, {'virt_text': [['x', 'Todo'], ['ZZZZZZ', 'Todo']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_group': 'Comment', 'end_col': 1})
call nvim_buf_set_extmark(0, ns, 2, 1, {'virt_text': [['→→'], ['é', 'Error']], 'virt_text_win_col': 3, 'strict': v:false, 'priority': 5000})
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbbbbbbbbbbbbbbbbbb', '', '  indented line', 'aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['ZZZZZZ', 'Error'], ['·', 'NonText']], 'virt_text_pos': 'eol', 'strict': v:false})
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 37, {'virt_text': [['a\tb', 'Visual']], 'virt_text_pos': 'right_align', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 13, {'virt_text': [['日本']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['日本', ['Comment', 'Error']]], 'virt_text_pos': 'eol', 'strict': v:false, 'virt_text_repeat_linebreak': v:true})
call nvim_buf_set_extmark(0, ns, 0, 39, {'virt_text': [[' '], ['日本', 'Todo'], [' ', 'Todo']], 'virt_text_pos': 'eol', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
set bri
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented line', 'bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 19, {'virt_text': [['XY', 'Directory'], ['x', 'Error']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace', 'priority': 4096, 'hl_group': 'Search', 'end_col': 19})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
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
call setline(1, ['cccccccccccccccccc'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 7, {'virt_text': [['XY']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_mode': 'combine', 'priority': 10})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aaaaaaaaaaaaaaaaaaaa'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 15, {'virt_text': [['long text here'], [' ', 'Comment'], ['', 'Error']], 'virt_text_win_col': 8, 'strict': v:false, 'virt_text_repeat_linebreak': v:true})
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['é', ['Todo', 'Todo']], [' ', 'Search'], ['', 'Comment']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['→→', 5]], 'virt_text_win_col': 19, 'strict': v:false, 'hl_mode': 'combine', 'hl_group': 'Todo', 'end_col': 5})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['abc', 'Error'], ['abc', 'Todo'], ['·', 'Visual']], 'virt_text_pos': 'eol_right_align', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['ZZZZZZ'], ['abc', 'Visual'], ['x', 'Comment']], 'virt_text_pos': 'eol_right_align', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['→→', 'Todo'], ['é', 'Todo']], 'virt_text_win_col': 8, 'strict': v:false, 'hl_mode': 'replace', 'priority': 4096})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where())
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'bbbbbbbbbbbbbbbbbbb', 'alpha beta', ''])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 29, {'virt_text': [['a\tb', 'NonText'], ['long text here', 'Error'], ['ZZZZZZ']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_group': 'Comment', 'end_col': 30})
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where())
call cursor(1, 9)
call add(g:r, Where())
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
call setline(1, ['  indented line', '日本語 text ünï with wide', 'alpha beta', 'cccccccccccccccccc'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 10, {'virt_text': [['日本']], 'virt_text_pos': 'overlay', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_text': [[' ', 'Comment'], ['ZZZZZZ', ['NonText', 'Search']], [' ', 'Todo']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace', 'virt_text_repeat_linebreak': v:true, 'hl_group': 'Directory', 'end_col': 5})
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where())
call cursor(4, 20)
call add(g:r, Where())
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
call setline(1, ['alpha beta', '日本語 text ünï with wide', 'cccccccccccccccccc', 'aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 15, {'virt_text': [['a\tb'], ['long text here', 11], ['·', 'Visual']], 'virt_text_pos': 'right_align', 'strict': v:false, 'priority': 4096, 'hl_group': 'Todo', 'end_col': 17})
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['日本', ['Todo', 'Todo']], ['ZZZZZZ']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_mode': 'replace', 'priority': 10, 'hl_group': 'NonText', 'end_col': 3})
call nvim_buf_set_extmark(0, ns, 3, 7, {'virt_text': [[' '], ['long text here', 'NonText'], ['é', 'Error']], 'virt_text_pos': 'right_align', 'strict': v:false, 'virt_text_repeat_linebreak': v:true})
call nvim_buf_set_extmark(0, ns, 2, 2, {'virt_text': [['long text here', 'Error'], ['·', 'Error']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 10, 'hl_group': 'Visual', 'end_col': 13})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(4, 3)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set list
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbbbbbbbbbbbbbbbbbb', 'aaaaaaaaaaaaaaaaaaaa', 'tab	here	x'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 7, {'virt_text': [['é', 'Comment'], ['日本', 7]], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_mode': 'combine', 'virt_text_repeat_linebreak': v:true, 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 0, 16, {'virt_text': [['', 3], ['x'], ['x']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace', 'priority': 5000})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text ünï with wide', '  indented line', ''])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 20, {'virt_text': [['XY', 'Todo'], ['→→', 7]], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_mode': 'combine', 'virt_text_repeat_linebreak': v:true, 'hl_group': 'Todo', 'end_col': 25})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_text': [['a\tb', 'Comment']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace', 'hl_group': 'Directory', 'end_col': 0})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set list
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text ünï with wide', 'x', 'bbbbbbbbbbbbbbbbbbb', 'cccccccccccccccccc'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 21, {'virt_text': [['long text here', 'NonText'], ['→→', ['NonText', 'Visual']], ['']], 'virt_text_pos': 'eol', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(3, 9)
call add(g:r, Where())
call cursor(2, 9)
call add(g:r, Where())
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
call setline(1, ['', 'aaaaaaaaaaaaaaaaaaaa', 'tab	here	x'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 8, {'virt_text': [[''], ['XY', 'Error']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 10, {'virt_text': [['a\tb', 'Comment'], [' ', 'Todo']], 'virt_text_win_col': 8, 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 15, {'virt_text': [['', 'Todo'], [' ', 'Todo'], ['·', 'Todo']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine'})
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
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
call setline(1, ['  indented line'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['a\tb', 'Directory'], ['→→', 'Visual'], ['x', 'Visual']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine', 'hl_group': 'Error', 'end_col': 11})
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['x', 3]], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 10, {'virt_text': [['·', 'Visual'], ['日本', 'Error']], 'virt_text_pos': 'overlay', 'strict': v:false})
let g:r = []
normal! gg0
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
call setline(1, ['aaaaaaaaaaaaaaaaaaaa', 'bbbbbbbbbbbbbbbbbbb', 'x', 'alpha beta'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_text': [['ZZZZZZ', 5]], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_mode': 'combine', 'hl_group': 'Visual', 'end_col': 4})
call nvim_buf_set_extmark(0, ns, 3, 6, {'virt_text': [['·']], 'virt_text_win_col': 0, 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 16, {'virt_text': [[' ', 'Comment']], 'virt_text_win_col': 4, 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 3, 10, {'virt_text': [['abc', 'Todo'], ['', 'Visual'], ['ZZZZZZ', 'Comment']], 'virt_text_pos': 'eol', 'strict': v:false})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(3, 9)
call add(g:r, Where())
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
call setline(1, ['  indented line'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [[' ', 'Search'], ['XY'], ['ZZZZZZ']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 10, 'hl_group': 'NonText', 'end_col': 11})
call nvim_buf_set_extmark(0, ns, 0, 7, {'virt_text': [['XY', 'NonText'], ['abc', 'Error']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [['ZZZZZZ'], ['ZZZZZZ', 9]], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace', 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [['é', 12], ['', 'Search'], ['long text here', 'Visual']], 'virt_text_pos': 'eol', 'strict': v:false})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
set list
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', 'tab	here	x', '日本語 text ünï with wide'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 8, {'virt_text': [['é', 'Error'], ['·', 'NonText']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 9, {'virt_text': [['→→', ['NonText', 'Error']], ['XY', 'Error']], 'virt_text_win_col': 22, 'strict': v:false, 'priority': 10})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where())
call cursor(2, 9)
call add(g:r, Where())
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['·']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine'})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where())
call cursor(1, 3)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbbbbbbbbbbbbbbbbbb', 'dddddddddddddddddddddddddddddddddddddddd', 'tab	here	x', '日本語 text ünï with wide'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 4, {'virt_text': [['→→', 'Search'], [' ', 'Error']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 16, {'virt_text': [['abc', 'Visual'], ['long text here']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 4096, 'hl_group': 'Error', 'end_col': 18})
call nvim_buf_set_extmark(0, ns, 2, 6, {'virt_text': [['ZZZZZZ', 'NonText'], ['·'], ['abc']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_mode': 'replace'})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aaaaaaaaaaaaaaaaaaaa', 'x', '', '日本語 text ünï with wide'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['a\tb', 'Directory']], 'virt_text_pos': 'eol', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'priority': 5000, 'hl_group': 'Todo', 'end_col': 0})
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
call setline(1, ['alpha beta', '  indented line'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 5, {'virt_text': [['abc', 'Directory']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [['→→', 'Error']], 'virt_text_win_col': 15, 'strict': v:false, 'hl_mode': 'replace', 'virt_text_repeat_linebreak': v:true, 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 1, 8, {'virt_text': [['long text here']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_repeat_linebreak': v:true})
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['日本']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 10, 'hl_group': 'Visual', 'end_col': 10})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cccccccccccccccccc'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 7, {'virt_text': [['x', 'NonText']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_group': 'Error', 'end_col': 8})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
set bri
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'cccccccccccccccccc', '  indented line'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 15, {'virt_text': [['x'], ['日本', 'Todo'], ['a\tb', 'Comment']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 3, {'virt_text': [['·', 'NonText'], ['x', 'Todo'], ['long text here', 1]], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_group': 'Todo', 'end_col': 11})
call nvim_buf_set_extmark(0, ns, 1, 2, {'virt_text': [['·', 0], ['a\tb', 'Directory']], 'virt_text_pos': 'right_align', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 14, {'virt_text': [['XY', 'Comment'], ['XY', 'Search']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_mode': 'combine', 'virt_text_repeat_linebreak': v:true, 'priority': 5000})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbbbbbbbbbbbbbbbbbb', '日本語 text ünï with wide'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [['·', 'Visual']], 'virt_text_pos': 'overlay', 'strict': v:false, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [[' '], [' ', 'Error']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace', 'virt_text_repeat_linebreak': v:true, 'hl_group': 'NonText', 'end_col': 17})
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
call cursor(2, 3)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cul
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cccccccccccccccccc', '  indented line'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['日本', 'Search']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 0, 11, {'virt_text': [['→→']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 1, 13, {'virt_text': [['·'], [' '], ['x', 'Visual']], 'virt_text_pos': 'eol', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', 'cccccccccccccccccc', '', 'x'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['', 'Todo']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace', 'hl_group': 'Comment', 'end_col': 15})
call nvim_buf_set_extmark(0, ns, 3, 1, {'virt_text': [['a\tb', 'Error']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_group': 'Visual', 'end_col': 1})
let g:r = []
normal! gg0
call cursor(4, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented line', 'alpha beta gamma delta epsilon zeta eta theta', 'cccccccccccccccccc', 'alpha beta'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['ZZZZZZ', 'Directory'], [' ', 'Comment'], ['a\tb', 'Visual']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_text': [['·', 6]], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 2, 1, {'virt_text': [['é', 'Comment'], ['→→'], ['XY', 'Directory']], 'virt_text_pos': 'right_align', 'strict': v:false, 'virt_text_repeat_linebreak': v:true})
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
call setline(1, ['  indented line', 'cccccccccccccccccc', '', 'x'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 1, {'virt_text': [['日本']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['a\tb', 1], [' ', 'Comment']], 'virt_text_pos': 'eol', 'strict': v:false, 'virt_text_repeat_linebreak': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_text': [['日本', ['Comment', 'Directory']], ['x', ['NonText', 'Directory']], ['é']], 'virt_text_win_col': 9, 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_text': [['ZZZZZZ', ['Comment', 'NonText']], ['long text here', 'Directory']], 'virt_text_pos': 'eol', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'priority': 10})
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(3, 9)
call add(g:r, Where())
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
call setline(1, ['cccccccccccccccccc', 'alpha beta gamma delta epsilon zeta eta theta', ''])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [['é', 'Todo'], ['ZZZZZZ'], ['a\tb', 'Search']], 'virt_text_pos': 'eol', 'strict': v:false})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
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
call setline(1, ['', 'aaaaaaaaaaaaaaaaaaaa', 'cccccccccccccccccc', 'bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['日本', 'Comment']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'priority': 4096})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set nowrap
set bri
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd', 'bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['x'], ['→→', 'NonText']], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_mode': 'combine', 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 1, 3, {'virt_text': [['·', 12]], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 2, {'virt_text': [[' '], ['a\tb', 'Directory']], 'virt_text_pos': 'overlay', 'strict': v:false, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 1, 8, {'virt_text': [['long text here', 'Visual']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'priority': 5000})
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(1, 3)
call add(g:r, Where())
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
call setline(1, ['alpha beta'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['→→', 'Comment']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'priority': 4096})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['·', ['Error', 'Todo']]], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace', 'priority': 10})
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [[' '], ['x', ['Comment', 'Error']], ['→→', ['Comment', 'NonText']]], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 10, {'virt_text': [['é'], [' ', 'Error'], ['a\tb', 'Todo']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_group': 'NonText', 'end_col': 10})
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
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
call setline(1, ['', 'x'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['ZZZZZZ', 'Directory'], ['é', 'Directory'], ['x', 'Visual']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_group': 'Todo', 'end_col': 0})
call nvim_buf_set_extmark(0, ns, 1, 1, {'virt_text': [['日本', 'NonText'], [''], ['日本', 'Directory']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['long text here', 'Comment']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_mode': 'combine', 'virt_text_repeat_linebreak': v:true})
call matchadd('Search', 'a')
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
call setline(1, ['', 'alpha beta gamma delta epsilon zeta eta theta'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['é', 'Todo']], 'virt_text_pos': 'eol', 'strict': v:false})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where())
call cursor(2, 9)
call add(g:r, Where())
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
call setline(1, ['bbbbbbbbbbbbbbbbbbb', 'alpha beta', 'tab	here	x', 'cccccccccccccccccc'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 9, {'virt_text': [['→→'], ['→→', 4]], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_group': 'Todo', 'end_col': 10})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_text': [['long text here', 'Error'], [' ']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_mode': 'combine', 'virt_text_repeat_linebreak': v:true})
call nvim_buf_set_extmark(0, ns, 2, 1, {'virt_text': [['ZZZZZZ', 0]], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'priority': 10})
let g:r = []
normal! gg0
call cursor(3, 20)
call add(g:r, Where())
call cursor(2, 3)
call add(g:r, Where())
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
call setline(1, ['日本語 text ünï with wide', '  indented line', 'bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 6, {'virt_text': [['日本']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['→→']], 'virt_text_pos': 'right_align', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(3, 20)
call add(g:r, Where())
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
call setline(1, ['aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 16, {'virt_text': [['XY'], ['long text here', 'NonText']], 'virt_text_win_col': 24, 'strict': v:false, 'hl_mode': 'combine'})
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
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
call setline(1, ['aaaaaaaaaaaaaaaaaaaa', 'x', 'dddddddddddddddddddddddddddddddddddddddd'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 37, {'virt_text': [['x'], ['a\tb', 'Visual'], ['x', 'Todo']], 'virt_text_win_col': 8, 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['x'], ['·']], 'virt_text_pos': 'eol_right_align', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(3, 9)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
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
call setline(1, ['cccccccccccccccccc', 'tab	here	x', 'alpha beta gamma delta epsilon zeta eta theta', 'dddddddddddddddddddddddddddddddddddddddd'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 2, {'virt_text': [['→→', 'Directory'], ['→→'], ['XY']], 'virt_text_pos': 'overlay', 'strict': v:false})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(4, 3)
call add(g:r, Where())
call cursor(4, 3)
call add(g:r, Where())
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
call setline(1, ['', 'tab	here	x'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 2, {'virt_text': [['ZZZZZZ', 'Error']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_mode': 'combine'})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aaaaaaaaaaaaaaaaaaaa', 'bbbbbbbbbbbbbbbbbbb', 'alpha beta gamma delta epsilon zeta eta theta', 'tab	here	x'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['é', 'NonText'], [''], ['·', ['NonText', 'Todo']]], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_mode': 'replace'})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where())
call cursor(2, 20)
call add(g:r, Where())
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
call setline(1, ['', 'alpha beta', 'cccccccccccccccccc'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 8, {'virt_text': [['long text here', 'Todo'], ['x', ['Error', 'NonText']], ['long text here', 'Visual']], 'virt_text_pos': 'right_align', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['日本', 11], ['XY', ['Directory', 'Error']]], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_mode': 'combine'})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', 'dddddddddddddddddddddddddddddddddddddddd', ''])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [['→→', 10], ['·']], 'virt_text_pos': 'eol', 'strict': v:false, 'virt_text_repeat_linebreak': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_text': [['', 'Error'], ['x', ['Search', 'NonText']]], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_group': 'Search', 'end_col': 0})
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
call cursor(2, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 19, {'virt_text': [['ZZZZZZ', 'Todo'], ['→→', 5], ['long text here', 'Visual']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [['·', ['Visual', 'Visual']]], 'virt_text_pos': 'eol', 'strict': v:false, 'virt_text_repeat_linebreak': v:true})
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [['XY', 4], ['XY', 'Error'], ['long text here']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 0, 18, {'virt_text': [['ZZZZZZ']], 'virt_text_pos': 'eol_right_align', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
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
call setline(1, ['', 'x'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['→→', 'Error'], ['XY']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['XY', 'NonText'], ['é', 'Directory']], 'virt_text_win_col': 7, 'strict': v:false, 'hl_group': 'Visual', 'end_col': 0})
call nvim_buf_set_extmark(0, ns, 1, 1, {'virt_text': [['·', 'Comment'], ['日本']], 'virt_text_win_col': 19, 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['', 'Error'], ['abc'], ['abc']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine', 'priority': 5000})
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd', '', 'tab	here	x'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['日本'], ['é', 'Directory'], ['x', 1]], 'virt_text_pos': 'right_align', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['·', 'Todo'], ['XY'], ['é', 'Error']], 'virt_text_pos': 'right_align', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 2, 5, {'virt_text': [['', 'Directory']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_group': 'Visual', 'end_col': 9})
call matchadd('Search', 'a')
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
call setline(1, ['bbbbbbbbbbbbbbbbbbb', '  indented line', 'dddddddddddddddddddddddddddddddddddddddd'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 7, {'virt_text': [['日本', 12]], 'virt_text_pos': 'right_align', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 13, {'virt_text': [['ZZZZZZ', 4]], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 1, 4, {'virt_text': [['XY', 'Visual'], ['·', 'Error']], 'virt_text_pos': 'eol_right_align', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 6, {'virt_text': [[' '], ['x', ['Directory', 'Directory']], ['é']], 'virt_text_win_col': 23, 'strict': v:false, 'hl_mode': 'combine'})
call matchadd('Search', 'a')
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
call setline(1, ['x', '', 'bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['·']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['→→'], ['ZZZZZZ', 'NonText']], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_group': 'NonText', 'end_col': 0})
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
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
call setline(1, ['  indented line', 'alpha beta', 'alpha beta gamma delta epsilon zeta eta theta'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['XY'], [' ', ['NonText', 'Error']]], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine', 'hl_group': 'Error', 'end_col': 5})
call nvim_buf_set_extmark(0, ns, 1, 3, {'virt_text': [[''], ['abc']], 'virt_text_win_col': 8, 'strict': v:false, 'hl_mode': 'replace', 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 1, 10, {'virt_text': [['x'], [''], ['日本']], 'virt_text_pos': 'eol', 'strict': v:false, 'virt_text_repeat_linebreak': v:true})
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [['XY', ['Visual', 'Todo']], ['é', 'Error'], [' ']], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_mode': 'combine', 'priority': 5000, 'hl_group': 'NonText', 'end_col': 12})
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where())
call cursor(3, 3)
call add(g:r, Where())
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
call setline(1, ['alpha beta', 'dddddddddddddddddddddddddddddddddddddddd', 'cccccccccccccccccc'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 7, {'virt_text': [['x', 'NonText'], ['→→', 'Visual'], ['', 'Directory']], 'virt_text_win_col': 24, 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [[''], ['日本']], 'virt_text_win_col': 25, 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 1, 27, {'virt_text': [['a\tb', 'Directory'], ['', 'Comment'], ['→→', 'Search']], 'virt_text_pos': 'overlay', 'strict': v:false, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 2, 11, {'virt_text': [['abc'], ['→→'], ['', 12]], 'virt_text_pos': 'right_align', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(3, 3)
call add(g:r, Where())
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
call setline(1, ['x'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['→→']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['XY'], ['日本', 'Directory']], 'virt_text_pos': 'eol', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where())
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
call setline(1, ['aaaaaaaaaaaaaaaaaaaa', 'alpha beta gamma delta epsilon zeta eta theta', '', 'dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_text': [['日本']], 'virt_text_win_col': 25, 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 12, {'virt_text': [['abc'], ['abc']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'priority': 10, 'hl_group': 'Comment', 'end_col': 13})
let g:r = []
normal! gg0
call cursor(4, 9)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented line', 'bbbbbbbbbbbbbbbbbbb', 'aaaaaaaaaaaaaaaaaaaa', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 6, {'virt_text': [['日本', 'Search']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 1, 3, {'virt_text': [['→→', 'Search']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_group': 'Comment', 'end_col': 3})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(3, 3)
call add(g:r, Where())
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
call setline(1, ['', 'x'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['long text here'], ['→→', 7]], 'virt_text_pos': 'eol', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['long text here', 'NonText'], ['é'], ['→→', ['Visual', 'NonText']]], 'virt_text_win_col': 10, 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['ZZZZZZ'], ['abc', 'NonText'], ['→→', ['Error', 'Directory']]], 'virt_text_win_col': 25, 'strict': v:false, 'hl_mode': 'combine', 'virt_text_repeat_linebreak': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['→→', 'Search']], 'virt_text_pos': 'eol', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(2, 9)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'tab	here	x', 'cccccccccccccccccc'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 10, {'virt_text': [['x', 'Search'], ['XY', 'Todo'], ['abc', 4]], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_group': 'Error', 'end_col': 10})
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd', 'bbbbbbbbbbbbbbbbbbb', '', 'alpha beta'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 29, {'virt_text': [['日本', 'Visual'], ['abc', ['NonText', 'Todo']]], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 5000})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cul
set bri
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented line', 'bbbbbbbbbbbbbbbbbbb', '', 'aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_text': [['日本'], ['ZZZZZZ', ['Todo', 'NonText']], ['', 'Todo']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace', 'virt_text_repeat_linebreak': v:true, 'hl_group': 'Directory', 'end_col': 0})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_text': [['ZZZZZZ', 'Error'], ['', 'Todo']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_text': [['·'], ['·', 'Comment']], 'virt_text_pos': 'eol', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set nowrap
set list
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'tab	here	x', ''])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['·'], ['XY', ['Error', 'Comment']], ['a\tb']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_mode': 'combine', 'virt_text_repeat_linebreak': v:true})
call nvim_buf_set_extmark(0, ns, 0, 9, {'virt_text': [['abc']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_mode': 'combine', 'virt_text_repeat_linebreak': v:true})
call nvim_buf_set_extmark(0, ns, 1, 8, {'virt_text': [['', 3], ['é', 'Comment']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 8, {'virt_text': [['x', 'Todo'], [' '], ['é']], 'virt_text_win_col': 10, 'strict': v:false, 'hl_mode': 'combine', 'priority': 5000})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [[' ', 12]], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace'})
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
call setline(1, ['cccccccccccccccccc'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 18, {'virt_text': [['', 'Error']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 14, {'virt_text': [['é', 'Error']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_mode': 'combine', 'hl_group': 'NonText', 'end_col': 14})
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [['x', 'Todo'], ['XY']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 14, {'virt_text': [['é', 'Todo']], 'virt_text_pos': 'right_align', 'strict': v:false, 'priority': 10})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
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
call setline(1, ['bbbbbbbbbbbbbbbbbbb', 'aaaaaaaaaaaaaaaaaaaa', 'dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 20, {'virt_text': [['a\tb', 'Search'], ['·', 'Comment'], ['long text here']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 10, {'virt_text': [['é']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 10, {'virt_text': [['日本']], 'virt_text_win_col': 5, 'strict': v:false, 'priority': 10})
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(3, 9)
call add(g:r, Where())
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
call setline(1, ['日本語 text ünï with wide', 'alpha beta'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 10, {'virt_text': [['long text here'], [' ', 'Error']], 'virt_text_pos': 'eol_right_align', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 20, {'virt_text': [['→→'], ['abc', 'Search'], ['→→', 'Visual']], 'virt_text_pos': 'eol', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 9)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', 'cccccccccccccccccc', 'alpha beta gamma delta epsilon zeta eta theta', 'aaaaaaaaaaaaaaaaaaaa'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 14, {'virt_text': [['a\tb', 'NonText'], ['ZZZZZZ', 'Visual'], ['x', 'NonText']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 9, {'virt_text': [['a\tb', 'Directory']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace', 'priority': 10, 'hl_group': 'Error', 'end_col': 11})
call nvim_buf_set_extmark(0, ns, 3, 4, {'virt_text': [['·', 'Todo'], ['日本'], ['→→']], 'virt_text_win_col': 17, 'strict': v:false, 'hl_mode': 'replace', 'virt_text_repeat_linebreak': v:true, 'hl_group': 'Visual', 'end_col': 9})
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'bbbbbbbbbbbbbbbbbbb', 'cccccccccccccccccc', '  indented line'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 6, {'virt_text': [['→→'], ['XY', 'Directory']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine', 'virt_text_repeat_linebreak': v:true, 'priority': 4096})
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', ''])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 23, {'virt_text': [['é', 'Directory'], ['x', 'Visual'], ['·']], 'virt_text_win_col': 4, 'strict': v:false, 'virt_text_repeat_linebreak': v:true})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['abc', ['Directory', 'Directory']], ['abc', 'Search']], 'virt_text_pos': 'right_align', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', '  indented line', 'bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 15, {'virt_text': [[' ', 'Todo']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_group': 'Todo', 'end_col': 15})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['x']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_group': 'Todo', 'end_col': 0})
let g:r = []
normal! gg0
call cursor(2, 9)
call add(g:r, Where())
call cursor(1, 3)
call add(g:r, Where())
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
call setline(1, ['cccccccccccccccccc', 'x'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['a\tb', 'NonText']], 'virt_text_pos': 'eol_right_align', 'strict': v:false})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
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
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 38, {'virt_text': [['a\tb', 'Visual'], [' ', 'Error']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_mode': 'replace', 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['é', 'Directory'], ['日本', 'Directory'], ['XY', 'Comment']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace'})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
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
call setline(1, ['bbbbbbbbbbbbbbbbbbb', 'x', 'alpha beta gamma delta epsilon zeta eta theta', '  indented line'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['abc', ['Visual', 'Todo']], ['XY', 'NonText'], ['→→', 'Visual']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_group': 'Comment', 'end_col': 1})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['→→', ['Directory', 'Directory']], ['·', ['Comment', 'Todo']], ['日本', 7]], 'virt_text_pos': 'right_align', 'strict': v:false, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 0, 19, {'virt_text': [['ZZZZZZ', 'Visual'], ['XY', 'Search']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 5000, 'hl_group': 'Directory', 'end_col': 19})
call nvim_buf_set_extmark(0, ns, 0, 16, {'virt_text': [['ZZZZZZ'], ['a\tb', 7], ['a\tb']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace'})
let g:r = []
normal! gg0
call cursor(2, 9)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set list
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', '', 'tab	here	x', '  indented line'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['abc'], ['→→'], ['ZZZZZZ']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_group': 'Comment', 'end_col': 0})
call nvim_buf_set_extmark(0, ns, 0, 14, {'virt_text': [['', 'NonText']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['日本', ['NonText', 'Error']], ['é']], 'virt_text_pos': 'eol_right_align', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where())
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'alpha beta', 'cccccccccccccccccc'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['x']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine', 'hl_group': 'Comment', 'end_col': 5})
call nvim_buf_set_extmark(0, ns, 2, 12, {'virt_text': [['long text here', 'Comment']], 'virt_text_pos': 'eol', 'strict': v:false})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(3, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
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
call setline(1, ['alpha beta'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 8, {'virt_text': [['é', ['Error', 'Visual']], ['ZZZZZZ', 'NonText']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_mode': 'combine', 'priority': 5000})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
set nowrap
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', 'tab	here	x', 'cccccccccccccccccc'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 4, {'virt_text': [['日本', 10]], 'virt_text_pos': 'eol', 'strict': v:false, 'virt_text_repeat_linebreak': v:true})
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where())
call cursor(3, 9)
call add(g:r, Where())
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
call setline(1, ['alpha beta'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['XY']], 'virt_text_pos': 'right_align', 'strict': v:false, 'virt_text_repeat_linebreak': v:true})
call nvim_buf_set_extmark(0, ns, 0, 9, {'virt_text': [['ZZZZZZ', 'Visual'], ['long text here', 'Comment']], 'virt_text_win_col': 13, 'strict': v:false, 'priority': 5000})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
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
call setline(1, ['  indented line'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['→→'], ['日本'], ['abc']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_group': 'Comment', 'end_col': 6})
call nvim_buf_set_extmark(0, ns, 0, 7, {'virt_text': [['x', 'Error'], ['', 'Comment'], ['日本']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 0, 14, {'virt_text': [[' ', 'Directory']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'priority': 5000})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where())
call cursor(1, 9)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', '  indented line', 'bbbbbbbbbbbbbbbbbbb', 'cccccccccccccccccc'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 11, {'virt_text': [['ZZZZZZ', 'Visual']], 'virt_text_pos': 'right_align', 'strict': v:false, 'priority': 5000, 'hl_group': 'Search', 'end_col': 15})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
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
call setline(1, ['alpha beta', '  indented line', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 10, {'virt_text': [['→→'], ['long text here'], ['→→', 'Directory']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_mode': 'replace', 'virt_text_repeat_linebreak': v:true, 'hl_group': 'Comment', 'end_col': 11})
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['→→']], 'virt_text_pos': 'eol', 'strict': v:false})
call matchadd('Search', 'a')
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
call setline(1, ['', 'x'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [[' ', 'NonText'], ['·', 'NonText']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['·'], ['x', 'NonText']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_group': 'Todo', 'end_col': 0})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['日本']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['x', 'Directory'], ['XY', ['Todo', 'Error']], ['', 'Error']], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_mode': 'combine'})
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'x'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 1, {'virt_text': [['', 'Error'], ['XY'], ['ZZZZZZ', 'Search']], 'virt_text_pos': 'eol', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbbbbbbbbbbbbbbbbbb', 'tab	here	x', 'aaaaaaaaaaaaaaaaaaaa', 'alpha beta gamma delta epsilon zeta eta theta'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 35, {'virt_text': [['→→', 'NonText']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_group': 'Visual', 'end_col': 36})
call nvim_buf_set_extmark(0, ns, 0, 10, {'virt_text': [['long text here']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_mode': 'replace', 'virt_text_repeat_linebreak': v:true, 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 1, 3, {'virt_text': [['é', 'Search'], ['→→', 'Error'], ['x']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'priority': 4096, 'hl_group': 'NonText', 'end_col': 6})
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
call setline(1, ['bbbbbbbbbbbbbbbbbbb', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 23, {'virt_text': [['·', 'Error']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_mode': 'combine', 'virt_text_repeat_linebreak': v:true})
call nvim_buf_set_extmark(0, ns, 1, 24, {'virt_text': [['a\tb'], ['XY', 'NonText'], ['日本', 'Error']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_mode': 'replace', 'virt_text_repeat_linebreak': v:true})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 3)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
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
call setline(1, ['cccccccccccccccccc', 'tab	here	x', 'x', 'dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 1, {'virt_text': [['é', 'Error']], 'virt_text_pos': 'right_align', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [['·'], ['ZZZZZZ']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_mode': 'combine'})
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
call setline(1, ['tab	here	x', '日本語 text ünï with wide', ''])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [['é', ['Todo', 'NonText']], ['→→']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 1, 14, {'virt_text': [['long text here'], ['→→'], [' ', 'NonText']], 'virt_text_pos': 'eol', 'strict': v:false, 'virt_text_repeat_linebreak': v:true})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_text': [['é', 'Directory'], ['abc']], 'virt_text_pos': 'right_align', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 3, {'virt_text': [['abc', ['Visual', 'Visual']]], 'virt_text_pos': 'right_align', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(3, 3)
call add(g:r, Where())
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'alpha beta', 'bbbbbbbbbbbbbbbbbbb', '  indented line'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 8, {'virt_text': [['', 'NonText']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_mode': 'combine', 'virt_text_repeat_linebreak': v:true})
call nvim_buf_set_extmark(0, ns, 0, 25, {'virt_text': [['', 'Error'], ['ZZZZZZ', 'Todo']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace', 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 2, 10, {'virt_text': [['', ['Comment', 'NonText']]], 'virt_text_pos': 'eol', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'hl_group': 'Error', 'end_col': 14})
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
call setline(1, ['', 'aaaaaaaaaaaaaaaaaaaa', 'alpha beta', '日本語 text ünï with wide'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 29, {'virt_text': [['abc'], ['→→', 12]], 'virt_text_pos': 'eol', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', '  indented line'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 14, {'virt_text': [[' ', 'Todo'], ['a\tb', 'NonText']], 'virt_text_pos': 'right_align', 'strict': v:false, 'virt_text_repeat_linebreak': v:true})
call nvim_buf_set_extmark(0, ns, 1, 2, {'virt_text': [['a\tb']], 'virt_text_pos': 'overlay', 'strict': v:false, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 0, 25, {'virt_text': [['x', 'Comment'], ['abc'], ['']], 'virt_text_pos': 'right_align', 'strict': v:false, 'priority': 4096})
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
call cursor(1, 9)
call add(g:r, Where())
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
call setline(1, ['bbbbbbbbbbbbbbbbbbb', 'alpha beta gamma delta epsilon zeta eta theta', 'alpha beta', 'x'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 6, {'virt_text': [['x', 'NonText']], 'virt_text_pos': 'eol', 'strict': v:false, 'virt_text_repeat_linebreak': v:true})
call nvim_buf_set_extmark(0, ns, 3, 1, {'virt_text': [['long text here', 2], ['日本'], ['ZZZZZZ', 8]], 'virt_text_pos': 'eol_right_align', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 3, 1, {'virt_text': [['long text here', ['Error', 'NonText']], ['日本'], ['é', 'Search']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace', 'virt_text_repeat_linebreak': v:true, 'hl_group': 'Visual', 'end_col': 1})
call nvim_buf_set_extmark(0, ns, 1, 39, {'virt_text': [['ZZZZZZ'], ['long text here']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine', 'priority': 5000})
let g:r = []
normal! gg0
call cursor(4, 3)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', 'bbbbbbbbbbbbbbbbbbb', 'dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 13, {'virt_text': [['']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 6, {'virt_text': [['abc', 'Todo']], 'virt_text_win_col': 11, 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 2, 6, {'virt_text': [['日本', 'Comment']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 35, {'virt_text': [['XY', 'Error'], ['é', ['Error', 'NonText']]], 'virt_text_win_col': 17, 'strict': v:false})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['a\tb', 'Search'], ['ZZZZZZ', 'Comment']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['long text here', 'Search']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace', 'hl_group': 'Visual', 'end_col': 0})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where())
call cursor(1, 9)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbbbbbbbbbbbbbbbbbb', 'alpha beta gamma delta epsilon zeta eta theta', 'x', ''])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 7, {'virt_text': [[' ', 'Search'], ['ZZZZZZ'], ['é', ['Error', 'Error']]], 'virt_text_pos': 'overlay', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 9)
call add(g:r, Where())
call cursor(2, 3)
call add(g:r, Where())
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
call setline(1, ['x', '  indented line', 'bbbbbbbbbbbbbbbbbbb', ''])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_text': [['ZZZZZZ', 7]], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_mode': 'combine', 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 1, 5, {'virt_text': [['·', 'NonText']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 8, {'virt_text': [['x', 'Search'], ['日本'], ['ZZZZZZ', 'NonText']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['long text here', 'Comment'], ['long text here', 'Comment']], 'virt_text_pos': 'eol', 'strict': v:false})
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', '  indented line', 'aaaaaaaaaaaaaaaaaaaa', 'x'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 9, {'virt_text': [[' '], ['→→', ['Todo', 'Comment']]], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_mode': 'replace', 'virt_text_repeat_linebreak': v:true, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 0, 29, {'virt_text': [['日本']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 1, 15, {'virt_text': [['a\tb', 'Search'], ['→→', 'Todo']], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_mode': 'combine', 'hl_group': 'NonText', 'end_col': 15})
call nvim_buf_set_extmark(0, ns, 0, 12, {'virt_text': [['', ['Comment', 'Comment']], [' ']], 'virt_text_pos': 'eol', 'strict': v:false})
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
call setline(1, ['x', '', 'dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 31, {'virt_text': [['a\tb'], [''], ['abc', 'Search']], 'virt_text_pos': 'overlay', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['é', 'Search'], ['abc']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_group': 'Todo', 'end_col': 0})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['abc', 'Visual'], ['abc', 'Search'], ['ZZZZZZ', 'NonText']], 'virt_text_pos': 'right_align', 'strict': v:false, 'priority': 4096})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where())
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
call setline(1, ['日本語 text ünï with wide'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 25, {'virt_text': [['ZZZZZZ', 'Error'], ['']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 10})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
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
call setline(1, ['日本語 text ünï with wide', 'bbbbbbbbbbbbbbbbbbb', ''])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 15, {'virt_text': [['é'], ['ZZZZZZ']], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 0, 13, {'virt_text': [['·'], ['a\tb']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine'})
let g:r = []
normal! gg0
call cursor(3, 9)
call add(g:r, Where())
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
call setline(1, ['alpha beta', 'tab	here	x', 'cccccccccccccccccc', ''])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_text': [[' ', 'Comment']], 'virt_text_pos': 'eol', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'priority': 5000})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where())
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
call setline(1, ['tab	here	x'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['XY']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine', 'priority': 5000, 'hl_group': 'Todo', 'end_col': 10})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['XY', 'Directory']], 'virt_text_win_col': 3, 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['', 'Directory']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_group': 'Visual', 'end_col': 8})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aaaaaaaaaaaaaaaaaaaa', 'alpha beta gamma delta epsilon zeta eta theta', '  indented line', 'alpha beta'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['a\tb', 'Directory'], [''], ['·']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_mode': 'combine'})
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
call setline(1, ['', 'bbbbbbbbbbbbbbbbbbb', 'x'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_text': [[' ', 'NonText'], ['日本', 'Visual']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_repeat_linebreak': v:true})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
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
call setline(1, ['  indented line', 'tab	here	x', '日本語 text ünï with wide'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 21, {'virt_text': [['→→'], ['→→', 'Todo'], ['']], 'virt_text_pos': 'right_align', 'strict': v:false})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(2, 9)
call add(g:r, Where())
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd', 'x', 'tab	here	x'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [[' ', 'Comment'], [''], ['abc', 'Directory']], 'virt_text_pos': 'right_align', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 34, {'virt_text': [['é', 8], ['x', 'Comment']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_group': 'Directory', 'end_col': 37})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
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
call setline(1, ['bbbbbbbbbbbbbbbbbbb'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 11, {'virt_text': [['a\tb', 'Visual'], ['ZZZZZZ']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 0, 8, {'virt_text': [['', 'Error'], ['→→', 12], ['long text here', 'Search']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 5000})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented line', 'bbbbbbbbbbbbbbbbbbb', 'alpha beta'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['日本', 'Error']], 'virt_text_win_col': 23, 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 9, {'virt_text': [['', 'Todo'], ['abc']], 'virt_text_pos': 'eol_right_align', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 7, {'virt_text': [['x']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine', 'hl_group': 'Visual', 'end_col': 13})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd', '  indented line', 'bbbbbbbbbbbbbbbbbbb', 'x'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_text': [['·', 'Todo'], ['XY'], ['abc']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_text': [['long text here'], ['long text here', 'Search'], ['long text here', 'Directory']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace', 'priority': 5000, 'hl_group': 'Comment', 'end_col': 0})
call nvim_buf_set_extmark(0, ns, 3, 1, {'virt_text': [['', 'Search'], ['abc', 'Error']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'hl_group': 'Directory', 'end_col': 1})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where())
call cursor(4, 9)
call add(g:r, Where())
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
call setline(1, ['alpha beta'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['a\tb'], ['ZZZZZZ'], ['é']], 'virt_text_pos': 'eol_right_align', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['long text here'], ['abc']], 'virt_text_pos': 'right_align', 'strict': v:false, 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['·', 'Visual']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_mode': 'replace', 'priority': 5000})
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
call setline(1, ['日本語 text ünï with wide'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 29, {'virt_text': [['XY'], ['·', 'Search']], 'virt_text_pos': 'right_align', 'strict': v:false, 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 0, 28, {'virt_text': [['', 'Search'], ['→→']], 'virt_text_pos': 'right_align', 'strict': v:false})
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
call setline(1, ['tab	here	x', 'bbbbbbbbbbbbbbbbbbb', 'x'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [['a\tb', 8], ['日本'], ['x']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['abc', 'Error'], ['a\tb', 'Todo']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_text': [['é', 'Search'], ['ZZZZZZ', ['Error', 'Search']], ['日本']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_mode': 'combine', 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 1, 12, {'virt_text': [[' ', 'Todo'], ['a\tb']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_mode': 'combine', 'priority': 5000})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where())
call cursor(3, 3)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set list
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cccccccccccccccccc'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 12, {'virt_text': [['é', 'Search'], ['·', 'Search']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_repeat_linebreak': v:true})
call nvim_buf_set_extmark(0, ns, 0, 16, {'virt_text': [['é', ['Visual', 'Comment']], [' ', 'Search'], [' ']], 'virt_text_win_col': 6, 'strict': v:false, 'hl_mode': 'replace', 'virt_text_repeat_linebreak': v:true, 'hl_group': 'Comment', 'end_col': 18})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['é', ['Todo', 'Error']], ['ZZZZZZ', 'Directory'], [' ', 'Comment']], 'virt_text_win_col': 20, 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['é']], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_mode': 'combine', 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 1, 7, {'virt_text': [['a\tb']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 5000})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text ünï with wide', 'alpha beta', 'cccccccccccccccccc', ''])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 2, {'virt_text': [['x', 'Error'], ['日本', 'Search'], ['abc']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_mode': 'replace', 'priority': 5000, 'hl_group': 'Error', 'end_col': 3})
call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_text': [['a\tb', 'Visual']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 2, 4, {'virt_text': [['·', 'Directory'], ['long text here']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 18, {'virt_text': [['→→', ['Search', 'Todo']]], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'priority': 5000})
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where())
call cursor(4, 9)
call add(g:r, Where())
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
call setline(1, ['x'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['x', 'Directory']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_repeat_linebreak': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['', ['Search', 'Visual']], ['→→', 'Visual'], ['→→', 5]], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_group': 'Error', 'end_col': 1})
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
call setline(1, ['aaaaaaaaaaaaaaaaaaaa', 'alpha beta gamma delta epsilon zeta eta theta', 'x', '  indented line'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 1, {'virt_text': [['ZZZZZZ', 'Search'], [' ', ['Directory', 'Todo']], ['']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 3, 11, {'virt_text': [[' ', 'Visual']], 'virt_text_win_col': 23, 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 1, 10, {'virt_text': [['·']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'priority': 10})
let g:r = []
normal! gg0
call cursor(3, 9)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text ünï with wide', '', 'bbbbbbbbbbbbbbbbbbb', 'alpha beta gamma delta epsilon zeta eta theta'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['long text here', 'Directory']], 'virt_text_pos': 'right_align', 'strict': v:false, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 0, 26, {'virt_text': [['ZZZZZZ', 'Comment']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 3, 37, {'virt_text': [['日本'], ['日本', 'NonText']], 'virt_text_win_col': 5, 'strict': v:false})
let g:r = []
normal! gg0
call cursor(3, 20)
call add(g:r, Where())
call cursor(4, 1)
call add(g:r, Where())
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
call setline(1, ['cccccccccccccccccc'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 10, {'virt_text': [['日本', 'Visual']], 'virt_text_pos': 'right_align', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 7, {'virt_text': [['long text here']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 4096})
call matchadd('Search', 'a')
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
call setline(1, ['日本語 text ünï with wide'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 15, {'virt_text': [['a\tb']], 'virt_text_pos': 'right_align', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 28, {'virt_text': [['a\tb', 'Comment']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 29, {'virt_text': [['日本', 'Search'], ['XY', ['Directory', 'Comment']]], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 29, {'virt_text': [['ZZZZZZ'], ['→→']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 5000, 'hl_group': 'Todo', 'end_col': 29})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', 'aaaaaaaaaaaaaaaaaaaa', '  indented line', 'x'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 10, {'virt_text': [['é'], ['日本'], ['日本', 'Search']], 'virt_text_pos': 'right_align', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'priority': 4096})
let g:r = []
normal! gg0
call cursor(4, 9)
call add(g:r, Where())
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
call setline(1, ['alpha beta', 'tab	here	x', '日本語 text ünï with wide', 'bbbbbbbbbbbbbbbbbbb'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 4, {'virt_text': [['x']], 'virt_text_win_col': 2, 'strict': v:false, 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 2, 28, {'virt_text': [['→→', 'NonText']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_group': 'Todo', 'end_col': 29})
call nvim_buf_set_extmark(0, ns, 1, 8, {'virt_text': [['x', 'Visual'], ['·'], ['XY']], 'virt_text_pos': 'right_align', 'strict': v:false})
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
call setline(1, ['x'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['ZZZZZZ']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_group': 'Visual', 'end_col': 1})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['ZZZZZZ'], ['ZZZZZZ', 0]], 'virt_text_pos': 'eol', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['ZZZZZZ']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['abc']], 'virt_text_pos': 'right_align', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'priority': 10, 'hl_group': 'Error', 'end_col': 1})
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
call cursor(1, 9)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', '日本語 text ünï with wide', 'alpha beta', 'x'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 9, {'virt_text': [['·', 'Directory'], ['abc']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'priority': 10})
let g:r = []
normal! gg0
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
call setline(1, ['x'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['日本']], 'virt_text_pos': 'eol', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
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
call setline(1, ['  indented line'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['→→', 'Error'], ['·', 'Directory']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine', 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [[' ', 'Directory']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 8, {'virt_text': [['abc', ['Error', 'Search']], ['abc', 'NonText']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 5000, 'hl_group': 'NonText', 'end_col': 8})
call nvim_buf_set_extmark(0, ns, 0, 8, {'virt_text': [['x', ['NonText', 'Search']], ['→→', 'Comment'], ['·', 'Comment']], 'virt_text_pos': 'right_align', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbbbbbbbbbbbbbbbbbb', 'aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 13, {'virt_text': [['abc', 'Search']], 'virt_text_pos': 'right_align', 'strict': v:false, 'priority': 10, 'hl_group': 'Error', 'end_col': 18})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where())
call cursor(2, 20)
call add(g:r, Where())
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
call setline(1, ['alpha beta', '日本語 text ünï with wide'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 28, {'virt_text': [['XY', 'Error'], ['日本', 'Visual']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 10})
let g:r = []
normal! gg0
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
call setline(1, ['alpha beta', 'cccccccccccccccccc', 'dddddddddddddddddddddddddddddddddddddddd', 'aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 7, {'virt_text': [['日本'], ['é', 'NonText'], ['a\tb', 3]], 'virt_text_pos': 'eol', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'priority': 5000})
call matchadd('Search', 'a')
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
call setline(1, ['x', '  indented line'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['é', 'Error']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 1, 10, {'virt_text': [['é', 'Visual'], ['é', 'Visual']], 'virt_text_pos': 'eol', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where())
call cursor(2, 3)
call add(g:r, Where())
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
call setline(1, ['bbbbbbbbbbbbbbbbbbb', 'x'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 1, {'virt_text': [['a\tb', 'NonText']], 'virt_text_pos': 'eol', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 0, 11, {'virt_text': [['日本', 'Directory'], [' ', 'Search'], ['é', ['NonText', 'Todo']]], 'virt_text_pos': 'right_align', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['·', 'Comment'], [' ', 6]], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_mode': 'combine', 'virt_text_repeat_linebreak': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['x', 'Todo'], ['·', 'NonText'], [' ']], 'virt_text_pos': 'eol', 'strict': v:false, 'virt_text_repeat_linebreak': v:true})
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
call setline(1, ['', 'x'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['é'], [' ', 'Search']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace', 'virt_text_repeat_linebreak': v:true, 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [[' ', 'Error'], ['ZZZZZZ', 'NonText']], 'virt_text_pos': 'eol', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['日本', 'Search'], ['a\tb'], ['a\tb']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine', 'priority': 10})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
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
call setline(1, ['日本語 text ünï with wide'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 10, {'virt_text': [['·', ['Error', 'Error']]], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 14, {'virt_text': [['→→', ['Visual', 'Search']]], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace', 'priority': 4096})
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
call cursor(1, 9)
call add(g:r, Where())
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
call setline(1, ['x', 'tab	here	x', 'dddddddddddddddddddddddddddddddddddddddd', ''])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 6, {'virt_text': [['ZZZZZZ'], ['→→', 'Todo'], ['', 'Comment']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['XY', 2], [' ', 'NonText'], ['→→', 'Visual']], 'virt_text_pos': 'overlay', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 2, 15, {'virt_text': [['→→', 'Todo'], ['a\tb', 'Comment'], ['x', 'Error']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_group': 'Error', 'end_col': 38})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['', 'Search']], 'virt_text_win_col': 23, 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
set nowrap
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['', 'dddddddddddddddddddddddddddddddddddddddd', 'cccccccccccccccccc'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 7, {'virt_text': [['x']], 'virt_text_pos': 'eol', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where())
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['é']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 18, {'virt_text': [['x', 'Comment'], ['', 5]], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 0, 37, {'virt_text': [['long text here'], ['a\tb'], ['→→', ['Comment', 'Visual']]], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 0, 17, {'virt_text': [['']], 'virt_text_win_col': 24, 'strict': v:false, 'hl_group': 'NonText', 'end_col': 28})
let g:r = []
normal! gg0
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
call setline(1, ['tab	here	x'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [['ZZZZZZ', 0]], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace', 'priority': 5000, 'hl_group': 'Search', 'end_col': 4})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['ZZZZZZ'], [' ']], 'virt_text_win_col': 19, 'strict': v:false})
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
call setline(1, ['aaaaaaaaaaaaaaaaaaaa', ''])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 15, {'virt_text': [['XY', 'Visual']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace', 'hl_group': 'Comment', 'end_col': 16})
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [['XY'], ['long text here', 'Visual'], ['→→', 'Todo']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['ZZZZZZ', 'Directory'], ['→→', 'Search'], ['日本', 'Search']], 'virt_text_pos': 'eol', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'hl_group': 'Visual', 'end_col': 0})
call nvim_buf_set_extmark(0, ns, 0, 20, {'virt_text': [['ZZZZZZ', 'Visual'], ['→→', 11]], 'virt_text_win_col': 14, 'strict': v:false})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where())
call cursor(2, 20)
call add(g:r, Where())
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
call setline(1, ['日本語 text ünï with wide', 'dddddddddddddddddddddddddddddddddddddddd', 'x', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_text': [['x', ['Directory', 'Todo']], [' ']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 3, 2, {'virt_text': [['·', 'NonText']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_mode': 'combine', 'hl_group': 'NonText', 'end_col': 34})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(4, 20)
call add(g:r, Where())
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
call setline(1, ['bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['x', ['Search', 'Todo']]], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['·'], ['·'], ['XY', 'Todo']], 'virt_text_win_col': 7, 'strict': v:false, 'virt_text_repeat_linebreak': v:true})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['a\tb', 'Directory']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 4096})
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
call setline(1, ['日本語 text ünï with wide'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 21, {'virt_text': [['·'], ['é', 'Error'], [' ', 'Todo']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace', 'virt_text_repeat_linebreak': v:true})
call nvim_buf_set_extmark(0, ns, 0, 29, {'virt_text': [['', 'Visual'], ['é', 'Comment']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 28, {'virt_text': [['ZZZZZZ', 'Error']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 10})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where())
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
call setline(1, ['', 'x'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 1, {'virt_text': [['→→', 'Visual']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 5000, 'hl_group': 'Directory', 'end_col': 1})
call nvim_buf_set_extmark(0, ns, 1, 1, {'virt_text': [['日本'], ['→→', 'Visual']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_group': 'Todo', 'end_col': 1})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [['→→'], ['日本', 'Visual'], [' ', 'Search']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 0, 19, {'virt_text': [['→→']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['abc', 0], ['long text here', 'Comment']], 'virt_text_pos': 'right_align', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['é', 'Error'], ['', 'NonText'], [' ', 'NonText']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine', 'virt_text_repeat_linebreak': v:true})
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
call setline(1, ['x', 'tab	here	x', '  indented line', '日本語 text ünï with wide'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 10, {'virt_text': [['é', 'Search'], ['XY', 'NonText']], 'virt_text_win_col': 2, 'strict': v:false, 'hl_group': 'Todo', 'end_col': 10})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where())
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
call setline(1, ['tab	here	x'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 9, {'virt_text': [['x', 0]], 'virt_text_pos': 'right_align', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [['', 'Directory'], ['XY']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_mode': 'combine'})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where())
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
call setline(1, ['  indented line', 'alpha beta', 'alpha beta gamma delta epsilon zeta eta theta', 'cccccccccccccccccc'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 7, {'virt_text': [['x'], ['abc']], 'virt_text_pos': 'overlay', 'strict': v:false, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 2, 44, {'virt_text': [['', 'Comment']], 'virt_text_pos': 'right_align', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'hl_group': 'Todo', 'end_col': 44})
call nvim_buf_set_extmark(0, ns, 3, 18, {'virt_text': [['abc', 'Directory'], ['long text here'], ['é', 'Directory']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 2, 7, {'virt_text': [['日本', ['Error', 'Error']], ['·', 'Todo'], ['', 'Error']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_group': 'NonText', 'end_col': 22})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(3, 20)
call add(g:r, Where())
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
call setline(1, ['日本語 text ünï with wide', 'x'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 22, {'virt_text': [['XY', 'NonText']], 'virt_text_pos': 'eol', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where())
call cursor(1, 3)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbbbbbbbbbbbbbbbbbb', '  indented line', 'alpha beta', 'tab	here	x'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 8, {'virt_text': [['x', 4]], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_repeat_linebreak': v:true})
call matchadd('Search', 'a')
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
call setline(1, ['日本語 text ünï with wide', 'alpha beta', 'bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 10, {'virt_text': [['→→', 1]], 'virt_text_pos': 'eol', 'strict': v:false, 'virt_text_repeat_linebreak': v:true})
call nvim_buf_set_extmark(0, ns, 0, 22, {'virt_text': [['ZZZZZZ'], ['a\tb', 'Directory'], ['→→', 4]], 'virt_text_pos': 'eol', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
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
call setline(1, ['tab	here	x', 'bbbbbbbbbbbbbbbbbbb'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 12, {'virt_text': [['XY']], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_mode': 'combine'})
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where())
call cursor(1, 3)
call add(g:r, Where())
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
call setline(1, ['', 'dddddddddddddddddddddddddddddddddddddddd', 'alpha beta gamma delta epsilon zeta eta theta', 'cccccccccccccccccc'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 43, {'virt_text': [['a\tb'], ['x', 'Search'], ['→→', 'Visual']], 'virt_text_pos': 'eol_right_align', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 28, {'virt_text': [['x', 'NonText']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'virt_text_repeat_linebreak': v:true})
call nvim_buf_set_extmark(0, ns, 3, 13, {'virt_text': [['日本'], ['·', 'Visual']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_mode': 'replace'})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(4, 1)
call add(g:r, Where())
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
call setline(1, ['alpha beta', 'x', 'dddddddddddddddddddddddddddddddddddddddd', 'alpha beta gamma delta epsilon zeta eta theta'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 35, {'virt_text': [['long text here'], ['·', 'Search'], ['·', 6]], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_group': 'Comment', 'end_col': 40})
let g:r = []
normal! gg0
call cursor(4, 3)
call add(g:r, Where())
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
call setline(1, ['x', 'bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 17, {'virt_text': [['·', 'Directory'], ['ZZZZZZ']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 14, {'virt_text': [['XY', 'NonText']], 'virt_text_pos': 'overlay', 'strict': v:false, 'priority': 5000, 'hl_group': 'NonText', 'end_col': 19})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['a\tb'], ['long text here', 'Todo'], ['ZZZZZZ', 'Comment']], 'virt_text_pos': 'eol_right_align', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 10, {'virt_text': [['→→', 'Error']], 'virt_text_win_col': 0, 'strict': v:false, 'hl_mode': 'combine'})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(2, 20)
call add(g:r, Where())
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', '日本語 text ünï with wide', 'cccccccccccccccccc', 'alpha beta'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 28, {'virt_text': [['x', ['Search', 'Error']], ['·']], 'virt_text_win_col': 2, 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 25, {'virt_text': [['x', ['NonText', 'Visual']], ['', 11], ['→→']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 36, {'virt_text': [['é'], ['x', 'NonText'], ['']], 'virt_text_pos': 'right_align', 'strict': v:false, 'priority': 10, 'hl_group': 'Error', 'end_col': 40})
call nvim_buf_set_extmark(0, ns, 2, 4, {'virt_text': [['→→', 'Directory'], ['·']], 'virt_text_win_col': 1, 'strict': v:false, 'hl_mode': 'combine'})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where())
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
call setline(1, ['bbbbbbbbbbbbbbbbbbb', ''])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [[' ', 'NonText'], ['ZZZZZZ']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 0, 10, {'virt_text': [['abc', 'Comment']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 17, {'virt_text': [[''], ['ZZZZZZ'], ['long text here']], 'virt_text_pos': 'eol', 'strict': v:false})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['→→', 'NonText'], ['ZZZZZZ', 'Todo'], ['日本']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace', 'virt_text_repeat_linebreak': v:true})
call nvim_buf_set_extmark(0, ns, 0, 11, {'virt_text': [['XY'], ['abc'], ['long text here', ['NonText', 'Search']]], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['→→', 'Todo'], ['long text here']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace', 'hl_group': 'Comment', 'end_col': 12})
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', 'cccccccccccccccccc', '日本語 text ünï with wide'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 30, {'virt_text': [['long text here', 'Error'], ['日本', 'Visual']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine', 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 2, 20, {'virt_text': [['x', 'Todo'], ['ZZZZZZ', 'Error']], 'virt_text_win_col': 9, 'strict': v:false, 'hl_group': 'NonText', 'end_col': 28})
call nvim_buf_set_extmark(0, ns, 1, 9, {'virt_text': [['é', 'Directory'], ['abc']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_group': 'Todo', 'end_col': 12})
call nvim_buf_set_extmark(0, ns, 2, 3, {'virt_text': [['a\tb']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'hl_group': 'Search', 'end_col': 3})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where())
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
call setline(1, ['x', '日本語 text ünï with wide', 'alpha beta gamma delta epsilon zeta eta theta', 'alpha beta'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 31, {'virt_text': [['日本'], ['long text here', 'Search']], 'virt_text_pos': 'right_align', 'strict': v:false, 'priority': 5000, 'hl_group': 'Visual', 'end_col': 41})
call matchadd('Search', 'a')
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
call setline(1, ['aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [['abc'], [' ']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['→→', ['Search', 'Todo']], ['·']], 'virt_text_win_col': 3, 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented line', 'tab	here	x', 'bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 10, {'virt_text': [['·', 'Error'], ['', ['Todo', 'Directory']]], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 0, 15, {'virt_text': [['日本', 'Directory']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 13, {'virt_text': [['→→', ['NonText', 'Comment']]], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_mode': 'combine', 'hl_group': 'Search', 'end_col': 14})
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
call setline(1, ['日本語 text ünï with wide'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 20, {'virt_text': [['→→']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['→→', 'Visual']], 'virt_text_pos': 'right_align', 'strict': v:false, 'priority': 4096, 'hl_group': 'Visual', 'end_col': 12})
call nvim_buf_set_extmark(0, ns, 0, 26, {'virt_text': [['·', 'Visual']], 'virt_text_win_col': 18, 'strict': v:false, 'priority': 10})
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
call setline(1, ['bbbbbbbbbbbbbbbbbbb', 'x', 'dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 7, {'virt_text': [['é', 'Directory']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 1, 1, {'virt_text': [['→→', 'Directory'], ['é'], ['long text here', 'Directory']], 'virt_text_win_col': 16, 'strict': v:false, 'hl_group': 'NonText', 'end_col': 1})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where())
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
call setline(1, ['aaaaaaaaaaaaaaaaaaaa', 'cccccccccccccccccc', 'bbbbbbbbbbbbbbbbbbb'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 16, {'virt_text': [['a\tb', 'Comment'], [' ']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'virt_text_repeat_linebreak': v:true})
call nvim_buf_set_extmark(0, ns, 1, 6, {'virt_text': [['·', 'Visual'], [' ', ['Directory', 'Directory']]], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_group': 'Error', 'end_col': 18})
call nvim_buf_set_extmark(0, ns, 2, 7, {'virt_text': [['long text here', 'Search']], 'virt_text_win_col': 12, 'strict': v:false, 'priority': 10})
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where())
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
call setline(1, ['aaaaaaaaaaaaaaaaaaaa', '日本語 text ünï with wide', '  indented line', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 27, {'virt_text': [['a\tb', 'NonText'], ['·', ['Search', 'Search']], ['日本', ['Visual', 'Visual']]], 'virt_text_pos': 'eol_right_align', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 14, {'virt_text': [['·']], 'virt_text_win_col': 8, 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 30, {'virt_text': [['x', 'Directory'], ['abc', 'Comment']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 4, {'virt_text': [['é', 'Todo'], ['→→', 'Directory']], 'virt_text_win_col': 23, 'strict': v:false, 'hl_mode': 'replace'})
let g:r = []
normal! gg0
call cursor(2, 9)
call add(g:r, Where())
call cursor(4, 3)
call add(g:r, Where())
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'cccccccccccccccccc', 'x', 'tab	here	x'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 2, {'virt_text': [['x', 'Comment'], [' ', 'Comment'], ['日本']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine'})
let g:r = []
normal! gg0
call cursor(4, 3)
call add(g:r, Where())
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
call setline(1, ['日本語 text ünï with wide'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 25, {'virt_text': [[' ', ['Directory', 'Todo']], ['ZZZZZZ', 'Error']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 15, {'virt_text': [['x', 'Todo'], ['·', 'Error']], 'virt_text_pos': 'eol', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where())
call cursor(1, 9)
call add(g:r, Where())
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
call setline(1, ['  indented line', 'bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [['x', 'Todo']], 'virt_text_pos': 'eol', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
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
call setline(1, ['', 'bbbbbbbbbbbbbbbbbbb', 'alpha beta', 'x'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 1, {'virt_text': [['long text here', ['Todo', 'Comment']], ['long text here', 'Todo'], ['abc', ['Directory', 'Comment']]], 'virt_text_win_col': 5, 'strict': v:false, 'priority': 4096, 'hl_group': 'Directory', 'end_col': 1})
call nvim_buf_set_extmark(0, ns, 1, 5, {'virt_text': [['日本'], [' ']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 2, {'virt_text': [['a\tb', ['Visual', 'Visual']]], 'virt_text_pos': 'overlay', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(3, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text ünï with wide', 'dddddddddddddddddddddddddddddddddddddddd', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 6, {'virt_text': [['ZZZZZZ', 'Search'], ['abc', ['Error', 'Directory']]], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine', 'priority': 4096, 'hl_group': 'NonText', 'end_col': 32})
call nvim_buf_set_extmark(0, ns, 0, 10, {'virt_text': [['ZZZZZZ', 3]], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_repeat_linebreak': v:true})
call nvim_buf_set_extmark(0, ns, 2, 10, {'virt_text': [['→→', 'Visual'], ['x', 'Todo'], ['→→', 'Directory']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'virt_text_repeat_linebreak': v:true})
let g:r = []
normal! gg0
call cursor(3, 20)
call add(g:r, Where())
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
call setline(1, ['cccccccccccccccccc'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['x', 'Directory']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine', 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 0, 15, {'virt_text': [['é', 'Search'], ['a\tb']], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_mode': 'combine', 'priority': 10})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set nowrap
set list
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aaaaaaaaaaaaaaaaaaaa', 'alpha beta'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 10, {'virt_text': [[' ', ['Directory', 'Search']]], 'virt_text_pos': 'eol_right_align', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 4, {'virt_text': [['long text here', ['Todo', 'Search']], ['→→']], 'virt_text_pos': 'eol_right_align', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 9, {'virt_text': [['→→'], [' ', 'Search'], ['x', 'Directory']], 'virt_text_win_col': 15, 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['abc', 'Comment'], ['é', 4]], 'virt_text_win_col': 14, 'strict': v:false, 'priority': 4096})
let g:r = []
normal! gg0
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
call setline(1, ['tab	here	x', '  indented line', 'dddddddddddddddddddddddddddddddddddddddd', 'x'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['→→', 8]], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_group': 'Directory', 'end_col': 4})
let g:r = []
normal! gg0
call cursor(3, 20)
call add(g:r, Where())
call cursor(1, 3)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cul
set bri
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', 'dddddddddddddddddddddddddddddddddddddddd', 'alpha beta gamma delta epsilon zeta eta theta', '日本語 text ünï with wide'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 30, {'virt_text': [['·', 3]], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_repeat_linebreak': v:true})
call nvim_buf_set_extmark(0, ns, 2, 6, {'virt_text': [[' ', ['NonText', 'Search']], ['·', 'Todo']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 3, 6, {'virt_text': [['abc'], ['·']], 'virt_text_win_col': 4, 'strict': v:false})
let g:r = []
normal! gg0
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', '日本語 text ünï with wide', 'aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 11, {'virt_text': [['日本', 'Directory']], 'virt_text_win_col': 14, 'strict': v:false, 'hl_mode': 'combine', 'hl_group': 'Directory', 'end_col': 19})
call nvim_buf_set_extmark(0, ns, 2, 15, {'virt_text': [['long text here'], ['日本', 'Comment']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine', 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 1, 11, {'virt_text': [['→→'], [''], ['→→', 'Directory']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_group': 'Comment', 'end_col': 23})
call nvim_buf_set_extmark(0, ns, 0, 39, {'virt_text': [['x', 'Directory'], ['a\tb', ['Error', 'Visual']], ['ZZZZZZ']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'priority': 5000})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where())
call cursor(2, 3)
call add(g:r, Where())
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
call setline(1, ['bbbbbbbbbbbbbbbbbbb', 'tab	here	x'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['·', ['Todo', 'Visual']], ['x', 'Search']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 0, 16, {'virt_text': [['a\tb', 6], ['ZZZZZZ'], ['XY', 'Error']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine', 'priority': 10})
let g:r = []
normal! gg0
call cursor(2, 9)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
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
call setline(1, ['日本語 text ünï with wide'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 15, {'virt_text': [['XY']], 'virt_text_win_col': 25, 'strict': v:false, 'hl_group': 'NonText', 'end_col': 18})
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
call setline(1, ['x'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [[' ']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['a\tb'], ['·'], ['日本', 'Directory']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 4096, 'hl_group': 'Visual', 'end_col': 0})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['ZZZZZZ', 'Comment'], ['·']], 'virt_text_pos': 'right_align', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'priority': 5000, 'hl_group': 'Search', 'end_col': 0})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['é'], ['日本']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 10})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set nowrap
set list
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented line', 'tab	here	x', 'bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 1, {'virt_text': [['XY', 10], ['日本', 9], ['ZZZZZZ', 1]], 'virt_text_win_col': 4, 'strict': v:false, 'virt_text_repeat_linebreak': v:true})
call nvim_buf_set_extmark(0, ns, 1, 7, {'virt_text': [['→→', 'Error']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace', 'priority': 10, 'hl_group': 'Visual', 'end_col': 8})
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [['a\tb', 'Comment']], 'virt_text_win_col': 17, 'strict': v:false, 'virt_text_repeat_linebreak': v:true})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', 'aaaaaaaaaaaaaaaaaaaa', 'tab	here	x'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['ZZZZZZ'], ['abc', ['Comment', 'Comment']]], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_group': 'Search', 'end_col': 1})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented line', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 31, {'virt_text': [['→→'], ['', 'Comment'], [' ', 'Directory']], 'virt_text_win_col': 6, 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'priority': 5000, 'hl_group': 'Todo', 'end_col': 43})
call nvim_buf_set_extmark(0, ns, 0, 15, {'virt_text': [['→→', ['Search', 'Directory']], ['→→', 'Todo']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 23, {'virt_text': [[' ', 'Search'], ['', 5]], 'virt_text_pos': 'right_align', 'strict': v:false, 'virt_text_repeat_linebreak': v:true})
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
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
call setline(1, ['', '  indented line'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['→→', ['Directory', 'Error']], [' ', 'Directory'], [' ', 'Search']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['long text here', 1], ['long text here', 'Directory'], ['é', 'Todo']], 'virt_text_pos': 'eol', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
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
call setline(1, ['tab	here	x', 'cccccccccccccccccc'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['abc', ['Comment', 'Todo']]], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_mode': 'combine', 'hl_group': 'NonText', 'end_col': 8})
call nvim_buf_set_extmark(0, ns, 1, 1, {'virt_text': [['x', ['Directory', 'Comment']], ['日本', 'Directory']], 'virt_text_pos': 'eol', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 1, 18, {'virt_text': [['ZZZZZZ', 'Search'], [''], ['→→']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_group': 'Directory', 'end_col': 18})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['ZZZZZZ', 'Comment']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine', 'hl_group': 'Visual', 'end_col': 1})
let g:r = []
normal! gg0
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
call setline(1, ['日本語 text ünï with wide', '  indented line', 'cccccccccccccccccc', 'tab	here	x'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 16, {'virt_text': [['é', 8]], 'virt_text_pos': 'eol', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(3, 9)
call add(g:r, Where())
call cursor(4, 3)
call add(g:r, Where())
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', '  indented line'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 11, {'virt_text': [['long text here', 'Search']], 'virt_text_win_col': 10, 'strict': v:false, 'hl_group': 'NonText', 'end_col': 13})
call nvim_buf_set_extmark(0, ns, 0, 36, {'virt_text': [['日本'], ['·']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_mode': 'replace', 'hl_group': 'NonText', 'end_col': 40})
call matchadd('Search', 'a')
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd', '  indented line', 'alpha beta'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 5, {'virt_text': [['x'], ['x', 5]], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_mode': 'combine', 'hl_group': 'Todo', 'end_col': 11})
call nvim_buf_set_extmark(0, ns, 2, 7, {'virt_text': [['XY', 'NonText']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace'})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented line'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['ZZZZZZ'], ['abc', ['Directory', 'Error']], ['→→']], 'virt_text_pos': 'right_align', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 8, {'virt_text': [['x', ['Error', 'Error']], ['XY', ['Todo', 'Comment']]], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace', 'virt_text_repeat_linebreak': v:true, 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 0, 8, {'virt_text': [['ZZZZZZ'], ['']], 'virt_text_pos': 'right_align', 'strict': v:false, 'priority': 10, 'hl_group': 'NonText', 'end_col': 12})
call nvim_buf_set_extmark(0, ns, 0, 12, {'virt_text': [['é']], 'virt_text_win_col': 21, 'strict': v:false, 'priority': 5000})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
set list
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', 'alpha beta gamma delta epsilon zeta eta theta', '  indented line'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [['x'], ['·', 'Visual'], ['·', 'Directory']], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_group': 'Search', 'end_col': 10})
call nvim_buf_set_extmark(0, ns, 0, 7, {'virt_text': [['abc', 'Error'], ['ZZZZZZ', 11]], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 0, 9, {'virt_text': [['XY']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_mode': 'replace', 'hl_group': 'Directory', 'end_col': 9})
call nvim_buf_set_extmark(0, ns, 2, 13, {'virt_text': [['ZZZZZZ', 'NonText']], 'virt_text_pos': 'overlay', 'strict': v:false})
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
call setline(1, ['x', 'dddddddddddddddddddddddddddddddddddddddd', '  indented line'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 15, {'virt_text': [['ZZZZZZ', 'Comment'], ['a\tb', 'NonText'], [' ']], 'virt_text_pos': 'eol_right_align', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 8, {'virt_text': [['', 'NonText'], ['é']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 1, 29, {'virt_text': [['→→'], ['x', ['Todo', 'Error']]], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_mode': 'replace', 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 2, 1, {'virt_text': [['é', 'Comment']], 'virt_text_win_col': 1, 'strict': v:false, 'hl_mode': 'combine', 'hl_group': 'Todo', 'end_col': 6})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where())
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
call setline(1, ['日本語 text ünï with wide', 'tab	here	x'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 10, {'virt_text': [['XY', ['Error', 'Visual']], ['→→', 'Search']], 'virt_text_pos': 'eol_right_align', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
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
call setline(1, ['  indented line', 'dddddddddddddddddddddddddddddddddddddddd', 'tab	here	x'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 6, {'virt_text': [['x', 'Visual'], ['é', 'Visual']], 'virt_text_pos': 'overlay', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(3, 20)
call add(g:r, Where())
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
call setline(1, ['  indented line', 'aaaaaaaaaaaaaaaaaaaa', 'tab	here	x', 'dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 5, {'virt_text': [['日本'], [' ', ['Visual', 'Error']], ['ZZZZZZ']], 'virt_text_pos': 'eol', 'strict': v:false})
let g:r = []
normal! gg0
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'aaaaaaaaaaaaaaaaaaaa', 'tab	here	x', 'cccccccccccccccccc'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 42, {'virt_text': [['x', ['Todo', 'Search']]], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['é', 'Directory'], ['é', ['Search', 'NonText']]], 'virt_text_pos': 'right_align', 'strict': v:false, 'priority': 4096})
let g:r = []
normal! gg0
call cursor(4, 9)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aaaaaaaaaaaaaaaaaaaa', 'alpha beta', 'alpha beta gamma delta epsilon zeta eta theta'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 9, {'virt_text': [['XY'], ['日本', 'NonText']], 'virt_text_win_col': 24, 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 9, {'virt_text': [['XY'], ['ZZZZZZ', 'Error']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 4, {'virt_text': [['·'], ['', 'Visual']], 'virt_text_win_col': 19, 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 2, 25, {'virt_text': [['ZZZZZZ'], ['é']], 'virt_text_win_col': 4, 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'priority': 5000})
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
call setline(1, ['  indented line', 'x', 'tab	here	x', '日本語 text ünï with wide'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 26, {'virt_text': [[' ', 'Error'], ['', ['Todo', 'Directory']], ['a\tb']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 3, 11, {'virt_text': [['·', ['Visual', 'Error']]], 'virt_text_pos': 'eol_right_align', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['abc', 'Search'], ['日本', 'Todo']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_group': 'Search', 'end_col': 11})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_text': [['abc', 'Comment'], ['a\tb'], ['a\tb', 'Directory']], 'virt_text_pos': 'eol', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where())
call cursor(2, 3)
call add(g:r, Where())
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
call setline(1, ['x'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['→→', 'Visual'], ['日本', 1], ['XY', 'Visual']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['é'], ['é', 'Todo'], ['→→', 'Directory']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_group': 'NonText', 'end_col': 1})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['a\tb'], [' ', ['Todo', 'NonText']]], 'virt_text_win_col': 17, 'strict': v:false, 'hl_mode': 'replace'})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where())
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
call setline(1, ['alpha beta', 'dddddddddddddddddddddddddddddddddddddddd', 'bbbbbbbbbbbbbbbbbbb'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_text': [['ZZZZZZ', 'Comment'], [' ', 'Comment']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 2, 13, {'virt_text': [['é', 'Error'], ['é']], 'virt_text_win_col': 8, 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_text': [['', 'Directory']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine', 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 1, 21, {'virt_text': [['é', 'NonText'], ['ZZZZZZ', ['Visual', 'Search']]], 'virt_text_win_col': 7, 'strict': v:false})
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
call setline(1, ['alpha beta', '日本語 text ünï with wide', 'dddddddddddddddddddddddddddddddddddddddd', 'aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 9, {'virt_text': [['a\tb', 'Search'], ['long text here'], [' ', 'Search']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_mode': 'replace', 'priority': 4096, 'hl_group': 'Search', 'end_col': 19})
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['→→'], ['XY', 'Comment'], ['→→', 'Visual']], 'virt_text_win_col': 16, 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 11, {'virt_text': [['a\tb'], ['long text here', 'Visual'], ['日本', 'Comment']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'priority': 10})
call matchadd('Search', 'a')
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
call setline(1, ['tab	here	x'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['日本', 'NonText'], ['ZZZZZZ', 'NonText']], 'virt_text_pos': 'eol', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where())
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
call setline(1, ['日本語 text ünï with wide'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 26, {'virt_text': [['abc', 'Visual']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 12, {'virt_text': [['é', 'Comment'], ['→→'], ['é']], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_mode': 'combine'})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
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
call setline(1, ['  indented line'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [['é']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 4096})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
call cursor(1, 3)
call add(g:r, Where())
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
call setline(1, ['', '  indented line', 'aaaaaaaaaaaaaaaaaaaa', 'bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 13, {'virt_text': [['', 'Search']], 'virt_text_pos': 'right_align', 'strict': v:false})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented line'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [['日本', 'Comment']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_group': 'Todo', 'end_col': 8})
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['', 'Todo'], [''], ['·', 'Directory']], 'virt_text_win_col': 7, 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 0, 15, {'virt_text': [['', ['Comment', 'Error']], ['abc']], 'virt_text_pos': 'overlay', 'strict': v:false})
let g:r = []
normal! gg0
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
call setline(1, ['tab	here	x', 'aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 2, {'virt_text': [['abc'], ['·', ['Comment', 'Comment']], ['a\tb', 'NonText']], 'virt_text_pos': 'eol', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where())
call cursor(2, 3)
call add(g:r, Where())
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
call setline(1, ['aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 19, {'virt_text': [['é', 'Visual'], ['ZZZZZZ', 'Visual'], ['x', ['Directory', 'Directory']]], 'virt_text_win_col': 25, 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 16, {'virt_text': [['long text here', ['NonText', 'Todo']], ['long text here', 'Error']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_group': 'Comment', 'end_col': 17})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['é'], ['ZZZZZZ', 'Directory']], 'virt_text_win_col': 18, 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'hl_group': 'Search', 'end_col': 13})
call nvim_buf_set_extmark(0, ns, 0, 19, {'virt_text': [['日本', 'Comment']], 'virt_text_pos': 'eol', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'hl_group': 'NonText', 'end_col': 20})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented line'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 12, {'virt_text': [['ZZZZZZ', 'Directory'], ['ZZZZZZ', 'NonText']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_group': 'Todo', 'end_col': 14})
call nvim_buf_set_extmark(0, ns, 0, 8, {'virt_text': [['XY', 0], ['ZZZZZZ', 7], ['日本']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['abc'], ['→→', 'Todo'], ['long text here']], 'virt_text_pos': 'right_align', 'strict': v:false, 'virt_text_repeat_linebreak': v:true})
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
call setline(1, ['日本語 text ünï with wide', 'x', 'cccccccccccccccccc'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 10, {'virt_text': [['x', 0], ['·'], ['x', 'Error']], 'virt_text_win_col': 19, 'strict': v:false})
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'alpha beta', 'tab	here	x'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 34, {'virt_text': [['·', ['Comment', 'NonText']], [' '], [' ', 'Visual']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 1, 2, {'virt_text': [['a\tb', 'Visual']], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_group': 'Error', 'end_col': 2})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['é', 'Error']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['x', ['Comment', 'Todo']]], 'virt_text_pos': 'overlay', 'strict': v:false, 'priority': 10, 'hl_group': 'NonText', 'end_col': 0})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['·', 'Search'], ['', 'Search']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace', 'priority': 10, 'hl_group': 'Directory', 'end_col': 0})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['→→', 'Todo']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'priority': 4096})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where())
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
call setline(1, ['  indented line', 'cccccccccccccccccc', 'tab	here	x'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 12, {'virt_text': [['→→', 'Search'], ['a\tb']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [['a\tb', 10]], 'virt_text_win_col': 18, 'strict': v:false, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 1, 12, {'virt_text': [['a\tb', 'NonText'], ['日本', 'Search']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'priority': 4096, 'hl_group': 'Visual', 'end_col': 15})
let g:r = []
normal! gg0
call cursor(3, 9)
call add(g:r, Where())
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
call setline(1, ['bbbbbbbbbbbbbbbbbbb', '  indented line'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 14, {'virt_text': [['·', 2], ['→→', 'Comment'], ['', 0]], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 5000, 'hl_group': 'Search', 'end_col': 15})
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['XY', 'Visual'], [' ', 'Search'], ['', ['Visual', 'Todo']]], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_mode': 'combine', 'virt_text_repeat_linebreak': v:true, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 1, 6, {'virt_text': [['x', 'Comment'], [' ', 'Visual'], ['a\tb', 'Error']], 'virt_text_pos': 'eol_right_align', 'strict': v:false})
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
call setline(1, ['cccccccccccccccccc'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 7, {'virt_text': [['·'], ['日本', 'Visual'], ['abc', 5]], 'virt_text_win_col': 23, 'strict': v:false, 'hl_group': 'Visual', 'end_col': 9})
call nvim_buf_set_extmark(0, ns, 0, 10, {'virt_text': [['日本', 'Comment'], ['x']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 0, 9, {'virt_text': [['a\tb', 'Error'], [' ', 'Comment'], ['é']], 'virt_text_win_col': 25, 'strict': v:false, 'hl_mode': 'replace', 'virt_text_repeat_linebreak': v:true})
call nvim_buf_set_extmark(0, ns, 0, 14, {'virt_text': [['x', 9], ['日本']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'priority': 5000})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set list
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', 'cccccccccccccccccc', 'aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [['x', 'Error'], ['XY'], ['abc', 'Search']], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_mode': 'replace', 'virt_text_repeat_linebreak': v:true, 'hl_group': 'NonText', 'end_col': 9})
call nvim_buf_set_extmark(0, ns, 2, 2, {'virt_text': [['abc'], ['日本', 5]], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'hl_group': 'Visual', 'end_col': 15})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cccccccccccccccccc'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 8, {'virt_text': [['ZZZZZZ', 'Visual']], 'virt_text_pos': 'right_align', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 0, 13, {'virt_text': [['abc', 'Search'], ['é']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace', 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 0, 15, {'virt_text': [[' ', 'Todo'], ['é', 'Search']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 0, 14, {'virt_text': [['', 'NonText']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_mode': 'combine'})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['日本', 8], ['日本', 'Error'], ['long text here', 'Error']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['abc', 'Visual'], ['abc', 'Directory']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['→→']], 'virt_text_pos': 'right_align', 'strict': v:false})
call matchadd('Search', 'a')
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
call setline(1, ['cccccccccccccccccc', 'x'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 1, {'virt_text': [['é', 'Visual']], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['·', 'NonText'], [''], ['long text here', 'Search']], 'virt_text_pos': 'eol', 'strict': v:false})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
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
call setline(1, ['x', 'aaaaaaaaaaaaaaaaaaaa', 'tab	here	x'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 7, {'virt_text': [['long text here', 'Error']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace', 'priority': 4096, 'hl_group': 'Comment', 'end_col': 10})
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
call setline(1, ['aaaaaaaaaaaaaaaaaaaa'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 13, {'virt_text': [['a\tb', 'Error']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'virt_text_repeat_linebreak': v:true})
call nvim_buf_set_extmark(0, ns, 0, 13, {'virt_text': [['x']], 'virt_text_win_col': 22, 'strict': v:false, 'virt_text_repeat_linebreak': v:true})
call nvim_buf_set_extmark(0, ns, 0, 19, {'virt_text': [['ZZZZZZ']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['long text here', 'Error']], 'virt_text_pos': 'eol', 'strict': v:false, 'virt_text_repeat_linebreak': v:true})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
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
call setline(1, ['tab	here	x'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 7, {'virt_text': [['abc', 'Search'], ['é']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_mode': 'replace', 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [['·', 'Visual'], ['x', ['Error', 'NonText']], ['x']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace', 'hl_group': 'Search', 'end_col': 4})
call nvim_buf_set_extmark(0, ns, 0, 10, {'virt_text': [['x', 'Visual'], ['a\tb', 1]], 'virt_text_win_col': 5, 'strict': v:false, 'hl_group': 'Directory', 'end_col': 10})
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'x'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 1, {'virt_text': [['XY', 'Comment'], ['XY', 1], ['ZZZZZZ', 4]], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 0, 21, {'virt_text': [['XY', 'NonText'], ['→→'], ['a\tb', ['Error', 'Error']]], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 0, 23, {'virt_text': [['XY', 'NonText'], ['abc', 'Error']], 'virt_text_win_col': 9, 'strict': v:false, 'hl_group': 'Search', 'end_col': 30})
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where())
call cursor(2, 9)
call add(g:r, Where())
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'alpha beta', 'tab	here	x', 'aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 9, {'virt_text': [['→→', ['Error', 'Visual']]], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 1, {'virt_text': [['x'], ['·', 'Visual']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_group': 'Error', 'end_col': 1})
call nvim_buf_set_extmark(0, ns, 3, 14, {'virt_text': [['XY'], ['x', 'Directory']], 'virt_text_pos': 'eol_right_align', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 10, {'virt_text': [['a\tb', 'NonText'], ['x'], ['·']], 'virt_text_pos': 'eol_right_align', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where())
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
call setline(1, ['  indented line', 'bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 4, {'virt_text': [['XY'], ['ZZZZZZ', 'Search'], ['é', 'Todo']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace', 'priority': 4096, 'hl_group': 'Visual', 'end_col': 18})
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [['XY', 'Directory'], ['a\tb'], ['é']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 11, {'virt_text': [['ZZZZZZ', 'Search'], ['日本', 'Visual'], ['x', 'Visual']], 'virt_text_pos': 'eol', 'strict': v:false})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set nowrap
set list
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented line', 'tab	here	x'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 6, {'virt_text': [['a\tb', ['Directory', 'Directory']]], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['', 'Visual'], ['x'], [' ']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 0, 12, {'virt_text': [['long text here', 2], ['x', 'Directory'], [' ']], 'virt_text_win_col': 22, 'strict': v:false})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 35, {'virt_text': [['x', 11], ['日本', 1], ['long text here', 'Todo']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 0, 36, {'virt_text': [['', 'Visual'], ['XY', ['Error', 'Search']], ['XY']], 'virt_text_win_col': 9, 'strict': v:false, 'hl_group': 'NonText', 'end_col': 45})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where())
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', '日本語 text ünï with wide'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 12, {'virt_text': [['XY', 'Error'], ['日本']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_group': 'NonText', 'end_col': 21})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['→→']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['XY', 12], ['long text here'], ['abc', 'Comment']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_group': 'Search', 'end_col': 0})
call nvim_buf_set_extmark(0, ns, 1, 1, {'virt_text': [['x', ['Todo', 'Search']], ['é']], 'virt_text_pos': 'eol', 'strict': v:false})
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
call setline(1, ['  indented line'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['ZZZZZZ'], ['a\tb', 'Visual']], 'virt_text_pos': 'right_align', 'strict': v:false, 'priority': 10, 'hl_group': 'Search', 'end_col': 7})
call nvim_buf_set_extmark(0, ns, 0, 9, {'virt_text': [['é', ['Comment', 'Comment']]], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['long text here', 12]], 'virt_text_win_col': 22, 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 0, 13, {'virt_text': [['a\tb', 'Search'], [' ', ['NonText', 'Visual']], ['abc', 2]], 'virt_text_win_col': 22, 'strict': v:false, 'hl_mode': 'combine'})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 16, {'virt_text': [[' '], ['→→', 3]], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_group': 'Search', 'end_col': 30})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', 'bbbbbbbbbbbbbbbbbbb'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['é', 'NonText'], ['long text here', 'Error']], 'virt_text_win_col': 13, 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [['XY', ['Error', 'Search']], ['→→', 'Comment']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['日本', 'Visual'], [' ', 'Search'], ['', 'NonText']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 2, {'virt_text': [['·', 'Comment']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_mode': 'replace'})
let g:r = []
normal! gg0
call cursor(2, 9)
call add(g:r, Where())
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
call setline(1, ['x', '日本語 text ünï with wide', 'cccccccccccccccccc'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 17, {'virt_text': [['é']], 'virt_text_pos': 'eol_right_align', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['abc', 'Directory'], ['abc', 'Visual'], ['日本', ['Comment', 'Search']]], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['日本', 'Todo'], [''], ['abc', 'Visual']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 5000, 'hl_group': 'Todo', 'end_col': 1})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbbbbbbbbbbbbbbbbbb', 'cccccccccccccccccc'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 12, {'virt_text': [['→→']], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_mode': 'replace', 'hl_group': 'Comment', 'end_col': 14})
call nvim_buf_set_extmark(0, ns, 0, 15, {'virt_text': [['XY'], ['long text here', ['Comment', 'Error']]], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 6, {'virt_text': [['XY'], ['long text here', 5]], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 17, {'virt_text': [['→→', 'Visual'], ['XY', ['Todo', 'Search']], ['abc']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_group': 'Comment', 'end_col': 17})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
set list
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', 'bbbbbbbbbbbbbbbbbbb', 'x', '  indented line'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 12, {'virt_text': [['abc', 'Error'], ['XY', 'Visual'], ['', ['Search', 'Visual']]], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [[' ', ['Directory', 'NonText']], ['·'], ['long text here', 'Error']], 'virt_text_pos': 'right_align', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 12, {'virt_text': [['abc']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 1, 4, {'virt_text': [['→→', 'Visual'], ['ZZZZZZ', 'Directory'], ['', 'Visual']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'priority': 5000})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aaaaaaaaaaaaaaaaaaaa', 'alpha beta', 'x', '  indented line'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 13, {'virt_text': [['·', 'Todo']], 'virt_text_pos': 'eol_right_align', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(4, 1)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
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
call setline(1, ['alpha beta', '  indented line'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 10, {'virt_text': [[' ', ['NonText', 'Directory']]], 'virt_text_win_col': 11, 'strict': v:false, 'hl_mode': 'replace'})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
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
call setline(1, ['cccccccccccccccccc'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['→→', 1], ['XY', 'Search']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 12, {'virt_text': [['abc']], 'virt_text_pos': 'eol', 'strict': v:false, 'virt_text_repeat_linebreak': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['ZZZZZZ'], ['·', ['Todo', 'NonText']], ['→→']], 'virt_text_pos': 'right_align', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', '', '  indented line'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 1, {'virt_text': [['XY', 'Comment']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'priority': 10})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where())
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
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['ZZZZZZ', 'Comment']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace', 'virt_text_repeat_linebreak': v:true, 'hl_group': 'Visual', 'end_col': 0})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['日本', ['Comment', 'Directory']], ['long text here', 5], ['日本']], 'virt_text_win_col': 4, 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['·', 0], ['x', 'Search']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_group': 'Comment', 'end_col': 0})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['long text here'], [' ', 0], ['abc', 'Comment']], 'virt_text_pos': 'eol', 'strict': v:false})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
set list
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', '日本語 text ünï with wide'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 8, {'virt_text': [['→→', ['Visual', 'Directory']], ['é', 'Error']], 'virt_text_win_col': 18, 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 20, {'virt_text': [['ZZZZZZ', 3], ['é', 'Search'], ['é']], 'virt_text_win_col': 13, 'strict': v:false, 'hl_group': 'Comment', 'end_col': 23})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'tab	here	x', 'cccccccccccccccccc'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 7, {'virt_text': [['abc', 'Search'], ['x', ['Directory', 'Visual']], ['a\tb', 'NonText']], 'virt_text_pos': 'overlay', 'strict': v:false, 'priority': 5000, 'hl_group': 'Visual', 'end_col': 8})
call nvim_buf_set_extmark(0, ns, 0, 28, {'virt_text': [['abc'], ['a\tb', 'Directory']], 'virt_text_pos': 'right_align', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where())
call cursor(3, 9)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd', 'alpha beta gamma delta epsilon zeta eta theta', 'tab	here	x'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 27, {'virt_text': [['ZZZZZZ', 'Comment'], ['ZZZZZZ', ['Search', 'Search']]], 'virt_text_win_col': 14, 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 34, {'virt_text': [['é', 'Search'], [' '], ['a\tb', 'Comment']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_mode': 'replace'})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(3, 3)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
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
call setline(1, ['bbbbbbbbbbbbbbbbbbb', 'tab	here	x', 'alpha beta gamma delta epsilon zeta eta theta', 'dddddddddddddddddddddddddddddddddddddddd'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 11, {'virt_text': [['long text here', 'Error'], ['XY', 'Search'], ['a\tb', 'Comment']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 3, 1, {'virt_text': [['日本'], ['XY', 'Visual'], ['']], 'virt_text_pos': 'right_align', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 2, 17, {'virt_text': [['a\tb', 'NonText'], ['日本', 'Todo']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 2, 44, {'virt_text': [['x', ['NonText', 'NonText']], ['a\tb', ['Visual', 'Comment']], ['long text here', 'Directory']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_group': 'Comment', 'end_col': 45})
let g:r = []
normal! gg0
call cursor(2, 9)
call add(g:r, Where())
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
call setline(1, ['bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 15, {'virt_text': [['日本', 'Visual']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_mode': 'combine', 'virt_text_repeat_linebreak': v:true})
call nvim_buf_set_extmark(0, ns, 0, 12, {'virt_text': [[' ', 'Error']], 'virt_text_win_col': 19, 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 14, {'virt_text': [['x', 'Visual'], ['·'], ['long text here', 'Error']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 19, {'virt_text': [['XY', 'Visual'], ['abc', 'Directory']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 10})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', '日本語 text ünï with wide', 'tab	here	x', 'cccccccccccccccccc'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 7, {'virt_text': [[' ', ['Todo', 'Comment']], ['日本', 5], ['日本', 'Todo']], 'virt_text_win_col': 13, 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 3, 4, {'virt_text': [['abc', 'Error'], ['', 0]], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_text': [['XY', 10]], 'virt_text_pos': 'eol', 'strict': v:false})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(4, 1)
call add(g:r, Where())
call cursor(3, 9)
call add(g:r, Where())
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
call setline(1, ['bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 19, {'virt_text': [['ZZZZZZ'], ['日本']], 'virt_text_win_col': 16, 'strict': v:false, 'virt_text_repeat_linebreak': v:true})
call nvim_buf_set_extmark(0, ns, 0, 14, {'virt_text': [['日本', ['Comment', 'Todo']], ['XY', 'NonText']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_group': 'Todo', 'end_col': 19})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['x'], ['x', 'Todo'], ['é', 'Search']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace', 'hl_group': 'Error', 'end_col': 15})
call nvim_buf_set_extmark(0, ns, 0, 15, {'virt_text': [['abc', 'Directory'], ['ZZZZZZ'], ['·', ['NonText', 'Comment']]], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace', 'virt_text_repeat_linebreak': v:true})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text ünï with wide', 'aaaaaaaaaaaaaaaaaaaa', 'bbbbbbbbbbbbbbbbbbb', 'x'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 11, {'virt_text': [['a\tb', 'Visual']], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_group': 'Search', 'end_col': 21})
call nvim_buf_set_extmark(0, ns, 2, 16, {'virt_text': [['abc', 'Todo']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace', 'hl_group': 'Search', 'end_col': 18})
call nvim_buf_set_extmark(0, ns, 2, 12, {'virt_text': [['a\tb', 'Search'], ['日本'], ['long text here']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 12, {'virt_text': [['ZZZZZZ'], ['XY']], 'virt_text_pos': 'eol', 'strict': v:false, 'virt_text_repeat_linebreak': v:true})
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where())
call cursor(2, 9)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', '', 'alpha beta gamma delta epsilon zeta eta theta', 'bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['a\tb', 'Visual'], ['·']], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_group': 'Directory', 'end_col': 0})
let g:r = []
normal! gg0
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
call setline(1, ['', 'tab	here	x', 'bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['日本']], 'virt_text_pos': 'eol', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'priority': 10})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
set list
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented line', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 1, {'virt_text': [['long text here', ['Search', 'Directory']], ['x'], ['']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_group': 'Comment', 'end_col': 9})
call nvim_buf_set_extmark(0, ns, 1, 42, {'virt_text': [['abc', 'Directory'], ['x']], 'virt_text_pos': 'eol', 'strict': v:false, 'virt_text_repeat_linebreak': v:true})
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
call setline(1, ['日本語 text ünï with wide', 'aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 10, {'virt_text': [['long text here', 'Visual'], [' ', 'Visual']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 7, {'virt_text': [[' ', ['Error', 'Directory']], ['x', 'NonText']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine'})
let g:r = []
normal! gg0
call cursor(2, 9)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set nowrap
set list
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['ZZZZZZ']], 'virt_text_pos': 'eol_right_align', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 9, {'virt_text': [[' ', 'Error'], ['a\tb', ['Directory', 'Directory']], ['XY', ['Todo', 'Visual']]], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_mode': 'replace', 'hl_group': 'Error', 'end_col': 9})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set nowrap
set list
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aaaaaaaaaaaaaaaaaaaa', '  indented line', 'x', 'tab	here	x'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 8, {'virt_text': [['·', ['NonText', 'Directory']], ['XY', 'Comment'], ['XY']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine', 'hl_group': 'Search', 'end_col': 11})
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['', ['Search', 'Directory']], ['·', 'NonText']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 0, 19, {'virt_text': [['·', 'Visual']], 'virt_text_win_col': 19, 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 2, 1, {'virt_text': [['é', 'NonText']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'priority': 5000})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['a\tb'], ['long text here', ['NonText', 'Error']]], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 13, {'virt_text': [['long text here'], ['a\tb', ['Todo', 'Comment']]], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_mode': 'combine', 'priority': 5000})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text ünï with wide'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 24, {'virt_text': [['abc', 'Visual'], ['abc']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine'})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd', 'bbbbbbbbbbbbbbbbbbb', 'aaaaaaaaaaaaaaaaaaaa', 'x'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 10, {'virt_text': [['long text here', 'Search'], ['a\tb', 'Search']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 36, {'virt_text': [['long text here', 'Comment'], [' ', 'NonText']], 'virt_text_pos': 'overlay', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(4, 3)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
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
call setline(1, ['tab	here	x', '  indented line', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['abc', 5]], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 2, 29, {'virt_text': [['long text here']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 1, 8, {'virt_text': [['→→', 'Visual'], ['日本', 11], ['', 'Directory']], 'virt_text_pos': 'right_align', 'strict': v:false, 'hl_mode': 'combine', 'priority': 5000})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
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
call setline(1, ['  indented line'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 14, {'virt_text': [['XY']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'hl_mode': 'combine'})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set list
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text ünï with wide', 'alpha beta', 'aaaaaaaaaaaaaaaaaaaa'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 18, {'virt_text': [['abc']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 2, 7, {'virt_text': [[' ', 'Visual'], ['ZZZZZZ', 'Search']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'combine', 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 1, 9, {'virt_text': [['日本', 'Visual'], ['→→', 'NonText']], 'virt_text_win_col': 22, 'strict': v:false, 'hl_group': 'Comment', 'end_col': 9})
let g:r = []
normal! gg0
call cursor(3, 9)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'tab	here	x', 'alpha beta', 'aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 25, {'virt_text': [['', 'Comment']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace', 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_text': [['a\tb'], ['·', ['Directory', 'Directory']], ['x', 'Comment']], 'virt_text_win_col': 22, 'strict': v:false, 'hl_mode': 'replace'})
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
call setline(1, ['cccccccccccccccccc', 'dddddddddddddddddddddddddddddddddddddddd', 'tab	here	x'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 28, {'virt_text': [['', ['Visual', 'NonText']], ['abc'], ['long text here']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace', 'hl_group': 'Search', 'end_col': 32})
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
call setline(1, ['  indented line', 'aaaaaaaaaaaaaaaaaaaa', 'cccccccccccccccccc'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 10, {'virt_text': [['→→', 'Visual'], ['ZZZZZZ', 12], ['·', 'Error']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace', 'hl_group': 'Directory', 'end_col': 17})
call nvim_buf_set_extmark(0, ns, 1, 16, {'virt_text': [['XY', ['Error', 'NonText']]], 'virt_text_pos': 'eol', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'priority': 4096})
let g:r = []
normal! gg0
call cursor(3, 3)
call add(g:r, Where())
call cursor(2, 20)
call add(g:r, Where())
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
call setline(1, ['tab	here	x'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 10, {'virt_text': [['XY', 'NonText']], 'virt_text_pos': 'right_align', 'strict': v:false, 'virt_text_repeat_linebreak': v:true})
call nvim_buf_set_extmark(0, ns, 0, 9, {'virt_text': [['→→'], ['', 'Visual']], 'virt_text_pos': 'eol_right_align', 'strict': v:false, 'priority': 10})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 3)
call add(g:r, Where())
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 14, {'virt_text': [[' ', 'Error'], ['日本', 12]], 'virt_text_pos': 'right_align', 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 0, 38, {'virt_text': [['long text here', 'Visual'], ['long text here']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 41, {'virt_text': [['é'], ['→→']], 'virt_text_pos': 'right_align', 'strict': v:false, 'virt_text_repeat_linebreak': v:true})
call nvim_buf_set_extmark(0, ns, 0, 31, {'virt_text': [['x', 'Directory'], ['é']], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_group': 'Directory', 'end_col': 31})
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(1, 9)
call add(g:r, Where())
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd', '', 'x'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_text': [['', 'Comment'], ['日本', 6]], 'virt_text_pos': 'eol_right_align', 'strict': v:false})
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
call setline(1, ['日本語 text ünï with wide', '  indented line', 'x'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_text': [[' ', 'Error'], ['XY', 'Directory'], ['日本', ['Directory', 'Todo']]], 'virt_text_win_col': 4, 'strict': v:false, 'virt_text_repeat_linebreak': v:true, 'priority': 4096})
let g:r = []
normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
set nu
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 13, {'virt_text': [['abc', 'Visual']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_repeat_linebreak': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['', 'Search'], ['long text here', 'NonText']], 'virt_text_win_col': 24, 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 8, {'virt_text': [['a\tb', ['Visual', 'NonText']], ['ZZZZZZ', 'Visual']], 'virt_text_pos': 'eol_right_align', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 7, {'virt_text': [[''], ['日本', 'Directory'], ['XY', 'Comment']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_mode': 'replace'})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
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
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 1, {'virt_text': [['日本', ['Error', 'Comment']], ['ZZZZZZ', 'Visual']], 'virt_text_pos': 'eol', 'strict': v:false, 'hl_group': 'Error', 'end_col': 1})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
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
call setline(1, ['alpha beta', 'bbbbbbbbbbbbbbbbbbb', 'cccccccccccccccccc', '  indented line'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 3, 5, {'virt_text': [['→→']], 'virt_text_pos': 'eol', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 18, {'virt_text': [['abc', ['NonText', 'Visual']], [' ', 'NonText']], 'virt_text_pos': 'eol', 'strict': v:false, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['abc'], ['é']], 'virt_text_pos': 'right_align', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['日本', ['Error', 'Search']]], 'virt_text_pos': 'eol', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 9)
call add(g:r, Where())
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
call setline(1, ['日本語 text ünï with wide chars 日本 again', 'alpha beta gamma delta epsilon zeta eta theta iota', 'short'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 4, {'virt_text': [['·']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 2, 4, {'virt_text': [['→→', 'Error']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 2, 2, {'virt_text': [['long text here', 'Search']], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_mode': 'combine'})
call cursor(2, 41)
normal! zs
let g:d = Win()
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
call setline(1, ['日本語 text ünï with wide chars 日本 again', 'alpha beta gamma delta epsilon zeta eta theta iota'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['', 'NonText'], ['日本', ['Comment', 'Error']]], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 0, 25, {'virt_text': [['→→', 'Visual'], ['a\tb', 'Error']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 0, 43, {'virt_text': [[' ']], 'virt_text_pos': 'overlay', 'strict': v:false})
call cursor(1, 22)
normal! zs
let g:d = Win()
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd', 'tab	here	x	more	tabs'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 3, {'virt_text': [['x'], [' ']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 18, {'virt_text': [['a\tb', 'NonText'], ['a\tb', 'NonText']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 0, 40, {'virt_text': [['abc', 'Visual'], ['', 'NonText']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call cursor(2, 41)
normal! zs
let g:d = Win()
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
call setline(1, ['日本語 text ünï with wide chars 日本 again'])
vsplit
vertical resize 16
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 13, {'virt_text': [['long text here', ['NonText', 'Comment']], ['é', 'Search']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 0, 18, {'virt_text': [['x', 4]], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 17, {'virt_text': [['a\tb']], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_mode': 'combine'})
call cursor(1, 3)
normal! ze
let g:d = Win()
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta iota', '日本語 text ünï with wide chars 日本 again'])
vsplit
vertical resize 16
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 9, {'virt_text': [['long text here', 'Directory']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 48, {'virt_text': [['long text here', 4], ['x', 'Search']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true, 'hl_mode': 'combine'})
call cursor(1, 43)
normal! ze
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set smoothscroll
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta iota', 'short', 'tab	here	x	more	tabs'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 1, {'virt_text': [['XY']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 2, 8, {'virt_text': [['XY', 'Visual'], ['a\tb', ['Visual', 'NonText']]], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_text': [['long text here', 'Error'], ['a\tb']], 'virt_text_pos': 'overlay', 'strict': v:false})
normal! gg0
execute "normal! 2\<C-E>"
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set smoothscroll
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x	more	tabs'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['x', 'NonText']], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['abc', 'Search'], [' ']], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_mode': 'combine'})
normal! gg0
execute "normal! 2\<C-E>"
let g:d = Win()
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd', 'short'])
vsplit
vertical resize 16
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 15, {'virt_text': [[' ', 'Comment'], [' ', ['NonText', 'Error']]], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 24, {'virt_text': [['', 'NonText']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['→→', 'Directory'], ['abc', 1]], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call cursor(2, 4)
normal! zs
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set smoothscroll
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['short', 'tab	here	x	more	tabs', 'dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['→→'], ['→→', 'Directory']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 1, 18, {'virt_text': [[' '], ['XY', 'Search']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true, 'hl_mode': 'combine'})
normal! gg0
execute "normal! 1\<C-E>"
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set nu
set smoothscroll
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text ünï with wide chars 日本 again', 'tab	here	x	more	tabs', 'alpha beta gamma delta epsilon zeta eta theta iota'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 5, {'virt_text': [['XY']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 1, 7, {'virt_text': [['→→', 'Search'], ['é']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
normal! gg0
execute "normal! 1\<C-E>"
let g:d = Win()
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
call setline(1, ['tab	here	x	more	tabs'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 9, {'virt_text': [[' '], ['x', 'NonText']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 0, 8, {'virt_text': [['→→']], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_mode': 'combine'})
call cursor(1, 37)
normal! ze
let g:d = Win()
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
call setline(1, ['short', 'dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['ZZZZZZ', 'Directory'], [' ', 3]], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['XY', 'NonText']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true, 'hl_mode': 'combine'})
call cursor(2, 11)
normal! ze
let g:d = Win()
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
call setline(1, ['short', 'dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [[' ', ['Visual', 'Comment']]], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [['ZZZZZZ', 11]], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 1, 45, {'virt_text': [['', 'Error']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['long text here', 3]], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call cursor(2, 40)
normal! ze
let g:d = Win()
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
call setline(1, ['日本語 text ünï with wide chars 日本 again', 'short'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 33, {'virt_text': [['long text here', 'Search'], ['·']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 1, 4, {'virt_text': [['→→']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 1, 4, {'virt_text': [['XY', 2], ['x', 3]], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call cursor(2, 45)
normal! 3zl
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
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
call setline(1, ['日本語 text ünï with wide chars 日本 again', 'alpha beta gamma delta epsilon zeta eta theta iota', 'dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 16
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 3, {'virt_text': [['ZZZZZZ', ['Search', 'Error']]], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 55, {'virt_text': [['abc', 'NonText']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 2, 57, {'virt_text': [[' ', 4]], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 2, 50, {'virt_text': [['ZZZZZZ', 'Todo'], [' ', 'Search']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call cursor(3, 41)
normal! zs
let g:d = Win()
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 49, {'virt_text': [['abc', 'Comment']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 0, 33, {'virt_text': [['·']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 56, {'virt_text': [['日本']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 54, {'virt_text': [['→→', 'NonText']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true, 'hl_mode': 'combine'})
call cursor(1, 21)
normal! zs
let g:d = Win()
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta iota', 'tab	here	x	more	tabs', 'dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 17, {'virt_text': [['long text here', 'NonText'], ['', 'Error']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 1, 12, {'virt_text': [['→→', 5]], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 2, 16, {'virt_text': [['long text here', 'Todo']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true, 'hl_mode': 'combine'})
call cursor(3, 19)
normal! ze
let g:d = Win()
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 55, {'virt_text': [[''], ['ZZZZZZ', ['Search', 'Directory']]], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 44, {'virt_text': [['→→', 'Directory']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 35, {'virt_text': [['', ['NonText', 'NonText']]], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 0, 38, {'virt_text': [['x', 'NonText'], ['ZZZZZZ']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call cursor(1, 1)
normal! zs
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta iota', 'tab	here	x	more	tabs'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 40, {'virt_text': [['XY']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 1, 2, {'virt_text': [['ZZZZZZ', 'Search'], ['long text here', 'Comment']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 2, {'virt_text': [['long text here', 'NonText'], ['abc']], 'virt_text_pos': 'overlay', 'strict': v:false})
call cursor(2, 48)
normal! zh
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set nu
set list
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta iota', 'tab	here	x	more	tabs'])
vsplit
vertical resize 16
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 34, {'virt_text': [['', 'Error'], ['abc', 'Visual']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['x', 'Error'], ['x', 'Directory']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true, 'hl_mode': 'combine'})
call cursor(2, 8)
normal! ze
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta iota'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 14, {'virt_text': [['', 4]], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 46, {'virt_text': [['ZZZZZZ', 'Comment'], ['XY']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call cursor(1, 33)
normal! 3zl
let g:d = Win()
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
call setline(1, ['日本語 text ünï with wide chars 日本 again'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 14, {'virt_text': [['é', 2], ['XY', 'NonText']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 0, 49, {'virt_text': [['long text here']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['日本', 'Search'], ['long text here']], 'virt_text_pos': 'overlay', 'strict': v:false})
call cursor(1, 17)
normal! zh
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set nu
set smoothscroll
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta iota'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 45, {'virt_text': [['XY', ['Comment', 'Directory']], ['XY', 'Directory']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 34, {'virt_text': [['a\tb'], ['x']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 50, {'virt_text': [['XY', 'Error']], 'virt_text_pos': 'overlay', 'strict': v:false})
normal! gg0
execute "normal! 1\<C-E>"
let g:d = Win()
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd', 'tab	here	x	more	tabs', '日本語 text ünï with wide chars 日本 again'])
vsplit
vertical resize 16
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 52, {'virt_text': [['é', 'Comment']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true, 'hl_mode': 'combine'})
call cursor(3, 3)
normal! 3zl
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set smoothscroll
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x	more	tabs', 'alpha beta gamma delta epsilon zeta eta theta iota'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 8, {'virt_text': [['→→', 4]], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['']], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 9, {'virt_text': [['·', 'NonText'], ['日本']], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 1, 33, {'virt_text': [['abc', 'Directory'], ['XY', 'Search']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
normal! gg0
execute "normal! 2\<C-E>"
let g:d = Win()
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
call setline(1, ['short'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['→→', 'Visual'], ['', 'Search']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['é', 'Directory'], ['ZZZZZZ']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true, 'hl_mode': 'combine'})
call cursor(1, 29)
normal! zh
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set smoothscroll
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x	more	tabs'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['ZZZZZZ', 'NonText'], [' ', 'Comment']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 20, {'virt_text': [['a\tb', 'Search']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
normal! gg0
execute "normal! 3\<C-E>"
let g:d = Win()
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
call setline(1, ['short'])
vsplit
vertical resize 16
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [['', 'Search']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call cursor(1, 23)
normal! zs
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set smoothscroll
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text ünï with wide chars 日本 again'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['long text here', 'Error']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 0, 47, {'virt_text': [['ZZZZZZ']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
normal! gg0
execute "normal! 1\<C-E>"
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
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
call setline(1, ['short', 'tab	here	x	more	tabs'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['', 'Search'], ['日本']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['x', 'NonText'], ['x', 'Comment']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 1, 7, {'virt_text': [['XY', 12]], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 1, 11, {'virt_text': [['abc', 'Visual']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call cursor(1, 15)
normal! ze
let g:d = Win()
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
call setline(1, ['short', '日本語 text ünï with wide chars 日本 again'])
vsplit
vertical resize 16
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['日本', 'NonText'], ['long text here', 0]], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['a\tb', ['Error', 'NonText']], [' ', ['Todo', 'Visual']]], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['·', 'Comment'], [' ', 'NonText']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['']], 'virt_text_pos': 'overlay', 'strict': v:false})
call cursor(1, 45)
normal! zs
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set nu
set smoothscroll
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta iota'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 32, {'virt_text': [[' '], ['·']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 40, {'virt_text': [['é', 'Todo'], ['→→', 'Directory']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
normal! gg0
execute "normal! 1\<C-E>"
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set smoothscroll
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd', 'tab	here	x	more	tabs'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 17, {'virt_text': [['é', 'Todo'], ['']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
normal! gg0
execute "normal! 2\<C-E>"
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set smoothscroll
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 36, {'virt_text': [['é', 11]], 'virt_text_pos': 'overlay', 'strict': v:false})
normal! gg0
execute "normal! 1\<C-E>"
let g:d = Win()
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 39, {'virt_text': [[' ', 'Search']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 50, {'virt_text': [['long text here'], ['→→']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 31, {'virt_text': [['ZZZZZZ'], ['a\tb', ['NonText', 'Comment']]], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call cursor(1, 6)
normal! ze
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set smoothscroll
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x	more	tabs', 'dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd', 'alpha beta gamma delta epsilon zeta eta theta iota'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 53, {'virt_text': [['é']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 1, 60, {'virt_text': [['·', ['Search', 'Comment']]], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
normal! gg0
execute "normal! 2\<C-E>"
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set nu
set smoothscroll
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['short', '日本語 text ünï with wide chars 日本 again'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['a\tb']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['ZZZZZZ', 'Comment']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [['→→']], 'virt_text_pos': 'overlay', 'strict': v:false})
normal! gg0
execute "normal! 3\<C-E>"
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set nu
set smoothscroll
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta iota', 'dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd', '日本語 text ünï with wide chars 日本 again'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 43, {'virt_text': [['XY']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
normal! gg0
execute "normal! 3\<C-E>"
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set smoothscroll
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta iota', '日本語 text ünï with wide chars 日本 again'])
vsplit
vertical resize 16
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 17, {'virt_text': [['x', 'Error'], ['abc', 'Error']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 47, {'virt_text': [['long text here', 'Directory']], 'virt_text_pos': 'overlay', 'strict': v:false})
normal! gg0
execute "normal! 2\<C-E>"
let g:d = Win()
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
call setline(1, ['日本語 text ünï with wide chars 日本 again', 'alpha beta gamma delta epsilon zeta eta theta iota', 'tab	here	x	more	tabs'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 43, {'virt_text': [['abc', 'Directory'], ['é', ['Search', 'Directory']]], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call cursor(2, 8)
normal! 3zl
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set smoothscroll
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['short', 'tab	here	x	more	tabs', 'dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['é', 'Directory']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 2, 10, {'virt_text': [['é', 2], ['ZZZZZZ', ['Visual', 'Comment']]], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['XY', 'Directory']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 2, 23, {'virt_text': [['·', 'Search'], ['日本', 'Search']], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_mode': 'combine'})
normal! gg0
execute "normal! 3\<C-E>"
let g:d = Win()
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
call setline(1, ['tab	here	x	more	tabs', 'alpha beta gamma delta epsilon zeta eta theta iota'])
vsplit
vertical resize 16
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 37, {'virt_text': [['abc', 'Search'], ['abc', 'Visual']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 0, 18, {'virt_text': [['long text here']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 0, 16, {'virt_text': [['→→']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call cursor(1, 41)
normal! zs
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set smoothscroll
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['short'])
vsplit
vertical resize 16
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [['XY', 3], ['a\tb']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
normal! gg0
execute "normal! 1\<C-E>"
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set smoothscroll
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd', 'short', '日本語 text ünï with wide chars 日本 again'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 50, {'virt_text': [['long text here'], [' ', 'Search']], 'virt_text_pos': 'overlay', 'strict': v:false})
normal! gg0
execute "normal! 1\<C-E>"
let g:d = Win()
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta iota', 'tab	here	x	more	tabs', '日本語 text ünï with wide chars 日本 again'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 2, {'virt_text': [['', 'Visual']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 1, 6, {'virt_text': [['XY', 'Directory'], ['XY', 'Comment']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call cursor(3, 39)
normal! ze
let g:d = Win()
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd', '日本語 text ünï with wide chars 日本 again'])
vsplit
vertical resize 16
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 10, {'virt_text': [['', ['Todo', 'Search']]], 'virt_text_pos': 'overlay', 'strict': v:false})
call cursor(2, 28)
normal! zs
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set smoothscroll
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [['a\tb', 'Error']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 56, {'virt_text': [['ZZZZZZ', 'NonText'], [' ']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 46, {'virt_text': [['→→', 11]], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
normal! gg0
execute "normal! 2\<C-E>"
let g:d = Win()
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd', '日本語 text ünï with wide chars 日本 again', 'alpha beta gamma delta epsilon zeta eta theta iota'])
vsplit
vertical resize 16
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 15, {'virt_text': [['a\tb', 'Error'], ['日本', 'Visual']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 46, {'virt_text': [['é', 'NonText'], ['']], 'virt_text_pos': 'overlay', 'strict': v:false})
call cursor(1, 41)
normal! 3zl
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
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
call setline(1, ['日本語 text ünï with wide chars 日本 again'])
vsplit
vertical resize 16
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 46, {'virt_text': [['→→', 'Directory'], ['·', ['Error', 'Search']]], 'virt_text_pos': 'overlay', 'strict': v:false})
call cursor(1, 4)
normal! zs
let g:d = Win()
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta iota', 'short'])
vsplit
vertical resize 16
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 5, {'virt_text': [['日本', 'NonText'], ['ZZZZZZ', 'Search']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 36, {'virt_text': [['é', 'Comment']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true, 'hl_mode': 'combine'})
call cursor(1, 1)
normal! zh
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta iota'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 11, {'virt_text': [['é']], 'virt_text_pos': 'overlay', 'strict': v:false})
call cursor(1, 45)
normal! ze
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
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
call setline(1, ['short', '日本語 text ünï with wide chars 日本 again'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['long text here', ['Search', 'NonText']], [' ', 'Search']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 1, 22, {'virt_text': [[' ']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 1, 22, {'virt_text': [['é', 'Comment'], ['XY', 'Search']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['', 'Search']], 'virt_text_pos': 'overlay', 'strict': v:false})
call cursor(2, 13)
normal! zh
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set nu
set smoothscroll
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text ünï with wide chars 日本 again', 'tab	here	x	more	tabs', 'dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 16
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 39, {'virt_text': [['é', 8], ['', 'Directory']], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 47, {'virt_text': [['日本']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 0, 44, {'virt_text': [['x'], ['é', 'NonText']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
normal! gg0
execute "normal! 1\<C-E>"
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set smoothscroll
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta iota', 'short'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 4, {'virt_text': [[' ']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 1, 4, {'virt_text': [[' ', 'Todo']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 0, 29, {'virt_text': [[' ', 'Search']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 4, {'virt_text': [['XY', 'Directory']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
normal! gg0
execute "normal! 2\<C-E>"
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set nu
set list
set smoothscroll
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta iota', 'tab	here	x	more	tabs', 'dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 1, {'virt_text': [['XY', 'Error']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 32, {'virt_text': [['→→'], ['é']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 1, 4, {'virt_text': [['é', 'Error']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 31, {'virt_text': [['·', 2]], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
normal! gg0
execute "normal! 1\<C-E>"
let g:d = Win()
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
call setline(1, ['日本語 text ünï with wide chars 日本 again', 'dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 16
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 5, {'virt_text': [['→→', 'Error'], ['·']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call cursor(1, 31)
normal! zs
let g:d = Win()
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
call setline(1, ['tab	here	x	more	tabs'])
vsplit
vertical resize 16
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 14, {'virt_text': [['abc', 'Directory'], ['ZZZZZZ']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 8, {'virt_text': [['é']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call cursor(1, 44)
normal! zh
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set smoothscroll
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text ünï with wide chars 日本 again'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 35, {'virt_text': [[''], ['XY']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 36, {'virt_text': [['é']], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 17, {'virt_text': [['日本', 'Visual'], ['é']], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 17, {'virt_text': [['·', 'Directory'], ['abc', 1]], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
normal! gg0
execute "normal! 2\<C-E>"
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set smoothscroll
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 41, {'virt_text': [[''], ['XY']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 29, {'virt_text': [['x', ['Comment', 'NonText']], ['x', 'NonText']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 33, {'virt_text': [['é', 'Comment'], ['日本', 'Comment']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true, 'hl_mode': 'combine'})
normal! gg0
execute "normal! 3\<C-E>"
let g:d = Win()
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 21, {'virt_text': [['x'], ['日本', 'Search']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 44, {'virt_text': [[' ', 'Search'], ['a\tb']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 0, 35, {'virt_text': [['→→', 'Search']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call cursor(1, 25)
normal! zs
let g:d = Win()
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 16
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 46, {'virt_text': [['long text here', 12], ['ZZZZZZ', 'NonText']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 21, {'virt_text': [['long text here', 'Visual']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 0, 20, {'virt_text': [['XY', 'NonText'], ['abc', 'Comment']], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 13, {'virt_text': [['→→', 'Comment']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call cursor(1, 19)
normal! ze
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set smoothscroll
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text ünï with wide chars 日本 again'])
vsplit
vertical resize 16
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 21, {'virt_text': [['long text here', 1]], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 29, {'virt_text': [['abc', 'NonText']], 'virt_text_pos': 'overlay', 'strict': v:false})
normal! gg0
execute "normal! 2\<C-E>"
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set nu
set list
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
call setline(1, ['short'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['日本'], ['ZZZZZZ', 'Search']], 'virt_text_pos': 'overlay', 'strict': v:false})
call cursor(1, 24)
normal! ze
let g:d = Win()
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
call setline(1, ['short', 'tab	here	x	more	tabs'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['é', 'Directory']], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 1, 10, {'virt_text': [['XY'], ['x']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 11, {'virt_text': [['long text here', 'Error']], 'virt_text_pos': 'overlay', 'strict': v:false})
call cursor(2, 29)
normal! 3zl
let g:d = Win()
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
call setline(1, ['short', 'alpha beta gamma delta epsilon zeta eta theta iota', 'dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 54, {'virt_text': [['XY', 'NonText']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 1, 41, {'virt_text': [['x', 'Visual'], [' ']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 25, {'virt_text': [['long text here', 'Comment']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 2, 49, {'virt_text': [['long text here', 'NonText'], ['a\tb']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call cursor(3, 35)
normal! zh
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set smoothscroll
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x	more	tabs'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 19, {'virt_text': [['日本'], ['a\tb']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 13, {'virt_text': [['日本']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 19, {'virt_text': [[' '], ['abc']], 'virt_text_pos': 'overlay', 'strict': v:false})
normal! gg0
execute "normal! 3\<C-E>"
let g:d = Win()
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
call setline(1, ['日本語 text ünï with wide chars 日本 again', 'tab	here	x	more	tabs', 'short'])
vsplit
vertical resize 16
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 34, {'virt_text': [['é', 'Error']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 2, 4, {'virt_text': [['long text here', ['Visual', 'Comment']], ['XY']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 1, 17, {'virt_text': [['long text here', 'NonText']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call cursor(2, 31)
normal! ze
let g:d = Win()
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
call setline(1, ['日本語 text ünï with wide chars 日本 again', 'short', 'alpha beta gamma delta epsilon zeta eta theta iota'])
vsplit
vertical resize 16
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 40, {'virt_text': [['a\tb', 6], ['', 'Todo']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 1, 2, {'virt_text': [['abc', 'Visual']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 31, {'virt_text': [['a\tb', 'Visual']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 1, 5, {'virt_text': [['·']], 'virt_text_pos': 'overlay', 'strict': v:false})
call cursor(2, 16)
normal! 3zl
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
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
call setline(1, ['日本語 text ünï with wide chars 日本 again'])
vsplit
vertical resize 16
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 23, {'virt_text': [['abc', 'Directory'], ['long text here']], 'virt_text_pos': 'overlay', 'strict': v:false})
call cursor(1, 30)
normal! zs
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set smoothscroll
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd', '日本語 text ünï with wide chars 日本 again', 'alpha beta gamma delta epsilon zeta eta theta iota'])
vsplit
vertical resize 16
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 9, {'virt_text': [['XY'], ['日本', 'Search']], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 2, 26, {'virt_text': [['long text here', 'Search']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true, 'hl_mode': 'combine'})
normal! gg0
execute "normal! 3\<C-E>"
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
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
call setline(1, ['short', 'alpha beta gamma delta epsilon zeta eta theta iota', '日本語 text ünï with wide chars 日本 again'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['long text here'], ['x', 'Todo']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 1, 32, {'virt_text': [['x'], ['', 'Todo']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 36, {'virt_text': [['日本', 'Error'], ['→→', 'Visual']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call cursor(2, 14)
normal! 3zl
let g:d = Win()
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
call setline(1, ['tab	here	x	more	tabs', 'short'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 10, {'virt_text': [['·', 'Directory']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['x', 1], ['→→', ['Todo', 'Comment']]], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 9, {'virt_text': [['', 3], ['ZZZZZZ', 9]], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call cursor(1, 9)
normal! 3zl
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set smoothscroll
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x	more	tabs'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['é', ['Comment', 'Todo']]], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 8, {'virt_text': [['a\tb', 9]], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 0, 19, {'virt_text': [['日本', 1]], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
normal! gg0
execute "normal! 3\<C-E>"
let g:d = Win()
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
call setline(1, ['short', '日本語 text ünï with wide chars 日本 again'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 9, {'virt_text': [['é'], ['·', 'Error']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 34, {'virt_text': [['x']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 27, {'virt_text': [['·', 'Search']], 'virt_text_pos': 'overlay', 'strict': v:false})
call cursor(2, 42)
normal! ze
let g:d = Win()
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
call setline(1, ['tab	here	x	more	tabs'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['日本'], ['a\tb', 'Error']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call cursor(1, 42)
normal! zh
let g:d = Win()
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd', '日本語 text ünï with wide chars 日本 again', 'short'])
vsplit
vertical resize 16
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 5, {'virt_text': [['abc', 'Search'], ['é', 'Directory']], 'virt_text_pos': 'overlay', 'strict': v:false})
call cursor(3, 2)
normal! ze
let g:d = Win()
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
call setline(1, ['short', 'dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd', '日本語 text ünï with wide chars 日本 again'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 9, {'virt_text': [['', ['Error', 'Todo']]], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 9, {'virt_text': [['ZZZZZZ'], ['日本']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 2, 45, {'virt_text': [[' ', ['Directory', 'Error']]], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 2, 15, {'virt_text': [['日本', ['Visual', 'Comment']], [' ', 'NonText']], 'virt_text_pos': 'overlay', 'strict': v:false})
call cursor(1, 15)
normal! zh
let g:d = Win()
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta iota', 'short'])
vsplit
vertical resize 16
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['long text here', 'Search'], ['é', 'NonText']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 0, 20, {'virt_text': [['→→'], ['x', 'Error']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call cursor(1, 43)
normal! zh
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set smoothscroll
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta iota'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 34, {'virt_text': [['日本', 11], ['x']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 28, {'virt_text': [[' ', 'Comment'], ['abc', 'Error']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 35, {'virt_text': [['long text here']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['日本', 'Search'], ['a\tb', 8]], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true, 'hl_mode': 'combine'})
normal! gg0
execute "normal! 1\<C-E>"
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set smoothscroll
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x	more	tabs', '日本語 text ünï with wide chars 日本 again'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 48, {'virt_text': [['ZZZZZZ', 12]], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
normal! gg0
execute "normal! 2\<C-E>"
let g:d = Win()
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 37, {'virt_text': [['→→'], ['abc']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 0, 55, {'virt_text': [[' ', 'Search'], ['é', 11]], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['XY', 'Error'], ['XY', 0]], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 0, 18, {'virt_text': [['·', ['Search', 'Comment']], ['long text here', 'Search']], 'virt_text_pos': 'overlay', 'strict': v:false})
call cursor(1, 40)
normal! 3zl
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set smoothscroll
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 16
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['ZZZZZZ'], ['日本']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 16, {'virt_text': [['→→', 'Todo']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
normal! gg0
execute "normal! 1\<C-E>"
let g:d = Win()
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 16
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 13, {'virt_text': [['abc', 'NonText']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call cursor(1, 43)
normal! zs
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set smoothscroll
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 16
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 8, {'virt_text': [['日本']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 0, 45, {'virt_text': [['']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 0, 47, {'virt_text': [['ZZZZZZ', ['Visual', 'Todo']], ['x', 'Search']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 24, {'virt_text': [['→→']], 'virt_text_pos': 'overlay', 'strict': v:false})
normal! gg0
execute "normal! 3\<C-E>"
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set nu
set list
set smoothscroll
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text ünï with wide chars 日本 again', 'tab	here	x	more	tabs', 'alpha beta gamma delta epsilon zeta eta theta iota'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 6, {'virt_text': [['é', 'Comment'], ['x', 'Todo']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 1, 9, {'virt_text': [['ZZZZZZ']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 0, 18, {'virt_text': [['abc']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
normal! gg0
execute "normal! 1\<C-E>"
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set nu
set smoothscroll
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x	more	tabs'])
vsplit
vertical resize 16
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 15, {'virt_text': [['XY', 'Error']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 0, 18, {'virt_text': [['long text here', 'Error']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 17, {'virt_text': [['', 'Todo']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [['→→'], ['·', 'Todo']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
normal! gg0
execute "normal! 1\<C-E>"
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set smoothscroll
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x	more	tabs', 'dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd', '日本語 text ünï with wide chars 日本 again'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 25, {'virt_text': [['é', 'Comment']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 2, 44, {'virt_text': [['ZZZZZZ'], [' ', 'Todo']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
normal! gg0
execute "normal! 2\<C-E>"
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set smoothscroll
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['short'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [[' ', 'Directory'], ['日本']], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['x', 'Error']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['XY', ['Search', 'NonText']]], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
normal! gg0
execute "normal! 3\<C-E>"
let g:d = Win()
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 18, {'virt_text': [['日本']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 51, {'virt_text': [['ZZZZZZ', ['NonText', 'Visual']]], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 0, 21, {'virt_text': [['é']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call cursor(1, 26)
normal! zs
let g:d = Win()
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
call setline(1, ['short', 'tab	here	x	more	tabs'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['abc', ['Comment', 'Todo']]], 'virt_text_pos': 'overlay', 'strict': v:false})
call cursor(1, 13)
normal! zs
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set smoothscroll
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text ünï with wide chars 日本 again', 'short'])
vsplit
vertical resize 16
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['→→'], ['x', 'Comment']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['→→']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 1, 3, {'virt_text': [['é']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
normal! gg0
execute "normal! 3\<C-E>"
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set smoothscroll
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['short'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['日本', 'NonText'], ['long text here', 'NonText']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['', 'Directory']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true, 'hl_mode': 'combine'})
normal! gg0
execute "normal! 2\<C-E>"
let g:d = Win()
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
call setline(1, ['tab	here	x	more	tabs', 'alpha beta gamma delta epsilon zeta eta theta iota'])
vsplit
vertical resize 16
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 8, {'virt_text': [['→→', 'Search'], ['日本']], 'virt_text_pos': 'overlay', 'strict': v:false})
call cursor(2, 5)
normal! zs
let g:d = Win()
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta iota', 'short', '日本語 text ünï with wide chars 日本 again'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 47, {'virt_text': [['x', 'Todo']], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_mode': 'combine'})
call cursor(3, 10)
normal! 3zl
let g:d = Win()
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd', 'short', 'alpha beta gamma delta epsilon zeta eta theta iota'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 13, {'virt_text': [[' ', 'Search'], ['·', ['NonText', 'Visual']]], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 0, 49, {'virt_text': [['日本', 4]], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call cursor(2, 2)
normal! 3zl
let g:d = Win()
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
call setline(1, ['tab	here	x	more	tabs'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [['é', ['Visual', 'Directory']], ['abc']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 0, 20, {'virt_text': [['·', 10], [' ', 'Comment']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 0, 17, {'virt_text': [['→→', 'Search']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true, 'hl_mode': 'combine'})
call cursor(1, 19)
normal! 3zl
let g:d = Win()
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd', '日本語 text ünï with wide chars 日本 again', 'short'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 46, {'virt_text': [['日本', 'Error']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 2, 4, {'virt_text': [['']], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_mode': 'combine'})
call cursor(3, 39)
normal! ze
let g:d = Win()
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd', 'short', 'alpha beta gamma delta epsilon zeta eta theta iota'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 3, {'virt_text': [['long text here']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call cursor(1, 27)
normal! 3zl
let g:d = Win()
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
call setline(1, ['short', 'dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd', 'tab	here	x	more	tabs'])
vsplit
vertical resize 16
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['日本']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 2, 1, {'virt_text': [[' ', 'Todo'], ['ZZZZZZ', 'Search']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call cursor(1, 33)
normal! zh
let g:d = Win()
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta iota'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 35, {'virt_text': [['XY', 'Search'], ['XY', 'NonText']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 26, {'virt_text': [['long text here']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 25, {'virt_text': [['a\tb']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 0, 35, {'virt_text': [[' ', 'Error'], ['', 'Visual']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call cursor(1, 7)
normal! zh
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set nu
set smoothscroll
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 59, {'virt_text': [['→→', ['Comment', 'Visual']], ['日本', 'Visual']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 0, 25, {'virt_text': [['ZZZZZZ'], ['', 'Directory']], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 53, {'virt_text': [['XY']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
normal! gg0
execute "normal! 2\<C-E>"
let g:d = Win()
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta iota', 'short'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 1, {'virt_text': [['abc']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['→→']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call cursor(1, 40)
normal! ze
let g:d = Win()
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
call setline(1, ['short', 'dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 24, {'virt_text': [['XY'], ['long text here', 'Search']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 1, 12, {'virt_text': [['·', 3], ['abc', ['Directory', 'Directory']]], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['long text here', 'Todo']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true, 'hl_mode': 'combine'})
call cursor(1, 7)
normal! 3zl
let g:d = Win()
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
call setline(1, ['short'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['x']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [[''], ['XY', 'Comment']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['日本', ['NonText', 'Comment']]], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [[' ', 'Error']], 'virt_text_pos': 'overlay', 'strict': v:false})
call cursor(1, 27)
normal! zs
let g:d = Win()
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
call setline(1, ['tab	here	x	more	tabs', 'alpha beta gamma delta epsilon zeta eta theta iota'])
vsplit
vertical resize 16
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 6, {'virt_text': [['', ['Comment', 'Todo']]], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 1, 20, {'virt_text': [[' ', ['Todo', 'NonText']]], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call cursor(2, 7)
normal! ze
let g:d = Win()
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta iota'])
vsplit
vertical resize 16
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 30, {'virt_text': [['a\tb', 'Search']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 0, 41, {'virt_text': [[' ', 'NonText'], ['x', ['Todo', 'Directory']]], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call cursor(1, 4)
normal! ze
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set smoothscroll
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['short'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['日本'], ['XY', 'NonText']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['→→', 'Error'], ['a\tb', 'Todo']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['a\tb'], ['abc', 'Comment']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
normal! gg0
execute "normal! 1\<C-E>"
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set smoothscroll
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text ünï with wide chars 日本 again', 'dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd', 'short'])
vsplit
vertical resize 16
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 50, {'virt_text': [['日本', 9]], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 1, 28, {'virt_text': [['x']], 'virt_text_pos': 'overlay', 'strict': v:false})
normal! gg0
execute "normal! 2\<C-E>"
let g:d = Win()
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
call setline(1, ['short', 'tab	here	x	more	tabs'])
vsplit
vertical resize 16
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 16, {'virt_text': [['ZZZZZZ', ['NonText', 'NonText']], ['XY', 'Search']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['日本', 'NonText']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [[' '], ['abc', 'Comment']], 'virt_text_pos': 'overlay', 'strict': v:false})
call cursor(1, 24)
normal! zh
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set smoothscroll
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta iota', '日本語 text ünï with wide chars 日本 again', 'short'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 2, {'virt_text': [['é']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 1, 13, {'virt_text': [['', ['Visual', 'Search']]], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 1, 29, {'virt_text': [['']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true, 'hl_mode': 'combine'})
normal! gg0
execute "normal! 2\<C-E>"
let g:d = Win()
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd', 'tab	here	x	more	tabs'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 16, {'virt_text': [['ZZZZZZ'], ['→→']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 24, {'virt_text': [['a\tb', 'Visual'], ['long text here', 'Directory']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 1, 8, {'virt_text': [['', 'Error']], 'virt_text_pos': 'overlay', 'strict': v:false})
call cursor(1, 48)
normal! zs
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set nu
set list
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
call setline(1, ['tab	here	x	more	tabs', 'short', '日本語 text ünï with wide chars 日本 again'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 25, {'virt_text': [['abc'], ['']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 1, 4, {'virt_text': [['ZZZZZZ'], [' ', 'Visual']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [[' ', 1], ['→→']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call cursor(2, 22)
normal! 3zl
let g:d = Win()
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
call setline(1, ['日本語 text ünï with wide chars 日本 again'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 34, {'virt_text': [['é', ['Search', 'Directory']], ['a\tb', 'Visual']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call cursor(1, 4)
normal! ze
let g:d = Win()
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
call setline(1, ['日本語 text ünï with wide chars 日本 again', 'alpha beta gamma delta epsilon zeta eta theta iota', 'short'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_text': [['x', 'Search']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call cursor(1, 27)
normal! 3zl
let g:d = Win()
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
call setline(1, ['short'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['abc'], ['ZZZZZZ']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call cursor(1, 32)
normal! 3zl
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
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
call setline(1, ['tab	here	x	more	tabs', 'dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd', 'short'])
vsplit
vertical resize 16
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 19, {'virt_text': [['ZZZZZZ', 10], ['é']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 0, 20, {'virt_text': [['', ['Search', 'NonText']], ['é', 'Comment']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true, 'hl_mode': 'combine'})
call cursor(3, 31)
normal! zs
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set smoothscroll
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x	more	tabs', '日本語 text ünï with wide chars 日本 again', 'alpha beta gamma delta epsilon zeta eta theta iota'])
vsplit
vertical resize 16
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 19, {'virt_text': [['日本', 'Search']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call nvim_buf_set_extmark(0, ns, 2, 24, {'virt_text': [['x'], ['→→']], 'virt_text_pos': 'overlay', 'strict': v:false, 'hl_mode': 'combine'})
normal! gg0
execute "normal! 2\<C-E>"
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set smoothscroll
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x	more	tabs', '日本語 text ünï with wide chars 日本 again'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 15, {'virt_text': [['→→', 'Error'], ['a\tb', 'NonText']], 'virt_text_pos': 'overlay', 'strict': v:false})
normal! gg0
execute "normal! 3\<C-E>"
let g:d = Win()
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
call setline(1, ['short'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['XY', 'Comment']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['·']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true})
call cursor(1, 35)
normal! 3zl
let g:d = Win()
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 30, {'virt_text': [['→→', 'Todo']], 'virt_text_pos': 'overlay', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 21, {'virt_text': [['long text here']], 'virt_text_pos': 'overlay', 'strict': v:false, 'virt_text_hide': v:true, 'hl_mode': 'combine'})
call cursor(1, 11)
normal! 3zl
let g:d = Win()
echo g:d
