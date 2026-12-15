function! Dump() abort
  redraw
  let i = complete_info(['mode', 'selected', 'items', 'pum_visible', 'preinserted_text'])
  let row = ''
  for k in range(1, &columns)
    let row .= screenstring(&lines, k)
  endfor
  call add(g:all, [mode(1), i.mode, i.selected, map(copy(i.items), 'v:val.word'), i.pum_visible, i.preinserted_text, getline('.'), col('.'), substitute(row, ' *$', '', '')])
endfunction
