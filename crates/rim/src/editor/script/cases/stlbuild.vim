call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
2,5fold
3,4fold
normal! zR
normal! 12G3|
call S('%V', {})
call S('%!1', {'maxwidth': 10, 'fillchar': '5'})
call S('%-.', {'maxwidth': 40, 'fillchar': 'é'})
call S('%C%s%=%l ', {'maxwidth': 3, 'fillchar': '='})
call G(10, '%5.2(abc%)', {'use_winbar': 1})
call S('%{[1]}', {'maxwidth': 5})
call G(10, '%.2f', {'maxwidth': 3, 'fillchar': '='})
call G(3, '%{[1]}', {'maxwidth': 5})
call G(3, '%=%C%=%s%=', {'maxwidth': 40, 'fillchar': 'é'})
call G(39, '%=', {'maxwidth': 5})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set rnu
2,5fold
3,4fold
call G(3, '%99n', {'maxwidth': 20, 'fillchar': '-'})
call G(39, '%1*x%2*y%0*z', {'maxwidth': 20, 'fillchar': '-'})
call G(1, '%{1/0}', {'maxwidth': 1})
call S('%{g:actual_curwin}', {'maxwidth': 40, 'fillchar': 'é'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set rnu
call S('%99n', {'maxwidth': 5})
call S('%{''é''}%f', {'maxwidth': 1})
call S('%{v:lnum}', {'maxwidth': 3, 'fillchar': '='})
call S('%5.2(abc%)', {'use_winbar': 1})
call S('%{''a''}', {'maxwidth': 10, 'fillchar': '5'})
call S('%(a%=b%)', {'maxwidth': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(39, '%{g:actual_curbuf}', {'maxwidth': 40, 'fillchar': 'é'})
call S('%{&ft}', {'maxwidth': 10, 'fillchar': '5'})
call S('%W', {'maxwidth': 1})
call S('%{1+1}', {'use_tabline': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! x
call G(2, '%Y', {'maxwidth': 5})
call G(39, '%%%f', {'maxwidth': 5})
call S('%20(a%=b%)', {'use_tabline': 1})
call G(10, '%{%''%1*''%}', {'use_winbar': 1})
call S('%N', {'use_tabline': 1})
call G(2, '%-5.3(abcdefghij%)', {'use_winbar': 1})
call S('%-', {'maxwidth': 3, 'fillchar': '='})
call S('%(', {'maxwidth': 20})
call S('%-10f|', {'maxwidth': 5})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set fdc=auto:3 scl=auto:3 rnu
4,8fold
5,6fold
call S('%T', {'use_tabline': 1})
call G(5, '%@f@x%T', {'maxwidth': 3, 'fillchar': '='})
call S('%{&nu}', {'use_tabline': 1})
call S('abc%<def', {'use_tabline': 1})
call S('%(', {'use_winbar': 1})
call S('%{g:actual_curwin}', {'use_tabline': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set fdc=3 scl=yes:2 nu cul
2,5fold
3,4fold
sign define a text=A
sign place 1 line=3 name=a buffer=1
normal! x
call S('%{{}}', {'maxwidth': 10, 'fillchar': '5'})
call G(39, '%{g:actual_curbuf}', {'use_winbar': 1})
call G(3, '%{%x}', {'maxwidth': 20})
call G(1, '%05n', {})
call G(10, '%5(ab%)', {})
call S('%{fnamemodify(bufname(), '':t'')}', {'maxwidth': 40, 'fillchar': 'é'})
call G(1, '%1*%(%0*%)', {'use_tabline': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%p', {'maxwidth': 10, 'fillchar': '5'})
call S('%%%f', {'maxwidth': 1})
call S('abc%<def', {'maxwidth': 20, 'fillchar': '-'})
call G(2, '%H', {'maxwidth': 20})
call S('%{v:lnum}', {'maxwidth': 40, 'fillchar': 'é'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set ft=lua
2,5fold
3,4fold
call G(5, '%f', {})
call G(39, '%(', {'maxwidth': 5})
call G(1, '%.2f', {'maxwidth': 20})
call G(3, '%{%''%%f''%}', {'maxwidth': 10, 'fillchar': '5'})
call S('%{"\x01"}', {'use_tabline': 1})
call G(2, '%C%s%=%l ', {'maxwidth': 20})
call S('%{"\x01"}', {'use_tabline': 1})
call G(5, '%=', {'use_tabline': 1})
call S('%z', {'maxwidth': 10, 'fillchar': '5'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nu fdc=2 scl=yes:2
call S('%H', {})
call S('%-3.1f|', {'maxwidth': 3, 'fillchar': '='})
call S('abc%<def', {'use_winbar': 1})
call G(2, '%w', {})
call G(10, '%-5.3(abcdefghij%)', {'maxwidth': 10, 'fillchar': '5'})
call G(3, '%-', {})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
2,5fold
call G(3, '%5', {'maxwidth': 20, 'fillchar': '-'})
call S('%6(éé%)', {'maxwidth': 5})
call S('%{''%f''}', {'maxwidth': 5})
call G(39, '%{''a''}', {'use_tabline': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(1, '%(%C%)', {'maxwidth': 40, 'fillchar': 'é'})
call G(2, '%5(ab%)', {'maxwidth': 1})
call G(5, '%n', {'maxwidth': 20})
call G(39, '%{%x}', {'maxwidth': 20, 'fillchar': '-'})
call S('%-5n|', {'maxwidth': 20})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(1, '%O', {'maxwidth': 20, 'fillchar': '-'})
call S('%{%}', {'maxwidth': 10, 'fillchar': '5'})
call G(10, '%-.', {'maxwidth': 40, 'fillchar': 'é'})
call S('%=', {})
call G(2, '%0f', {'maxwidth': 1})
call G(39, '%z', {'maxwidth': 20, 'fillchar': '-'})
call G(2, '%w', {'maxwidth': 3, 'fillchar': '='})
call S('%{%''%%{1}''%}', {'maxwidth': 20})
call S('%C%#Error#%s%#Search#%l', {})
call S('%-.', {})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set ro
2,5fold
3,4fold
call S('%w', {'maxwidth': 10, 'fillchar': '5'})
call G(2, '%10f|', {'maxwidth': 20, 'fillchar': '-'})
call G(3, '%-.', {'maxwidth': 10, 'fillchar': '5'})
call S('%=%C%=%s%=', {'use_tabline': 1})
call S('%5n|', {})
call S('%!1', {'use_tabline': 1})
call S('%{fnamemodify(bufname(), '':t'')}', {'maxwidth': 20})
call G(39, 'x%#Normal#%{''''}%#Error#', {})
call G(3, '%)', {'use_winbar': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! 12G$
call G(2, '%5.2(abc%)', {'maxwidth': 1})
call S('%P', {'maxwidth': 10, 'fillchar': '5'})
call G(1, '%0f', {'maxwidth': 40, 'fillchar': 'é'})
call G(3, '%.1n', {'maxwidth': 10, 'fillchar': '5'})
call S('%H', {'maxwidth': 5})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('x%#Normal#%{''''}%#Error#', {'maxwidth': 40, 'fillchar': 'é'})
call S('%{%''%1*''%}', {})
call S('%s%l', {})
call S('%1*x%2*y%0*z', {})
call G(10, '%V', {'maxwidth': 5})
call S('%p', {'maxwidth': 20, 'fillchar': '-'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set ro
call G(5, '%c', {'use_winbar': 1})
call G(5, '%-5n|', {'maxwidth': 1})
call S('%(%#Error#%)', {'maxwidth': 3, 'fillchar': '='})
call S('%B', {})
call G(10, 'a%=b', {'maxwidth': 5})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%C', {'maxwidth': 1})
call S('%{%''%f''%}', {'maxwidth': 10, 'fillchar': '5'})
call G(10, '%1*x%2*y%0*z', {'maxwidth': 1})
call S('%%%f', {'use_tabline': 1})
call S('%{g:actual_curbuf}', {'use_winbar': 1})
call G(1, 'x%#Normal#%{''''}%#Error#', {'use_tabline': 1})
call S('%r', {'use_winbar': 1})
call S('%{''a''}', {'maxwidth': 3, 'fillchar': '='})
call S('%-3.1f|', {'maxwidth': 40, 'fillchar': 'é'})
call S('%{%', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! x
call G(1, '%{', {'maxwidth': 20, 'fillchar': '-'})
call S('%-5(ab%)', {'use_winbar': 1})
call G(1, '%.', {'maxwidth': 20})
call G(5, '%@f@x%T', {'maxwidth': 1})
call G(3, 'x%#Normal#%{''''}%#Error#', {'maxwidth': 40, 'fillchar': 'é'})
call S('%#Foo bar#x', {'maxwidth': 10, 'fillchar': '5'})
call S('%p', {'maxwidth': 5})
call G(10, '%-3C|%3s|', {'maxwidth': 5})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
sign define a text=A texthl=Todo numhl=Search culhl=Error
sign define b text=BB
sign place 1 line=2 name=a buffer=1
sign place 2 line=3 name=b buffer=1
sign place 3 line=3 name=a buffer=1
set et
normal! 4G
call S('%{fnamemodify(bufname(), '':t'')}', {'maxwidth': 5})
call S('%{%''%1*''%}', {'maxwidth': 5})
call G(2, '%r', {'maxwidth': 20})
call S('%%', {'maxwidth': 20})
call G(5, '%{1+1}', {'use_tabline': 1})
call G(2, '%{&ft}', {'maxwidth': 5})
call G(39, 'a%=b%=c', {'maxwidth': 20, 'fillchar': '-'})
call G(1, '%{}', {'maxwidth': 40, 'fillchar': 'é'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%{''é''}%f', {})
call S('%{winnr()}', {'use_tabline': 1})
call G(1, '%s', {'maxwidth': 3, 'fillchar': '='})
call S('%y', {'maxwidth': 10, 'fillchar': '5'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nu fdc=2 scl=yes:2
sign define a text=A texthl=Todo numhl=Search culhl=Error
sign define b text=BB
sign place 1 line=2 name=a buffer=1
sign place 2 line=3 name=b buffer=1
sign place 3 line=3 name=a buffer=1
call S('%.', {'maxwidth': 20})
call G(1, '%-.', {'use_tabline': 1})
call S('%-10f|', {'maxwidth': 20})
call S('a%=b', {'maxwidth': 40, 'fillchar': 'é'})
call G(5, '%1*%(%0*%)', {'maxwidth': 20})
call S('%V', {'maxwidth': 5})
call G(2, '%q', {'maxwidth': 20, 'fillchar': '-'})
call S('%=', {'maxwidth': 40, 'fillchar': 'é'})
call S('%10f|', {'maxwidth': 40, 'fillchar': 'é'})
call S('%{{}}', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
2,5fold
set et
normal! 4G
call G(10, '%c', {'maxwidth': 10, 'fillchar': '5'})
call G(3, '%{''é''}%f', {'use_tabline': 1})
call S('%{%''%%{1}''%}', {})
call G(2, '%-3.1f|', {'maxwidth': 20, 'fillchar': '-'})
call S('%{%''%f''%}', {'maxwidth': 3, 'fillchar': '='})
call G(3, '%)', {'maxwidth': 3, 'fillchar': '='})
call G(1, '%(%)', {'maxwidth': 20})
call G(3, '%-5.3(abcdefghij%)', {'maxwidth': 40, 'fillchar': 'é'})
call G(2, '%5(ab%)', {'use_tabline': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set scl=number nu
call S('%{&ft}', {'maxwidth': 40, 'fillchar': 'é'})
call G(1, '%)', {'maxwidth': 5})
call S('%.1n', {'maxwidth': 10, 'fillchar': '5'})
call S('%=', {'maxwidth': 3, 'fillchar': '='})
call G(10, '%C%#Error#%s%#Search#%l', {'use_tabline': 1})
call S('%#Foo bar#x', {'maxwidth': 1})
call S('%p', {'maxwidth': 40, 'fillchar': 'é'})
call S('%N', {'maxwidth': 40, 'fillchar': 'é'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! 5G
split
wincmd w
call S('%1*%(%0*%)', {'maxwidth': 3, 'fillchar': '='})
call G(10, '%T', {'maxwidth': 40, 'fillchar': 'é'})
call G(1, '%C%#Error#%s%#Search#%l', {'maxwidth': 5})
call G(2, '%=', {'use_winbar': 1})
call S('%{[1]}', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%z', {'maxwidth': 3, 'fillchar': '='})
call G(39, '%q', {'maxwidth': 10, 'fillchar': '5'})
call S('%(%C%)', {'maxwidth': 5})
call G(3, '%$Error$x', {'use_tabline': 1})
call G(10, '%L', {})
call S('%10f|', {'use_winbar': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
split
wincmd w
call S('%(a%=b%)', {})
call G(1, '%{%x}', {'maxwidth': 20})
call S('%q', {'maxwidth': 3, 'fillchar': '='})
call G(2, '%{%''%C%s''%}', {'maxwidth': 3, 'fillchar': '='})
call G(2, '%{%''%f''%}', {'maxwidth': 5})
call G(39, '%.3L', {'maxwidth': 40, 'fillchar': 'é'})
call G(5, 'abc%<def', {'maxwidth': 10, 'fillchar': '5'})
call S('%m', {'maxwidth': 10, 'fillchar': '5'})
call G(2, 'x%', {'maxwidth': 20})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
sign define a text=A texthl=Todo numhl=Search culhl=Error
sign define b text=BB
sign place 1 line=2 name=a buffer=1
sign place 2 line=3 name=b buffer=1
sign place 3 line=3 name=a buffer=1
set scl=number nu
call S('%99n', {'maxwidth': 40, 'fillchar': 'é'})
call G(10, '%{', {'maxwidth': 3, 'fillchar': '='})
call G(2, '%-3.1f|', {'maxwidth': 20, 'fillchar': '-'})
call S('%5', {})
call G(39, '%Y', {'maxwidth': 10, 'fillchar': '5'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(5, '%H', {'use_tabline': 1})
call S('%W', {'maxwidth': 3, 'fillchar': '='})
call S('%z', {'maxwidth': 10, 'fillchar': '5'})
call S('%{"a\tb"}', {})
call S('%99n', {'maxwidth': 20})
call S('%99n', {'use_tabline': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nomodifiable
call S('%H', {'maxwidth': 10, 'fillchar': '5'})
call S('%<abcdef', {'maxwidth': 40, 'fillchar': 'é'})
call S('%S', {'use_tabline': 1})
call G(5, '%6(éé%)', {'maxwidth': 5})
call G(39, '%S', {})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set et
normal! 4G
set nu fdc=2 scl=yes:2
call S('%{%''%%f''%}', {'maxwidth': 20})
call G(1, '%(%C%)', {'use_winbar': 1})
call G(2, '%s%l', {'maxwidth': 40, 'fillchar': 'é'})
call S('%{&nu}', {'maxwidth': 1})
call G(3, '%(%#Error#%)', {'maxwidth': 10, 'fillchar': '5'})
call S('%{%''%1*''%}', {'use_winbar': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%R', {'use_winbar': 1})
call S('%$Error$x', {'maxwidth': 40, 'fillchar': 'é'})
call S('%10f|', {'maxwidth': 20, 'fillchar': '-'})
call S('%-3C|%3s|', {})
call S('%f', {'maxwidth': 1})
call S('%m', {'use_tabline': 1})
call S('%w', {'maxwidth': 20})
call G(3, '%5(%C%s%)', {'maxwidth': 20, 'fillchar': '-'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nu
call S('abc%<def', {'maxwidth': 40, 'fillchar': 'é'})
call G(39, '%{{}}', {'maxwidth': 3, 'fillchar': '='})
call S('%-5.3(abcdefghij%)', {'maxwidth': 1})
call S('%5.2(abc%)', {'maxwidth': 20, 'fillchar': '-'})
call G(1, 'x%#Normal#%{''''}%#Error#', {'maxwidth': 1})
call G(1, '%{''%f''}', {'use_winbar': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
2,5fold
3,4fold
normal! zR
set cul nu
call G(2, '%t', {'maxwidth': 10, 'fillchar': '5'})
call G(10, '%T', {'maxwidth': 5})
call G(2, '%#Error#x%#Search#y%*z', {'maxwidth': 40, 'fillchar': 'é'})
call G(1, '%=', {'maxwidth': 20, 'fillchar': '-'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(2, '%(%)', {'maxwidth': 1})
call S('%.3L', {})
call G(2, '%f', {'use_winbar': 1})
call G(10, '%!''%{1}''', {'maxwidth': 20, 'fillchar': '-'})
call G(10, '%.3L', {'maxwidth': 1})
call S('%(%#Error#%)', {'use_tabline': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set ro
set fdc=3 scl=yes:2 nu cul
2,5fold
3,4fold
sign define a text=A
sign place 1 line=3 name=a buffer=1
call S('%!''%{1}''', {'maxwidth': 10, 'fillchar': '5'})
call S('%{1/0}', {'maxwidth': 3, 'fillchar': '='})
call G(5, '%{1/0}', {'use_winbar': 1})
call S('%(%)', {'maxwidth': 20, 'fillchar': '-'})
call S('%5', {'use_winbar': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('x%#Normal#%{''''}%#Error#', {'maxwidth': 40, 'fillchar': 'é'})
call S('%h', {'use_winbar': 1})
call G(2, '%0f', {'use_winbar': 1})
call S('%{v:lnum}', {'maxwidth': 10, 'fillchar': '5'})
call S('%5.2(abc%)', {'maxwidth': 10, 'fillchar': '5'})
call S('%%', {'maxwidth': 1})
call G(5, '%{%''%C%s''%}', {'maxwidth': 20, 'fillchar': '-'})
call G(10, '%{v:lnum}', {})
call G(10, '%o', {})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%y', {'maxwidth': 5})
call G(1, '%{''a''}', {'maxwidth': 3, 'fillchar': '='})
call S('x%#Normal#%{''''}%#Error#', {'maxwidth': 10, 'fillchar': '5'})
call S('%{%', {'maxwidth': 20})
call G(10, '%m', {'maxwidth': 5})
call G(10, '%.3L', {'maxwidth': 40, 'fillchar': 'é'})
call S('%{v:lnum}', {})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set fdc=auto:3 scl=auto:3 rnu
4,8fold
5,6fold
set fdc=auto:3 scl=auto:3 rnu
4,8fold
5,6fold
call G(3, '%S', {})
call G(10, '%{"\x01"}', {'maxwidth': 20, 'fillchar': '-'})
call S('%.', {'use_winbar': 1})
call S('%-5n|', {})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set ro
normal! x
call S('%0f', {'maxwidth': 20, 'fillchar': '-'})
call G(3, '%v', {'maxwidth': 20})
call G(2, '%n', {'maxwidth': 10, 'fillchar': '5'})
call G(10, '%(%C%)', {'maxwidth': 20})
call S('a%=b', {})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
2,5fold
set nu fdc=2 scl=yes:2
call S('a%=b', {'use_winbar': 1})
call S('%-.', {'maxwidth': 20, 'fillchar': '-'})
call S('%99n', {'maxwidth': 10, 'fillchar': '5'})
call S('%2.1(éé%)', {'use_tabline': 1})
call G(2, '%05n', {'maxwidth': 1})
call G(5, '%5(%C%s%)', {'maxwidth': 5})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set et
normal! 4G
set scl=number nu
call S('%{&nu}', {'maxwidth': 1})
call G(2, '%.1n', {'maxwidth': 10, 'fillchar': '5'})
call S('%.1C%.1s', {'maxwidth': 5})
call S('%-5(ab%)', {'maxwidth': 20, 'fillchar': '-'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nu
set ro
call G(1, '%h', {'maxwidth': 20})
call S('%Y', {})
call S('%=', {'maxwidth': 10, 'fillchar': '5'})
call S('%#Error#x%#Search#y%*z', {'maxwidth': 20})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set ft=lua
call S('%!''%{1}''', {'maxwidth': 40, 'fillchar': 'é'})
call S('%{}', {'use_tabline': 1})
call S('%1*%(%0*%)', {'maxwidth': 1})
call G(1, '%{''é''}%f', {'maxwidth': 20, 'fillchar': '-'})
call S('%(%#Error#%)', {'use_winbar': 1})
call S('%{[1]}', {})
call G(10, '%-5n|', {'maxwidth': 10, 'fillchar': '5'})
call G(2, '%)', {'maxwidth': 5})
call G(10, '%{g:actual_curwin}', {'maxwidth': 40, 'fillchar': 'é'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set rnu
call G(3, '%q', {'use_winbar': 1})
call S('a%=b', {'maxwidth': 40, 'fillchar': 'é'})
call G(3, '%99n', {'use_winbar': 1})
call S('%@Cb@%l%T%C', {'maxwidth': 20, 'fillchar': '-'})
call S('%{%''%1*''%}', {})
call S('x%#Normal#%{''''}%#Error#', {'maxwidth': 5})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%T', {'maxwidth': 40, 'fillchar': 'é'})
call S('%-3C|%3s|', {'maxwidth': 20})
call S('%{fnamemodify(bufname(), '':t'')}', {'maxwidth': 3, 'fillchar': '='})
call S('%{%''%1*''%}', {'maxwidth': 20, 'fillchar': '-'})
call S('%f', {'maxwidth': 10, 'fillchar': '5'})
call G(3, '%{g:actual_curwin}', {})
call S('%!''%f''', {'use_winbar': 1})
call G(2, '%s%l', {'maxwidth': 40, 'fillchar': 'é'})
call G(10, '%10.3f|', {'use_tabline': 1})
call S('%{', {'use_winbar': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nomodifiable
set scl=number nu
call S('%{%}', {'maxwidth': 10, 'fillchar': '5'})
call G(39, '%{g:actual_curbuf}', {'maxwidth': 10, 'fillchar': '5'})
call G(1, '%{winnr()}', {'maxwidth': 10, 'fillchar': '5'})
call S('%{g:actual_curwin}', {'maxwidth': 3, 'fillchar': '='})
call S('%C', {'maxwidth': 20, 'fillchar': '-'})
call G(39, '%{1+1}', {})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nu fdc=2 scl=yes:2
call S('%z', {'maxwidth': 1})
call G(39, '%R', {'use_winbar': 1})
call S('%{fnamemodify(bufname(), '':t'')}', {'maxwidth': 20, 'fillchar': '-'})
call G(1, '%t', {'use_tabline': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nu fdc=2 scl=yes:2
call S('%L', {})
call S('%V', {'maxwidth': 5})
call G(3, '%l%s', {})
call G(1, '%(%C%)', {'use_tabline': 1})
call S('%{%''%f''%}', {'maxwidth': 3, 'fillchar': '='})
call S('%B', {'maxwidth': 20, 'fillchar': '-'})
call G(2, '%M', {'maxwidth': 1})
call S('%5(%C%s%)', {'maxwidth': 5})
call S('%{fnamemodify(bufname(), '':t'')}', {'maxwidth': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set scl=number nu
call G(2, '%{1+1}', {'maxwidth': 1})
call S('%P', {'maxwidth': 20, 'fillchar': '-'})
call G(5, '%(', {'maxwidth': 40, 'fillchar': 'é'})
call G(5, '%R', {'maxwidth': 40, 'fillchar': 'é'})
call S('%(%)', {'maxwidth': 5})
call G(2, '%5', {'maxwidth': 20})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(2, '%%', {'use_tabline': 1})
call S('%a', {'maxwidth': 1})
call G(39, '%20(a%=b%)', {'use_tabline': 1})
call G(39, '%-3.1f|', {})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%s', {'maxwidth': 1})
call S('%.2f', {'use_tabline': 1})
call S('%c', {'maxwidth': 5})
call S('%Y', {})
call S('%{%}', {'maxwidth': 20})
call S('%C%#Error#%s%#Search#%l', {})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%{%''%%{1}''%}', {'maxwidth': 20, 'fillchar': '-'})
call G(1, '%-5(ab%)', {'use_tabline': 1})
call G(10, '%.1C%.1s', {'maxwidth': 10, 'fillchar': '5'})
call S('%{&nu}', {'maxwidth': 40, 'fillchar': 'é'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(39, 'abc%<def', {})
call G(39, '%{[1]}', {'maxwidth': 20, 'fillchar': '-'})
call G(5, '%{fnamemodify(bufname(), '':t'')}', {'maxwidth': 1})
call G(3, '%v', {'maxwidth': 20, 'fillchar': '-'})
call S('%10.3f|', {'maxwidth': 5})
call G(1, '%-3C|%3s|', {'maxwidth': 40, 'fillchar': 'é'})
call S('%(a%=b%)', {'maxwidth': 1})
call S('%R', {'maxwidth': 5})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! x
call G(3, '%{%''%C%s''%}', {'use_winbar': 1})
call G(39, '%!''%f''', {'use_tabline': 1})
call S('%2.1(éé%)', {'maxwidth': 20})
call G(2, '%s', {'maxwidth': 20})
call G(10, '%(%#Error#x%)', {'maxwidth': 3, 'fillchar': '='})
call S('%.2f', {'use_winbar': 1})
call S('%R', {'maxwidth': 5})
call S('%L', {'maxwidth': 3, 'fillchar': '='})
call G(39, '%w', {'maxwidth': 20, 'fillchar': '-'})
call G(1, '%m', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set scl=number nu
set ft=lua
call G(3, '%b', {'maxwidth': 20})
call S('%a', {})
call S('%k', {'maxwidth': 3, 'fillchar': '='})
call G(39, '%-3.1f|', {'maxwidth': 3, 'fillchar': '='})
call S('%3(%=x%)', {'maxwidth': 10, 'fillchar': '5'})
call S('%(%f%)', {'use_tabline': 1})
call S('%s%l', {'use_winbar': 1})
call G(5, '%L', {'use_winbar': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set fdc=auto:3 scl=auto:3 rnu
4,8fold
5,6fold
call S('%(%#Error#%)', {'maxwidth': 1})
call G(5, '%{}', {'maxwidth': 1})
call S('%{[1]}', {'maxwidth': 20, 'fillchar': '-'})
call G(2, '%$Error$x', {'maxwidth': 40, 'fillchar': 'é'})
call S('%{v:lnum}', {'use_tabline': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%2.1(éé%)', {})
call S('%o', {'maxwidth': 20, 'fillchar': '-'})
call G(1, '%10.3f|', {'maxwidth': 3, 'fillchar': '='})
call G(3, '%10f|', {'use_tabline': 1})
call S('%.3L', {'maxwidth': 20, 'fillchar': '-'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(1, '%l', {'maxwidth': 5})
call S('%N', {'use_winbar': 1})
call G(39, '%)', {'maxwidth': 3, 'fillchar': '='})
call S('%T', {'maxwidth': 20, 'fillchar': '-'})
call S('%<abcdef', {'use_tabline': 1})
call G(1, '%1Tx%X', {'use_tabline': 1})
call G(5, '%{%', {'maxwidth': 10, 'fillchar': '5'})
call S('%h', {'maxwidth': 20, 'fillchar': '-'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%{%''%%f''%}', {'maxwidth': 3, 'fillchar': '='})
call G(5, '%-5n|', {'maxwidth': 1})
call S('%99n', {'maxwidth': 10, 'fillchar': '5'})
call S('%(', {})
call G(2, '%z', {'maxwidth': 40, 'fillchar': 'é'})
call S('%10.3f|', {'maxwidth': 20, 'fillchar': '-'})
call S('%10.3f|', {'maxwidth': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%{%''%C%s''%}', {'use_winbar': 1})
call G(39, '%{1/0}', {'use_tabline': 1})
call G(3, '%(%#Error#%)', {'maxwidth': 20})
call G(39, '%{[1]}', {})
call G(1, '%s', {'use_winbar': 1})
call S('%-5.3(abcdefghij%)', {'maxwidth': 10, 'fillchar': '5'})
call S('%{xyz}', {'use_tabline': 1})
call S('%T', {'maxwidth': 40, 'fillchar': 'é'})
call G(10, '%P', {'use_winbar': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set fdc=3 scl=yes:2 nu cul
2,5fold
3,4fold
sign define a text=A
sign place 1 line=3 name=a buffer=1
normal! x
call G(1, '%P', {})
call S('%<abcdef', {'maxwidth': 20, 'fillchar': '-'})
call S('%{1+1}', {'maxwidth': 3, 'fillchar': '='})
call G(5, '%!''%f''', {'maxwidth': 10, 'fillchar': '5'})
call S('%$Error$x', {'maxwidth': 20})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nu
set nomodifiable
call S('%(%#Error#%)', {'use_winbar': 1})
call G(2, '%{fnamemodify(bufname(), '':t'')}', {})
call G(10, '%Y', {'maxwidth': 20})
call G(10, '%5(ab%)', {'use_tabline': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(10, '%{%x}', {'maxwidth': 10, 'fillchar': '5'})
call G(2, '%.3L', {'maxwidth': 20, 'fillchar': '-'})
call G(10, '%{{}}', {'maxwidth': 3, 'fillchar': '='})
call G(3, '%-', {'maxwidth': 40, 'fillchar': 'é'})
call S('%-', {'use_tabline': 1})
call G(39, '%{', {'maxwidth': 5})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set fdc=2 scl=yes
call S('%{', {})
call S('%5(ab%)', {'use_winbar': 1})
call G(1, '%c', {'use_winbar': 1})
call G(5, '%-10f|', {'use_winbar': 1})
call S('%#Foo bar#x', {})
call S('%{''a''}', {'maxwidth': 1})
call S('a%=b', {'use_tabline': 1})
call G(5, '%{%''%%{1}''%}', {'maxwidth': 5})
call S('a%=b%=c', {'maxwidth': 40, 'fillchar': 'é'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set et
normal! 4G
call G(2, '%#Error#x%#Search#y%*z', {'maxwidth': 1})
call S('%3(%=x%)', {'maxwidth': 3, 'fillchar': '='})
call G(39, '%{xyz}', {'maxwidth': 40, 'fillchar': 'é'})
call G(10, '%-.', {'use_winbar': 1})
call S('abc%<def', {'maxwidth': 5})
call S('%-3.1f|', {'maxwidth': 20})
call S('%(%)', {'maxwidth': 20})
call G(39, '%!''%{1}''', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%W', {'maxwidth': 10, 'fillchar': '5'})
call G(1, '%R', {'maxwidth': 40, 'fillchar': 'é'})
call S('%5n|', {'maxwidth': 3, 'fillchar': '='})
call S('%1*x%2*y%0*z', {'maxwidth': 5})
call G(2, '%(%)', {'use_winbar': 1})
call G(1, '%{''%f''}', {})
call G(2, '%C%s%=%l ', {'use_tabline': 1})
call S('%o', {'use_tabline': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
2,5fold
3,4fold
normal! zR
call S('%{%''%C%s''%}', {'maxwidth': 1})
call S('%C%#Error#%s%#Search#%l', {'maxwidth': 20, 'fillchar': '-'})
call G(5, '%y', {})
call S('%l', {'maxwidth': 20, 'fillchar': '-'})
call S('%{%x}', {'use_winbar': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
2,5fold
3,4fold
normal! zR
call G(2, '%{''%f''}', {'use_tabline': 1})
call S('%!''%f''', {'maxwidth': 20})
call S('%0f', {'use_winbar': 1})
call G(5, '%{"a\tb"}', {'maxwidth': 5})
call G(10, '%{''é''}%f', {})
call G(5, '%5(%C%s%)', {'maxwidth': 20, 'fillchar': '-'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(3, '%<abcdef', {'maxwidth': 40, 'fillchar': 'é'})
call S('%{&ft}', {'maxwidth': 40, 'fillchar': 'é'})
call G(3, '%20(a%=b%)', {'use_tabline': 1})
call G(3, '%(%C%)', {'maxwidth': 40, 'fillchar': 'é'})
call G(1, '%m', {'maxwidth': 3, 'fillchar': '='})
call S('%{v:lnum}', {'use_winbar': 1})
call S('%{%}', {'maxwidth': 40, 'fillchar': 'é'})
call S('%l', {'use_winbar': 1})
call S('%{%}', {'maxwidth': 5})
call S('%{g:actual_curbuf}', {'use_winbar': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set ft=lua
call G(5, '%5n|', {'maxwidth': 20, 'fillchar': '-'})
call S('%l%s', {'maxwidth': 5})
call G(39, 'a%=b', {'maxwidth': 40, 'fillchar': 'é'})
call S('%{%''%C%s''%}', {'maxwidth': 5})
call G(39, '%1Tx%X', {'maxwidth': 10, 'fillchar': '5'})
call S('%2.1(éé%)', {'maxwidth': 5})
call G(2, '%C', {})
call G(1, '%M', {'maxwidth': 20})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! x
set cul nu
call G(39, '%$Error$x', {'maxwidth': 40, 'fillchar': 'é'})
call S('%5(%C%s%)', {'maxwidth': 3, 'fillchar': '='})
call S('%!''%f''', {})
call G(1, '%{''é''}%f', {'use_tabline': 1})
call G(10, '%R', {})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%=', {'maxwidth': 20, 'fillchar': '-'})
call S('%{', {'maxwidth': 40, 'fillchar': 'é'})
call G(10, '%(', {'maxwidth': 40, 'fillchar': 'é'})
call G(2, '%!''%f''', {})
call G(2, '%c', {'maxwidth': 3, 'fillchar': '='})
call G(5, '%0f', {'maxwidth': 5})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set et
normal! 4G
call G(3, '%h', {'maxwidth': 5})
call G(5, '%v', {'maxwidth': 20, 'fillchar': '-'})
call G(1, '%o', {'use_tabline': 1})
call S('%{1/0}', {'maxwidth': 1})
call G(3, '%-5n|', {})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set fdc=3 scl=yes:2 nu cul
2,5fold
3,4fold
sign define a text=A
sign place 1 line=3 name=a buffer=1
set et
normal! 4G
call G(39, '%{winnr()}', {'use_tabline': 1})
call G(5, '%{%''%%f''%}', {'maxwidth': 20})
call G(5, '%c', {'maxwidth': 1})
call G(1, '%1Tx%X', {'maxwidth': 40, 'fillchar': 'é'})
call S('%-.', {'maxwidth': 1})
call G(3, '%.1n', {'maxwidth': 40, 'fillchar': 'é'})
call G(5, '%.1C%.1s', {'maxwidth': 10, 'fillchar': '5'})
call G(3, '%a', {'maxwidth': 5})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
setlocal ft=markdown
call S('%.', {'maxwidth': 5})
call S('%-5n|', {'maxwidth': 5})
call S('%)', {'maxwidth': 40, 'fillchar': 'é'})
call S('%W', {'maxwidth': 20, 'fillchar': '-'})
call S('%{1/0}', {'maxwidth': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set ro
set nu rnu
call S('%3(%=x%)', {'maxwidth': 5})
call G(2, '%3(%=x%)', {'maxwidth': 40, 'fillchar': 'é'})
call G(2, '%{"\x01"}', {'maxwidth': 40, 'fillchar': 'é'})
call S('%10.3f|', {'maxwidth': 5})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set ro
call G(5, '%q', {})
call S('%{%', {'maxwidth': 5})
call S('%-3.1f|', {'maxwidth': 1})
call G(1, '%{[1]}', {'maxwidth': 10, 'fillchar': '5'})
call S('%k', {'use_winbar': 1})
call G(2, '%W', {'maxwidth': 20})
call G(39, '%{%', {'use_winbar': 1})
call G(2, '%=%C%=%s%=', {'maxwidth': 40, 'fillchar': 'é'})
call S('%r', {})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nu fdc=2 scl=yes:2
normal! 5G
call G(3, '%{g:actual_curwin}', {'use_tabline': 1})
call S('%-5n|', {'maxwidth': 20, 'fillchar': '-'})
call G(3, 'x%', {'use_tabline': 1})
call G(2, '%p', {'maxwidth': 20})
call S('abc%<def', {'maxwidth': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set fdc=2 scl=yes
normal! 5G
call S('%S', {'use_tabline': 1})
call G(5, 'x%#Normal#%{''''}%#Error#', {'use_tabline': 1})
call G(10, '%z', {'maxwidth': 3, 'fillchar': '='})
call G(3, '%!1', {})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! 12G$
call G(39, '%B', {'maxwidth': 5})
call S('%b', {'maxwidth': 3, 'fillchar': '='})
call S('%f', {'maxwidth': 1})
call G(2, 'x%#Normal#%{''''}%#Error#', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! 12G$
call G(3, '%1*x%2*y%0*z', {'maxwidth': 5})
call S('%r', {'maxwidth': 1})
call S('%{%''%%f''%}', {'maxwidth': 40, 'fillchar': 'é'})
call G(3, '%H', {'maxwidth': 40, 'fillchar': 'é'})
call S('%H', {'use_tabline': 1})
call S('%5(%C%s%)', {'maxwidth': 3, 'fillchar': '='})
call S('%%', {'maxwidth': 1})
call S('%0f', {'maxwidth': 10, 'fillchar': '5'})
call S('%N', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
setlocal ft=markdown
call S('%)', {'maxwidth': 3, 'fillchar': '='})
call S('%.3L', {'maxwidth': 1})
call G(2, '%{%''%C%s''%}', {'maxwidth': 1})
call S('%(%)', {'use_tabline': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nomodifiable
2,5fold
3,4fold
normal! zR
call G(2, '%3(%=x%)', {'maxwidth': 3, 'fillchar': '='})
call S('abc%<def', {'use_winbar': 1})
call S('%{[1]}', {'maxwidth': 3, 'fillchar': '='})
call G(5, '%{%x}', {'use_tabline': 1})
call S('%.1C%.1s', {'maxwidth': 1})
call G(3, '%%', {'maxwidth': 20})
call G(1, '%)', {'maxwidth': 40, 'fillchar': 'é'})
call G(5, '%=', {'maxwidth': 40, 'fillchar': 'é'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set rnu
set et
normal! 4G
call S('%#Foo bar#x', {'maxwidth': 5})
call S('%c', {'maxwidth': 3, 'fillchar': '='})
call S('%-3C|%3s|', {'maxwidth': 20})
call S('%S', {'maxwidth': 3, 'fillchar': '='})
call G(39, '%C%#Error#%s%#Search#%l', {})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(10, '%=', {})
call S('%#Error#x%#Search#y%*z', {'maxwidth': 5})
call S('%C%s%=%l ', {'maxwidth': 20, 'fillchar': '-'})
call S('%{1+1}', {})
call G(5, '%5(ab%)', {'maxwidth': 20})
call S('%{}', {'maxwidth': 20, 'fillchar': '-'})
call G(10, '%{%''%1*''%}', {'maxwidth': 1})
call S('%.', {'maxwidth': 20})
call S('%@f@x%T', {'maxwidth': 40, 'fillchar': 'é'})
call S('%{}', {'use_winbar': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(2, '%{%x}', {'maxwidth': 5})
call S('%B', {'use_tabline': 1})
call G(3, '%.3L', {'maxwidth': 5})
call S('%z', {'maxwidth': 40, 'fillchar': 'é'})
call S('%%', {'use_winbar': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(5, '%o', {})
call S('%5', {'maxwidth': 1})
call S('%)', {'use_tabline': 1})
call G(1, '%L', {})
call G(39, '%99n', {'maxwidth': 20, 'fillchar': '-'})
call G(39, '%V', {'maxwidth': 20})
call S('%t', {'use_winbar': 1})
call S('%$Error$x', {'maxwidth': 1})
call S('%{&nu}', {'maxwidth': 20})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
2,5fold
call S('%s', {'maxwidth': 20, 'fillchar': '-'})
call G(1, '%P', {'use_winbar': 1})
call S('%{v:lnum}', {'maxwidth': 40, 'fillchar': 'é'})
call G(3, '%-3C|%3s|', {'maxwidth': 10, 'fillchar': '5'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(10, '%{1+1}', {'maxwidth': 40, 'fillchar': 'é'})
call G(39, '%B', {'maxwidth': 20, 'fillchar': '-'})
call S('%.1n', {'maxwidth': 3, 'fillchar': '='})
call G(5, '%{"a\tb"}', {'maxwidth': 3, 'fillchar': '='})
call S('%{''%f''}', {'use_tabline': 1})
call G(39, '%W', {'use_winbar': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
2,5fold
3,4fold
call S('%-.', {'use_tabline': 1})
call S('%{%''%%{1}''%}', {'maxwidth': 20, 'fillchar': '-'})
call G(2, '%(%f%)', {'maxwidth': 3, 'fillchar': '='})
call S('%!1', {'maxwidth': 5})
call G(2, '%{&nu}', {'maxwidth': 3, 'fillchar': '='})
call S('%{v:lnum}', {'maxwidth': 3, 'fillchar': '='})
call S('%10f|', {'maxwidth': 10, 'fillchar': '5'})
call G(10, '%T', {'use_winbar': 1})
call G(1, '%s', {'maxwidth': 20})
call G(5, '%%%f', {})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(39, '%5n|', {'use_tabline': 1})
call S('%{v:lnum}', {'use_tabline': 1})
call G(10, '%2.1(éé%)', {'maxwidth': 5})
call G(39, '%{%x}', {'use_winbar': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set rnu
call G(3, '%t', {'maxwidth': 40, 'fillchar': 'é'})
call S('%c', {'maxwidth': 40, 'fillchar': 'é'})
call G(1, '%{''%f''}', {'maxwidth': 3, 'fillchar': '='})
call S('%(%#Error#x%)', {'maxwidth': 40, 'fillchar': 'é'})
call S('x%#Normal#%{''''}%#Error#', {'maxwidth': 20})
call S('%V', {})
call G(10, '%P', {'use_tabline': 1})
call S('%N', {'maxwidth': 40, 'fillchar': 'é'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(1, '%5.2(abc%)', {'maxwidth': 5})
call S('%o', {'use_tabline': 1})
call G(2, '%{[1]}', {'maxwidth': 5})
call G(2, '%-5(ab%)', {'maxwidth': 5})
call S('%L', {'maxwidth': 40, 'fillchar': 'é'})
call S('%{''é''}%f', {})
call G(39, '%3(%=x%)', {'maxwidth': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! 12G3|
call S('%(a%=b%)', {'maxwidth': 1})
call S('%5(%C%s%)', {})
call S('%%', {'maxwidth': 1})
call G(3, '%{fnamemodify(bufname(), '':t'')}', {'maxwidth': 20, 'fillchar': '-'})
call S('%{}', {'use_winbar': 1})
call S('%!''%{1}''', {'use_winbar': 1})
call G(5, '%a', {'use_winbar': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
split
wincmd w
set rnu
call S('%{}', {})
call S('%{&nu}', {'maxwidth': 20, 'fillchar': '-'})
call S('x%#Normal#%{''''}%#Error#', {'maxwidth': 20})
call G(10, '%1*x%2*y%0*z', {'use_tabline': 1})
call S('%c', {'maxwidth': 40, 'fillchar': 'é'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%Y', {'maxwidth': 20, 'fillchar': '-'})
call G(2, '%.', {'maxwidth': 20, 'fillchar': '-'})
call S('%S', {'use_tabline': 1})
call G(39, '%{g:actual_curbuf}', {'maxwidth': 5})
call S('%-5(ab%)', {'maxwidth': 40, 'fillchar': 'é'})
call S('%c', {})
call G(5, '%{winnr()}', {'use_winbar': 1})
call S('%5.2(abc%)', {})
call G(10, '%5n|', {'maxwidth': 40, 'fillchar': 'é'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(1, '%(%)', {'maxwidth': 5})
call G(10, '%t', {'maxwidth': 20, 'fillchar': '-'})
call G(5, '%{''é''}%f', {'maxwidth': 40, 'fillchar': 'é'})
call S('%=', {'use_winbar': 1})
call S('%=%C%=%s%=', {'maxwidth': 10, 'fillchar': '5'})
call G(39, '%1*x%2*y%0*z', {'maxwidth': 20, 'fillchar': '-'})
call S('%Y', {'use_winbar': 1})
call G(3, '%r', {'maxwidth': 3, 'fillchar': '='})
call S('%@Cb@%l%T%C', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(2, '%k', {'maxwidth': 10, 'fillchar': '5'})
call G(1, '%{fnamemodify(bufname(), '':t'')}', {'maxwidth': 5})
call G(39, '%=', {'use_winbar': 1})
call S('%{g:actual_curbuf}', {'maxwidth': 1})
call G(5, '%{''a''}', {'maxwidth': 3, 'fillchar': '='})
call S('%10f|', {'maxwidth': 1})
call S('%(%#Error#x%)', {'use_winbar': 1})
call S('%{xyz}', {'use_winbar': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set et
normal! 4G
call G(39, '%{winnr()}', {'maxwidth': 10, 'fillchar': '5'})
call S('x%#Normal#%{''''}%#Error#', {'maxwidth': 10, 'fillchar': '5'})
call S('%S', {})
call G(39, '%.1n', {'maxwidth': 20, 'fillchar': '-'})
call G(2, '%z', {'use_winbar': 1})
call S('%n', {'maxwidth': 5})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(10, 'a%=b', {'maxwidth': 5})
call S('%s', {'use_winbar': 1})
call G(3, '%=', {'maxwidth': 20, 'fillchar': '-'})
call G(39, 'x%', {'maxwidth': 20, 'fillchar': '-'})
call G(1, '%1*%(%0*%)', {'use_tabline': 1})
call S('%2.1(éé%)', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set fdc=auto:3 scl=auto:3 rnu
4,8fold
5,6fold
call S('%(%C%)', {'maxwidth': 20, 'fillchar': '-'})
call S('%c', {'maxwidth': 40, 'fillchar': 'é'})
call G(3, '%b', {'maxwidth': 10, 'fillchar': '5'})
call S('%$Error$x', {'use_tabline': 1})
call G(10, '%L', {'maxwidth': 10, 'fillchar': '5'})
call G(2, '%5', {'maxwidth': 20})
call G(39, '%.2f', {})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
2,5fold
3,4fold
normal! zR
2,5fold
call G(39, '%{%''%%{1}''%}', {'maxwidth': 20, 'fillchar': '-'})
call G(2, '%-5n|', {'maxwidth': 5})
call S('%{1/0}', {'maxwidth': 20})
call S('%20(a%=b%)', {'maxwidth': 10, 'fillchar': '5'})
call G(3, '%{xyz}', {'use_winbar': 1})
call S('%10.3f|', {'maxwidth': 20, 'fillchar': '-'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(39, '%0f', {})
call S('%{1/0}', {'use_tabline': 1})
call G(3, '%N', {'maxwidth': 3, 'fillchar': '='})
call S('%{''é''}%f', {'use_tabline': 1})
call G(10, '%{''%f''}', {'maxwidth': 40, 'fillchar': 'é'})
call S('%(', {'maxwidth': 3, 'fillchar': '='})
call G(10, '%.1C%.1s', {})
call G(5, '%S', {'use_winbar': 1})
call G(5, '%-5(ab%)', {})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%.2f', {'maxwidth': 5})
call G(10, '%{v:lnum}', {'maxwidth': 20, 'fillchar': '-'})
call G(3, '%{%', {'use_tabline': 1})
call G(5, 'a%=b%=c', {})
call G(5, '%(', {'maxwidth': 10, 'fillchar': '5'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nu
2,5fold
3,4fold
call S('%{fnamemodify(bufname(), '':t'')}', {'maxwidth': 20, 'fillchar': '-'})
call S('abc%<def', {'maxwidth': 40, 'fillchar': 'é'})
call S('%-', {'maxwidth': 1})
call S('%l%s', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! 5G
set nu rnu
call S('%z', {'maxwidth': 40, 'fillchar': 'é'})
call S('%.1C%.1s', {'use_tabline': 1})
call S('%@Cb@%l%T%C', {})
call S('%(%#Error#x%)', {'maxwidth': 1})
call S('%q', {'use_tabline': 1})
call G(3, '%%', {'maxwidth': 1})
call S('%{1/0}', {'maxwidth': 10, 'fillchar': '5'})
call G(10, '%@Cb@%l%T%C', {'use_tabline': 1})
call S('%n', {'maxwidth': 5})
call G(1, '%t', {'maxwidth': 10, 'fillchar': '5'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
split
wincmd w
set ro
call G(5, '%M', {'maxwidth': 5})
call S('%M', {'maxwidth': 40, 'fillchar': 'é'})
call S('%h', {'maxwidth': 40, 'fillchar': 'é'})
call S('%.3L', {'maxwidth': 20, 'fillchar': '-'})
call G(1, '%{[1]}', {})
call G(39, '%{''%f''}', {'maxwidth': 1})
call S('a%=b', {'maxwidth': 10, 'fillchar': '5'})
call G(5, '%-.', {'maxwidth': 20})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set et
normal! 4G
normal! 12G3|
call G(5, '%-5n|', {'maxwidth': 20})
call S('a%=b%=c', {'maxwidth': 3, 'fillchar': '='})
call S('%.', {'maxwidth': 20})
call G(2, 'a%=b', {'use_winbar': 1})
call G(2, '%10f|', {'maxwidth': 1})
call S('%T', {'maxwidth': 10, 'fillchar': '5'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set ro
normal! 5G
call G(3, '%{{}}', {'use_winbar': 1})
call S('abc%<def', {'maxwidth': 3, 'fillchar': '='})
call G(10, '%05n', {'maxwidth': 40, 'fillchar': 'é'})
call G(10, '%%%f', {'maxwidth': 5})
call G(10, '%{fnamemodify(bufname(), '':t'')}', {'maxwidth': 20, 'fillchar': '-'})
call G(5, '%{%''%C%s''%}', {'use_winbar': 1})
call S('%!1', {'use_winbar': 1})
call G(3, '%f', {'maxwidth': 5})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nu
call G(10, '%-3C|%3s|', {'maxwidth': 10, 'fillchar': '5'})
call S('%{}', {'maxwidth': 3, 'fillchar': '='})
call S('%-3.1f|', {'maxwidth': 40, 'fillchar': 'é'})
call G(1, '%10f|', {'maxwidth': 20})
call S('%{g:actual_curbuf}', {'maxwidth': 40, 'fillchar': 'é'})
call S('%f', {})
call S('%{fnamemodify(bufname(), '':t'')}', {'maxwidth': 20, 'fillchar': '-'})
call S('%B', {'maxwidth': 10, 'fillchar': '5'})
call G(1, '%(', {'maxwidth': 20, 'fillchar': '-'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%z', {'use_winbar': 1})
call S('%{%x}', {'maxwidth': 1})
call S('%{%''%C%s''%}', {'maxwidth': 3, 'fillchar': '='})
call G(1, '%-3C|%3s|', {'maxwidth': 1})
call G(3, '%{%x}', {'maxwidth': 20})
call G(1, '%{''%f''}', {'maxwidth': 3, 'fillchar': '='})
call G(5, '%5(ab%)', {'maxwidth': 40, 'fillchar': 'é'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
2,5fold
3,4fold
set ro
call G(10, '%3(%=x%)', {'maxwidth': 3, 'fillchar': '='})
call G(1, '%05n', {'maxwidth': 40, 'fillchar': 'é'})
call S('%<abcdef', {'maxwidth': 1})
call S('%Y', {'maxwidth': 40, 'fillchar': 'é'})
call G(3, '%{&ft}', {'maxwidth': 20, 'fillchar': '-'})
call S('a%=b%=c', {'maxwidth': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set cul nu
normal! x
call G(39, '%R', {'maxwidth': 20, 'fillchar': '-'})
call G(5, '%o', {'use_tabline': 1})
call S('%5.2(abc%)', {'maxwidth': 20})
call G(39, '%w', {'maxwidth': 5})
call G(2, '%{%''%%f''%}', {'use_winbar': 1})
call S('%{%x}', {'maxwidth': 3, 'fillchar': '='})
call G(1, '%{g:actual_curbuf}', {'maxwidth': 20})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
setlocal ft=markdown
call G(5, '%q', {'use_winbar': 1})
call G(3, '%B', {'maxwidth': 1})
call G(2, 'a%=b', {'maxwidth': 1})
call S('%l', {'maxwidth': 20, 'fillchar': '-'})
call S('%-5(ab%)', {'maxwidth': 20})
call G(5, '%6(éé%)', {'use_tabline': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! 12G3|
normal! 12G3|
call G(5, '%99n', {'use_winbar': 1})
call S('%5n|', {'maxwidth': 40, 'fillchar': 'é'})
call S('%k', {'use_tabline': 1})
call S('%%', {})
call G(1, '%%%f', {'maxwidth': 40, 'fillchar': 'é'})
call G(10, 'abc%<def', {})
call G(1, '%w', {})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(39, '%{{}}', {'maxwidth': 20, 'fillchar': '-'})
call S('%C', {'maxwidth': 20, 'fillchar': '-'})
call S('%)', {'maxwidth': 5})
call G(5, '%{''a''}', {'maxwidth': 5})
call S('%{''é''}%f', {'maxwidth': 20})
call S('%-3C|%3s|', {'maxwidth': 5})
call G(39, '%$Error$x', {})
call G(10, '%5n|', {'maxwidth': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%L', {'maxwidth': 5})
call S('%S', {})
call G(2, '%.', {'use_winbar': 1})
call S('%.2f', {})
call G(3, '%-3C|%3s|', {'use_tabline': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nomodifiable
call G(5, '%t', {'maxwidth': 3, 'fillchar': '='})
call G(39, '%20(a%=b%)', {'maxwidth': 40, 'fillchar': 'é'})
call S('%{fnamemodify(bufname(), '':t'')}', {'maxwidth': 20})
call S('%l%s', {})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%{"\x01"}', {})
call G(1, '%{}', {'use_winbar': 1})
call S('%{%}', {'maxwidth': 3, 'fillchar': '='})
call S('%q', {'maxwidth': 1})
call G(1, '%.1C%.1s', {'maxwidth': 5})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set fdc=auto:3 scl=auto:3 rnu
4,8fold
5,6fold
set scl=number nu
call G(3, '%b', {'use_tabline': 1})
call G(1, '%!''%f''', {'use_tabline': 1})
call G(1, '%N', {'maxwidth': 3, 'fillchar': '='})
call G(3, '%c', {'maxwidth': 10, 'fillchar': '5'})
call G(3, '%O', {'maxwidth': 5})
call S('%C%#Error#%s%#Search#%l', {'maxwidth': 40, 'fillchar': 'é'})
call S('%1Tx%X', {'maxwidth': 3, 'fillchar': '='})
call G(5, '%b', {'maxwidth': 10, 'fillchar': '5'})
call S('%5n|', {})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
2,5fold
3,4fold
set nu fdc=2 scl=yes:2
call S('%H', {'maxwidth': 10, 'fillchar': '5'})
call G(10, '%%', {})
call G(3, '%<abcdef', {'maxwidth': 5})
call G(5, '%.1C%.1s', {'maxwidth': 1})
call S('%{%''%%f''%}', {'use_tabline': 1})
call G(3, '%C%#Error#%s%#Search#%l', {'maxwidth': 20, 'fillchar': '-'})
call S('%c', {'maxwidth': 10, 'fillchar': '5'})
call G(2, '%{g:actual_curwin}', {'maxwidth': 1})
call S('%1*%(%0*%)', {'maxwidth': 5})
call G(5, '%(%C%)', {'maxwidth': 20})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
2,5fold
3,4fold
call G(5, '%.3(abcdef%)', {'use_tabline': 1})
call S('%#Foo bar#x', {'use_winbar': 1})
call S('%l', {'maxwidth': 3, 'fillchar': '='})
call G(39, '%{winnr()}', {})
call S('%=', {'maxwidth': 1})
call S('%-10f|', {'maxwidth': 10, 'fillchar': '5'})
call G(1, '%5(ab%)', {})
call S('%Y', {'maxwidth': 40, 'fillchar': 'é'})
call G(39, '%L', {'maxwidth': 40, 'fillchar': 'é'})
call G(39, '%{%x}', {'maxwidth': 10, 'fillchar': '5'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%W', {'maxwidth': 20, 'fillchar': '-'})
call G(1, '%5', {'maxwidth': 20})
call G(1, '%(%C%)', {'maxwidth': 20, 'fillchar': '-'})
call S('%o', {'maxwidth': 3, 'fillchar': '='})
call G(1, '%(%#Error#%)', {'maxwidth': 5})
call S('%=%C%=%s%=', {'maxwidth': 3, 'fillchar': '='})
call S('%C', {})
call G(10, '%5(%C%s%)', {'maxwidth': 20, 'fillchar': '-'})
call S('%m', {'maxwidth': 5})
call G(2, '%-.', {'maxwidth': 10, 'fillchar': '5'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
2,5fold
3,4fold
normal! zR
call G(39, '%10f|', {'maxwidth': 40, 'fillchar': 'é'})
call G(2, '%B', {'maxwidth': 5})
call G(3, '%W', {'maxwidth': 10, 'fillchar': '5'})
call S('%0f', {'maxwidth': 20})
call S('%1*x%2*y%0*z', {'maxwidth': 3, 'fillchar': '='})
call G(3, '%{}', {'use_winbar': 1})
call G(1, '%o', {'maxwidth': 20, 'fillchar': '-'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%b', {'maxwidth': 10, 'fillchar': '5'})
call S('%5', {'use_winbar': 1})
call G(5, '%%%f', {'maxwidth': 20})
call G(3, '%{fnamemodify(bufname(), '':t'')}', {'use_tabline': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! 5G
set nomodifiable
call S('a%=b%=c', {'maxwidth': 3, 'fillchar': '='})
call G(2, '%f', {'use_tabline': 1})
call G(39, '%{v:lnum}', {})
call G(1, '%1*%(%0*%)', {'maxwidth': 20, 'fillchar': '-'})
call S('x%', {'maxwidth': 10, 'fillchar': '5'})
call G(3, '%(%#Error#x%)', {'maxwidth': 40, 'fillchar': 'é'})
call G(5, '%(%#Error#x%)', {'maxwidth': 1})
call S('%.2f', {'maxwidth': 1})
call S('%0f', {'use_tabline': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set rnu
call G(1, '%{%''%1*''%}', {'maxwidth': 40, 'fillchar': 'é'})
call S('%M', {})
call G(5, '%c', {'maxwidth': 20, 'fillchar': '-'})
call G(10, '%{"\x01"}', {})
call G(5, '%.1C%.1s', {'use_winbar': 1})
call S('%3(%=x%)', {'maxwidth': 1})
call G(10, '%H', {'maxwidth': 3, 'fillchar': '='})
call S('%-', {'use_tabline': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
2,5fold
call S('%!''%f''', {'maxwidth': 1})
call S('%B', {'maxwidth': 1})
call S('%5(%C%s%)', {'maxwidth': 5})
call S('%{%x}', {})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set fdc=auto:3 scl=auto:3 rnu
4,8fold
5,6fold
call G(3, '%(%#Error#%)', {'use_tabline': 1})
call S('%-', {'maxwidth': 5})
call G(10, '%<abcdef', {'maxwidth': 1})
call S('%0f', {'maxwidth': 10, 'fillchar': '5'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nu
set ft=lua
call S('%-3.1f|', {'maxwidth': 20, 'fillchar': '-'})
call S('%y', {})
call G(2, '%{[1]}', {})
call G(2, '%w', {'maxwidth': 10, 'fillchar': '5'})
call S('%C%s%=%l ', {'maxwidth': 10, 'fillchar': '5'})
call S('%=', {'use_winbar': 1})
call S('%s', {'maxwidth': 3, 'fillchar': '='})
call S('%{g:actual_curwin}', {'maxwidth': 3, 'fillchar': '='})
call G(2, '%99n', {'maxwidth': 20})
call S('%1*%(%0*%)', {'maxwidth': 40, 'fillchar': 'é'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set rnu
normal! x
call G(10, '%W', {'maxwidth': 5})
call S('%1*%(%0*%)', {'maxwidth': 3, 'fillchar': '='})
call G(1, '%-5n|', {'maxwidth': 20, 'fillchar': '-'})
call G(39, '%10.3f|', {'maxwidth': 5})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set et
normal! 4G
call S('%V', {})
call S('%{''é''}%f', {'maxwidth': 40, 'fillchar': 'é'})
call S('%(%f%)', {'maxwidth': 20, 'fillchar': '-'})
call G(3, '%-3.1f|', {'use_winbar': 1})
call G(3, '%{xyz}', {})
call S('%!''%f''', {'maxwidth': 40, 'fillchar': 'é'})
call G(39, 'a%=b', {'maxwidth': 20})
call G(5, '%20(a%=b%)', {'use_tabline': 1})
call G(5, 'abc%<def', {'maxwidth': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! 5G
2,5fold
call S('%S', {'maxwidth': 40, 'fillchar': 'é'})
call G(1, '%b', {'maxwidth': 5})
call G(3, '%O', {'maxwidth': 1})
call S('%5.2(abc%)', {'maxwidth': 20})
call G(5, '%!''%f''', {'maxwidth': 3, 'fillchar': '='})
call G(39, '%-3C|%3s|', {'use_tabline': 1})
call G(5, '%T', {'maxwidth': 20, 'fillchar': '-'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set cul nu
call G(10, '%a', {'maxwidth': 40, 'fillchar': 'é'})
call G(39, 'a%=b%=c', {'maxwidth': 20, 'fillchar': '-'})
call G(2, '%m', {})
call G(39, '%h', {'maxwidth': 1})
call S('%Y', {'maxwidth': 40, 'fillchar': 'é'})
call G(10, '%#Error#x%#Search#y%*z', {'maxwidth': 40, 'fillchar': 'é'})
call S('%1*%(%0*%)', {})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(10, '%@f@x%T', {'maxwidth': 3, 'fillchar': '='})
call S('%s', {})
call G(5, '%s%l', {'maxwidth': 10, 'fillchar': '5'})
call S('x%#Normal#%{''''}%#Error#', {'maxwidth': 20})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set fdc=2 scl=yes
sign define a text=A texthl=Todo numhl=Search culhl=Error
sign define b text=BB
sign place 1 line=2 name=a buffer=1
sign place 2 line=3 name=b buffer=1
sign place 3 line=3 name=a buffer=1
call S('%R', {})
call S('%-5.3(abcdefghij%)', {'use_winbar': 1})
call S('x%', {})
call G(3, '%L', {'maxwidth': 1})
call S('%R', {'use_winbar': 1})
call G(1, '%{%''%f''%}', {'maxwidth': 20})
call S('%O', {'maxwidth': 40, 'fillchar': 'é'})
call S('%.1n', {'maxwidth': 10, 'fillchar': '5'})
call G(5, '%#Error#x%#Search#y%*z', {'maxwidth': 5})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nomodifiable
call S('%{xyz}', {'maxwidth': 5})
call G(39, '%{[1]}', {'maxwidth': 3, 'fillchar': '='})
call S('%%%f', {'use_tabline': 1})
call G(5, '%z', {'use_winbar': 1})
call S('%(', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('x%#Normal#%{''''}%#Error#', {})
call G(2, '%5.2(abc%)', {'maxwidth': 10, 'fillchar': '5'})
call G(3, '%{%''%f''%}', {'maxwidth': 5})
call S('%T', {'maxwidth': 5})
call G(1, '%y', {'maxwidth': 20})
call G(10, '%C%s%=%l ', {})
call S('%-10f|', {'maxwidth': 20, 'fillchar': '-'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! 12G$
call S('%(%)', {'maxwidth': 20, 'fillchar': '-'})
call S('%10f|', {'maxwidth': 1})
call S('%%', {'maxwidth': 5})
call G(2, '%W', {'maxwidth': 20, 'fillchar': '-'})
call G(3, '%5n|', {'use_winbar': 1})
call S('%{&nu}', {'maxwidth': 1})
call G(10, '%.1n', {'use_winbar': 1})
call S('%{&ft}', {'use_winbar': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(1, '%P', {'maxwidth': 3, 'fillchar': '='})
call G(39, '%{xyz}', {'maxwidth': 1})
call G(10, '%c', {'use_winbar': 1})
call S('%a', {'use_winbar': 1})
call S('%y', {})
call S('%{{}}', {'use_tabline': 1})
call G(1, '%{&nu}', {'maxwidth': 40, 'fillchar': 'é'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set ro
call S('%)', {'maxwidth': 10, 'fillchar': '5'})
call G(2, '%h', {'maxwidth': 20})
call G(1, '%{g:actual_curbuf}', {'maxwidth': 1})
call G(39, '%t', {'maxwidth': 40, 'fillchar': 'é'})
call S('%%%f', {'maxwidth': 20, 'fillchar': '-'})
call G(3, '%a', {'maxwidth': 5})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! 12G3|
set nu
call G(1, '%=', {'maxwidth': 20, 'fillchar': '-'})
call S('%(%#Error#%)', {'use_tabline': 1})
call G(2, '%@f@x%T', {'maxwidth': 5})
call G(5, '%#Error#x%#Search#y%*z', {'maxwidth': 3, 'fillchar': '='})
call G(3, '%B', {'maxwidth': 5})
call S('%{}', {'use_tabline': 1})
call G(2, '%{''é''}%f', {'use_tabline': 1})
call S('%{%', {'maxwidth': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
sign define a text=A texthl=Todo numhl=Search culhl=Error
sign define b text=BB
sign place 1 line=2 name=a buffer=1
sign place 2 line=3 name=b buffer=1
sign place 3 line=3 name=a buffer=1
call G(3, '%q', {'maxwidth': 10, 'fillchar': '5'})
call S('%L', {})
call S('%v', {'maxwidth': 3, 'fillchar': '='})
call G(10, '%{%''%f''%}', {'maxwidth': 3, 'fillchar': '='})
call S('%{[1]}', {'maxwidth': 20, 'fillchar': '-'})
call G(1, '%{"\x01"}', {'maxwidth': 3, 'fillchar': '='})
call S('%-', {'maxwidth': 20})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! 12G$
call S('%R', {'maxwidth': 1})
call S('%{"a\tb"}', {})
call G(10, '%-5n|', {'maxwidth': 20, 'fillchar': '-'})
call G(10, '%{''a''}', {'maxwidth': 40, 'fillchar': 'é'})
call S('%.2f', {'use_winbar': 1})
call G(5, '%s%l', {'maxwidth': 40, 'fillchar': 'é'})
call G(39, 'abc%<def', {'use_winbar': 1})
call G(39, '%{%''%%{1}''%}', {'use_tabline': 1})
call S('%(%C%)', {'maxwidth': 20, 'fillchar': '-'})
call S('%P', {})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(10, '%5(%C%s%)', {'maxwidth': 10, 'fillchar': '5'})
call S('%l%s', {'maxwidth': 5})
call G(39, '%%', {'maxwidth': 1})
call G(3, '%6(éé%)', {'maxwidth': 20})
call G(10, '%{"\x01"}', {'maxwidth': 20})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
sign define a text=A texthl=Todo numhl=Search culhl=Error
sign define b text=BB
sign place 1 line=2 name=a buffer=1
sign place 2 line=3 name=b buffer=1
sign place 3 line=3 name=a buffer=1
call G(10, '%.3(abcdef%)', {'use_tabline': 1})
call G(2, '%{''é''}%f', {'maxwidth': 20})
call S('%{''%f''}', {'maxwidth': 1})
call G(5, '%{[1]}', {})
call S('abc%<def', {'maxwidth': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(39, '%H', {'maxwidth': 20, 'fillchar': '-'})
call G(2, '%{&nu}', {'maxwidth': 5})
call G(2, '%s%l', {'use_tabline': 1})
call G(39, '%5n|', {})
call G(1, 'a%=b', {'maxwidth': 10, 'fillchar': '5'})
call S('%{1+1}', {'use_winbar': 1})
call S('%(%f%)', {'use_tabline': 1})
call S('abc%<def', {'use_winbar': 1})
call G(1, '%5.2(abc%)', {'use_tabline': 1})
call S('%6(éé%)', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nu rnu
call S('%#Error#x%#Search#y%*z', {'maxwidth': 1})
call S('%@f@x%T', {'use_tabline': 1})
call G(39, '%C%#Error#%s%#Search#%l', {'use_tabline': 1})
call G(2, '%{', {'maxwidth': 40, 'fillchar': 'é'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%f', {'maxwidth': 20, 'fillchar': '-'})
call G(2, '%20(a%=b%)', {'maxwidth': 5})
call S('%10.3f|', {'maxwidth': 5})
call G(2, '%b', {'maxwidth': 10, 'fillchar': '5'})
call G(3, '%{%''%C%s''%}', {'maxwidth': 20, 'fillchar': '-'})
call S('%{v:lnum}', {'maxwidth': 20, 'fillchar': '-'})
call S('%{1/0}', {'maxwidth': 10, 'fillchar': '5'})
call G(3, '%r', {})
call G(1, '%{', {'use_winbar': 1})
call S('%{%x}', {'maxwidth': 5})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nu
sign define a text=A texthl=Todo numhl=Search culhl=Error
sign define b text=BB
sign place 1 line=2 name=a buffer=1
sign place 2 line=3 name=b buffer=1
sign place 3 line=3 name=a buffer=1
call G(1, '%.', {'maxwidth': 10, 'fillchar': '5'})
call S('%N', {'maxwidth': 1})
call S('%c', {})
call G(2, '%1Tx%X', {'maxwidth': 40, 'fillchar': 'é'})
call G(2, '%C%#Error#%s%#Search#%l', {'maxwidth': 5})
call G(10, '%{"\x01"}', {'maxwidth': 20, 'fillchar': '-'})
call G(5, '%{1+1}', {})
call S('%%', {'use_tabline': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! x
call G(10, '%S', {'use_tabline': 1})
call G(39, '%-3.1f|', {'maxwidth': 1})
call S('%{"\x01"}', {'use_winbar': 1})
call S('%-.', {'maxwidth': 20})
call S('%10.3f|', {'maxwidth': 1})
call G(5, '%f', {'maxwidth': 5})
call G(3, '%{%''%%f''%}', {'maxwidth': 40, 'fillchar': 'é'})
call G(5, '%n', {'use_winbar': 1})
call S('%{winnr()}', {'maxwidth': 10, 'fillchar': '5'})
call G(5, '%r', {'maxwidth': 10, 'fillchar': '5'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nu
call S('%!''%f''', {'use_tabline': 1})
call S('a%=b', {})
call G(39, '%(%#Error#x%)', {'maxwidth': 20, 'fillchar': '-'})
call G(39, '%{}', {'maxwidth': 20, 'fillchar': '-'})
call S('x%', {'maxwidth': 5})
call S('%!''%f''', {'maxwidth': 1})
call S('%-5.3(abcdefghij%)', {'use_winbar': 1})
call G(39, '%{%''%%f''%}', {'maxwidth': 5})
call S('%h', {'maxwidth': 40, 'fillchar': 'é'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nu fdc=2 scl=yes:2
set fdc=3 scl=yes:2 nu cul
2,5fold
3,4fold
sign define a text=A
sign place 1 line=3 name=a buffer=1
call S('%#Foo bar#x', {'maxwidth': 20})
call S('%{%', {'maxwidth': 20})
call G(1, '%-10f|', {'maxwidth': 10, 'fillchar': '5'})
call S('%{%}', {'maxwidth': 10, 'fillchar': '5'})
call G(5, '%t', {'maxwidth': 5})
call S('%)', {'maxwidth': 1})
call G(10, '%-3.1f|', {})
call S('%99n', {'maxwidth': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%!''%{1}''', {'maxwidth': 20})
call G(3, '%3(%=x%)', {'maxwidth': 3, 'fillchar': '='})
call G(3, '%-3C|%3s|', {'maxwidth': 5})
call S('%!''%f''', {'maxwidth': 20, 'fillchar': '-'})
call G(39, '%5.2(abc%)', {'maxwidth': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set fdc=2 scl=yes
set fdc=3 scl=yes:2 nu cul
2,5fold
3,4fold
sign define a text=A
sign place 1 line=3 name=a buffer=1
call G(5, '%-10f|', {'maxwidth': 20})
call S('%a', {'maxwidth': 20})
call S('%C', {'maxwidth': 10, 'fillchar': '5'})
call S('%(%C%)', {'use_winbar': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set rnu
normal! 12G3|
call S('%s', {'maxwidth': 3, 'fillchar': '='})
call G(10, '%{''a''}', {})
call S('%{%}', {'maxwidth': 20})
call G(10, '%{&nu}', {'maxwidth': 10, 'fillchar': '5'})
call G(2, '%5n|', {'maxwidth': 5})
call G(39, '%5(%C%s%)', {'use_winbar': 1})
call S('%{%''%%f''%}', {})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
2,5fold
3,4fold
normal! zR
call G(3, '%c', {'maxwidth': 40, 'fillchar': 'é'})
call G(5, '%z', {'maxwidth': 20})
call G(3, '%-', {})
call G(5, '%@Cb@%l%T%C', {'maxwidth': 40, 'fillchar': 'é'})
call S('%p', {})
call S('%O', {'maxwidth': 5})
call S('%{[1]}', {'maxwidth': 20, 'fillchar': '-'})
call G(1, '%B', {})
call G(3, '%-10f|', {'maxwidth': 1})
call S('%{g:actual_curwin}', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%{}', {'maxwidth': 1})
call S('%q', {'maxwidth': 20})
call G(5, '%{xyz}', {'use_tabline': 1})
call G(39, '%f', {'maxwidth': 3, 'fillchar': '='})
call S('%O', {'maxwidth': 20, 'fillchar': '-'})
call S('%(%f%)', {'maxwidth': 20, 'fillchar': '-'})
call S('%c', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(39, '%{%''%%f''%}', {})
call G(2, '%5(ab%)', {'maxwidth': 1})
call G(5, '%-3C|%3s|', {'maxwidth': 5})
call G(1, '%10.3f|', {'maxwidth': 3, 'fillchar': '='})
call G(2, '%20(a%=b%)', {'use_winbar': 1})
call S('%p', {'maxwidth': 10, 'fillchar': '5'})
call G(39, '%%%f', {'use_winbar': 1})
call G(10, '%.2f', {})
call S('%)', {'maxwidth': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nu rnu
set fdc=auto:3 scl=auto:3 rnu
4,8fold
5,6fold
call S('%{}', {'maxwidth': 20, 'fillchar': '-'})
call S('%O', {'maxwidth': 5})
call G(1, '%@f@x%T', {'maxwidth': 1})
call G(39, '%-3.1f|', {'maxwidth': 3, 'fillchar': '='})
call S('%10f|', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set ro
call G(2, '%5n|', {'use_tabline': 1})
call G(39, '%3(%=x%)', {})
call S('%{%''%C%s''%}', {'maxwidth': 20, 'fillchar': '-'})
call G(2, '%=', {'maxwidth': 40, 'fillchar': 'é'})
call S('%l', {'use_tabline': 1})
call G(2, '%5n|', {})
call G(39, '%z', {'use_winbar': 1})
call S('%{%''%f''%}', {'maxwidth': 20})
call S('%z', {'use_winbar': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set ro
sign define a text=A texthl=Todo numhl=Search culhl=Error
sign define b text=BB
sign place 1 line=2 name=a buffer=1
sign place 2 line=3 name=b buffer=1
sign place 3 line=3 name=a buffer=1
call S('%o', {'use_tabline': 1})
call G(39, '%k', {'maxwidth': 20, 'fillchar': '-'})
call S('%w', {})
call S('%.', {'use_tabline': 1})
call S('%{"\x01"}', {'use_winbar': 1})
call S('%=', {'maxwidth': 1})
call S('%{}', {'use_tabline': 1})
call S('%<abcdef', {'use_tabline': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(3, '%l%s', {'maxwidth': 20})
call G(10, '%.', {'maxwidth': 40, 'fillchar': 'é'})
call G(5, '%O', {})
call S('%!1', {'maxwidth': 5})
call G(1, '%-', {'maxwidth': 1})
call S('%{%''%%f''%}', {'maxwidth': 20, 'fillchar': '-'})
call S('x%#Normal#%{''''}%#Error#', {'maxwidth': 40, 'fillchar': 'é'})
call S('%)', {'maxwidth': 10, 'fillchar': '5'})
call G(2, '%-5(ab%)', {'maxwidth': 20, 'fillchar': '-'})
call S('abc%<def', {'maxwidth': 10, 'fillchar': '5'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%.3(abcdef%)', {'maxwidth': 5})
call S('%#Foo bar#x', {'maxwidth': 20})
call G(5, '%(', {'maxwidth': 1})
call G(1, '%#Foo bar#x', {'maxwidth': 1})
call S('%H', {'maxwidth': 40, 'fillchar': 'é'})
call S('%T', {'maxwidth': 20, 'fillchar': '-'})
call G(3, '%{g:actual_curwin}', {'maxwidth': 20, 'fillchar': '-'})
call G(39, '%$Error$x', {'maxwidth': 40, 'fillchar': 'é'})
call G(10, 'a%=b', {'maxwidth': 3, 'fillchar': '='})
call S('%R', {'maxwidth': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set et
normal! 4G
call S('%M', {'use_winbar': 1})
call S('%{%''%C%s''%}', {'maxwidth': 20})
call S('%{v:lnum}', {'maxwidth': 3, 'fillchar': '='})
call S('%t', {'maxwidth': 20, 'fillchar': '-'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set et
normal! 4G
normal! 12G3|
call G(1, '%.', {'maxwidth': 3, 'fillchar': '='})
call G(3, '%#Foo bar#x', {})
call G(39, '%10.3f|', {'maxwidth': 20, 'fillchar': '-'})
call S('%{%x}', {'maxwidth': 3, 'fillchar': '='})
call S('%-3C|%3s|', {'use_winbar': 1})
call G(3, '%r', {'maxwidth': 20})
call G(5, '%5n|', {'maxwidth': 20, 'fillchar': '-'})
call G(3, '%1*x%2*y%0*z', {'maxwidth': 3, 'fillchar': '='})
call G(3, '%{v:lnum}', {'maxwidth': 20, 'fillchar': '-'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%y', {'maxwidth': 20})
call G(5, '%v', {'maxwidth': 10, 'fillchar': '5'})
call G(5, '%{"a\tb"}', {'maxwidth': 40, 'fillchar': 'é'})
call G(39, '%10f|', {'maxwidth': 10, 'fillchar': '5'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(1, '%=%C%=%s%=', {'maxwidth': 20})
call S('%(a%=b%)', {'maxwidth': 10, 'fillchar': '5'})
call S('%m', {'maxwidth': 3, 'fillchar': '='})
call G(3, '%10.3f|', {'maxwidth': 40, 'fillchar': 'é'})
call S('%{&ft}', {'maxwidth': 5})
call G(39, '%1*x%2*y%0*z', {'maxwidth': 40, 'fillchar': 'é'})
call S('%v', {'maxwidth': 20})
call S('%@f@x%T', {'maxwidth': 40, 'fillchar': 'é'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
2,5fold
3,4fold
call G(1, '%{winnr()}', {'maxwidth': 3, 'fillchar': '='})
call G(2, '%{', {'maxwidth': 5})
call S('%{''é''}%f', {'maxwidth': 10, 'fillchar': '5'})
call G(39, '%{"a\tb"}', {'maxwidth': 20, 'fillchar': '-'})
call G(39, '%{''é''}%f', {'maxwidth': 20, 'fillchar': '-'})
call S('%5.2(abc%)', {'maxwidth': 20, 'fillchar': '-'})
call G(2, '%.1n', {'maxwidth': 3, 'fillchar': '='})
call G(10, 'abc%<def', {'maxwidth': 20, 'fillchar': '-'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set cul nu
call G(10, '%{''a''}', {'maxwidth': 40, 'fillchar': 'é'})
call S('%1*x%2*y%0*z', {'maxwidth': 20, 'fillchar': '-'})
call G(3, '%R', {'maxwidth': 20})
call S('%99n', {'maxwidth': 1})
call S('a%=b%=c', {'use_winbar': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(39, '%@Cb@%l%T%C', {'maxwidth': 5})
call S('%-5n|', {'use_winbar': 1})
call G(39, '%!''%f''', {'use_tabline': 1})
call G(1, '%{g:actual_curwin}', {'use_winbar': 1})
call S('%@Cb@%l%T%C', {})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! 12G$
2,5fold
3,4fold
call G(5, '%{%x}', {'maxwidth': 5})
call G(1, '%p', {})
call S('%{%', {'maxwidth': 20})
call G(5, '%$Error$x', {'use_winbar': 1})
call S('%!''%{1}''', {'maxwidth': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nu
call G(5, '%{v:lnum}', {'maxwidth': 20, 'fillchar': '-'})
call S('%s%l', {'use_tabline': 1})
call S('%n', {'maxwidth': 3, 'fillchar': '='})
call G(5, '%-3.1f|', {'use_tabline': 1})
call S('x%#Normal#%{''''}%#Error#', {'maxwidth': 20})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(2, '%(%#Error#x%)', {})
call S('%{1/0}', {'maxwidth': 20, 'fillchar': '-'})
call G(1, '%.', {'use_tabline': 1})
call G(10, '%V', {'maxwidth': 20})
call G(10, '%a', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(3, '%(', {})
call S('%-10f|', {'maxwidth': 20})
call G(5, '%{''%f''}', {'maxwidth': 40, 'fillchar': 'é'})
call G(5, '%p', {'maxwidth': 10, 'fillchar': '5'})
call G(3, '%=', {'use_winbar': 1})
call G(1, '%!''%{1}''', {'maxwidth': 20, 'fillchar': '-'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(10, '%!''%f''', {})
call G(10, '%(%C%)', {'maxwidth': 3, 'fillchar': '='})
call G(10, '%20(a%=b%)', {'use_winbar': 1})
call S('%O', {'maxwidth': 20})
call S('%{''%f''}', {'use_winbar': 1})
call S('%C%#Error#%s%#Search#%l', {'maxwidth': 1})
call G(5, '%5(%C%s%)', {'maxwidth': 40, 'fillchar': 'é'})
call G(3, '%(%)', {'maxwidth': 20})
call S('x%#Normal#%{''''}%#Error#', {'maxwidth': 40, 'fillchar': 'é'})
call S('%{g:actual_curwin}', {'maxwidth': 5})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%20(a%=b%)', {'maxwidth': 1})
call G(3, '%q', {'maxwidth': 40, 'fillchar': 'é'})
call G(2, '%05n', {'use_tabline': 1})
call S('%M', {'maxwidth': 5})
call S('%w', {'maxwidth': 40, 'fillchar': 'é'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%{1/0}', {'maxwidth': 10, 'fillchar': '5'})
call S('%{''%f''}', {'maxwidth': 5})
call S('%0f', {})
call G(10, '%-', {'use_tabline': 1})
call S('%b', {'maxwidth': 3, 'fillchar': '='})
call S('%.1n', {'maxwidth': 3, 'fillchar': '='})
call G(5, '%.1C%.1s', {'maxwidth': 1})
call G(39, '%C%s%=%l ', {'use_tabline': 1})
call G(5, 'a%=b', {'maxwidth': 1})
call G(10, '%{g:actual_curwin}', {'use_winbar': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! 12G3|
call G(10, '%{"\x01"}', {'maxwidth': 5})
call G(10, '%5.2(abc%)', {'maxwidth': 40, 'fillchar': 'é'})
call S('%#Error#x%#Search#y%*z', {'maxwidth': 3, 'fillchar': '='})
call S('%f', {'use_winbar': 1})
call S('%-10f|', {'maxwidth': 20, 'fillchar': '-'})
call S('%{{}}', {'maxwidth': 20})
call G(5, '%{%''%C%s''%}', {'maxwidth': 20, 'fillchar': '-'})
call G(2, 'a%=b%=c', {'maxwidth': 40, 'fillchar': 'é'})
call S('%.', {})
call S('%Y', {'maxwidth': 20})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set ro
set fdc=auto:3 scl=auto:3 rnu
4,8fold
5,6fold
call G(1, '%R', {'maxwidth': 5})
call S('%-10f|', {'maxwidth': 20, 'fillchar': '-'})
call G(3, '%k', {'maxwidth': 5})
call S('%r', {})
call G(39, '%(%)', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%W', {'maxwidth': 20, 'fillchar': '-'})
call G(39, '%.1C%.1s', {'use_winbar': 1})
call S('%5', {'maxwidth': 10, 'fillchar': '5'})
call S('%-3C|%3s|', {'maxwidth': 40, 'fillchar': 'é'})
call G(39, '%1*x%2*y%0*z', {'maxwidth': 20})
call S('%r', {'use_winbar': 1})
call S('%1*%(%0*%)', {'maxwidth': 20, 'fillchar': '-'})
call S('%-5.3(abcdefghij%)', {'maxwidth': 20})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set ft=lua
call G(10, '%P', {'maxwidth': 20, 'fillchar': '-'})
call G(39, '%t', {})
call G(39, '%w', {'maxwidth': 10, 'fillchar': '5'})
call S('%{&ft}', {'use_tabline': 1})
call G(1, '%M', {'use_winbar': 1})
call G(2, '%{', {'maxwidth': 40, 'fillchar': 'é'})
call G(5, '%@Cb@%l%T%C', {'maxwidth': 20, 'fillchar': '-'})
call S('%%%f', {'use_winbar': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
2,5fold
3,4fold
normal! zR
call G(3, '%-3.1f|', {'maxwidth': 20})
call G(2, '%{g:actual_curbuf}', {'maxwidth': 20, 'fillchar': '-'})
call G(5, 'a%=b', {'maxwidth': 20})
call S('%{%', {})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set fdc=auto:3 scl=auto:3 rnu
4,8fold
5,6fold
call S('%#Foo bar#x', {'maxwidth': 20, 'fillchar': '-'})
call G(5, '%{%''%C%s''%}', {'maxwidth': 3, 'fillchar': '='})
call S('%p', {})
call G(5, '%{', {'maxwidth': 20, 'fillchar': '-'})
call S('%1*x%2*y%0*z', {'maxwidth': 10, 'fillchar': '5'})
call S('%{%''%1*''%}', {'maxwidth': 3, 'fillchar': '='})
call G(1, '%N', {'maxwidth': 1})
call S('%{[1]}', {'maxwidth': 20, 'fillchar': '-'})
call G(1, '%l%s', {'maxwidth': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
sign define a text=A texthl=Todo numhl=Search culhl=Error
sign define b text=BB
sign place 1 line=2 name=a buffer=1
sign place 2 line=3 name=b buffer=1
sign place 3 line=3 name=a buffer=1
2,5fold
call S('%{''é''}%f', {'maxwidth': 10, 'fillchar': '5'})
call G(1, '%{1+1}', {'use_tabline': 1})
call S('%3(%=x%)', {'maxwidth': 3, 'fillchar': '='})
call G(10, '%k', {'maxwidth': 10, 'fillchar': '5'})
call S('%.1n', {'maxwidth': 20})
call S('%B', {'maxwidth': 1})
call G(3, '%-3.1f|', {'maxwidth': 10, 'fillchar': '5'})
call G(5, '%{''%f''}', {'maxwidth': 40, 'fillchar': 'é'})
call S('%S', {'use_tabline': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%-5.3(abcdefghij%)', {'maxwidth': 20})
call G(2, '%a', {'maxwidth': 20})
call S('%5n|', {'maxwidth': 20})
call S('%#Foo bar#x', {'maxwidth': 3, 'fillchar': '='})
call G(1, '%V', {'use_tabline': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%y', {})
call G(2, '%l%s', {'maxwidth': 1})
call S('%@f@x%T', {'maxwidth': 20, 'fillchar': '-'})
call G(5, '%{%x}', {'maxwidth': 20, 'fillchar': '-'})
call G(3, '%.1C%.1s', {})
call S('%y', {'maxwidth': 5})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(10, '%C', {'maxwidth': 20})
call G(5, '%.3(abcdef%)', {'maxwidth': 20})
call G(1, '%(%C%)', {'maxwidth': 5})
call S('%.2f', {})
call S('%-10f|', {'maxwidth': 20})
call G(3, 'a%=b', {'use_winbar': 1})
call G(1, 'x%#Normal#%{''''}%#Error#', {'maxwidth': 20})
call S('%%', {'maxwidth': 3, 'fillchar': '='})
call G(3, '%(a%=b%)', {'use_tabline': 1})
call G(39, '%s', {'maxwidth': 40, 'fillchar': 'é'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
2,5fold
3,4fold
normal! 12G$
call S('%y', {'maxwidth': 5})
call S('%!''%f''', {})
call G(2, '%f', {'maxwidth': 5})
call G(39, '%(a%=b%)', {'maxwidth': 20, 'fillchar': '-'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%{''%f''}', {'use_winbar': 1})
call G(1, '%3(%=x%)', {'maxwidth': 3, 'fillchar': '='})
call S('%{[1]}', {'maxwidth': 10, 'fillchar': '5'})
call S('%.3(abcdef%)', {})
call G(39, '%V', {})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%!''%f''', {'maxwidth': 40, 'fillchar': 'é'})
call G(5, '%v', {'maxwidth': 20, 'fillchar': '-'})
call S('%z', {'maxwidth': 5})
call G(1, '%z', {'use_winbar': 1})
call G(1, '%t', {'maxwidth': 40, 'fillchar': 'é'})
call G(5, '%{%}', {'use_winbar': 1})
call S('%1*%(%0*%)', {'maxwidth': 1})
call G(39, '%!''%f''', {'maxwidth': 3, 'fillchar': '='})
call S('%2.1(éé%)', {'use_tabline': 1})
call G(39, '%f', {'maxwidth': 5})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
2,5fold
3,4fold
2,5fold
3,4fold
normal! zR
call G(39, '%c', {'use_tabline': 1})
call G(39, '%.1C%.1s', {'maxwidth': 1})
call S('%H', {'maxwidth': 40, 'fillchar': 'é'})
call G(1, '%o', {'maxwidth': 20, 'fillchar': '-'})
call G(1, '%T', {'use_winbar': 1})
call S('%{}', {'maxwidth': 3, 'fillchar': '='})
call S('%{%''%f''%}', {'use_winbar': 1})
call S('%<abcdef', {'use_tabline': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set ro
set rnu
call S('%@f@x%T', {'maxwidth': 3, 'fillchar': '='})
call S('%v', {'maxwidth': 10, 'fillchar': '5'})
call S('%<abcdef', {'use_tabline': 1})
call G(3, '%h', {})
call S('%L', {'maxwidth': 3, 'fillchar': '='})
call G(1, '%.', {'maxwidth': 5})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! 12G$
set rnu
call S('%{"a\tb"}', {})
call G(3, '%k', {'maxwidth': 1})
call S('%r', {'use_winbar': 1})
call G(5, '%-5.3(abcdefghij%)', {'maxwidth': 20})
call S('%20(a%=b%)', {'maxwidth': 5})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
2,5fold
3,4fold
set nu rnu
call S('%w', {'use_tabline': 1})
call S('%{&ft}', {})
call G(1, '%=%C%=%s%=', {'maxwidth': 20})
call G(1, '%R', {})
call S('%!''%f''', {'maxwidth': 1})
call S('%{"\x01"}', {'maxwidth': 20})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set rnu
normal! 12G$
call G(5, '%h', {'maxwidth': 20, 'fillchar': '-'})
call S('%P', {'maxwidth': 1})
call G(2, '%(%)', {'maxwidth': 3, 'fillchar': '='})
call S('%1*%(%0*%)', {'use_tabline': 1})
call G(1, '%-3.1f|', {})
call S('%y', {})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%%%f', {'maxwidth': 5})
call S('%C', {'maxwidth': 20, 'fillchar': '-'})
call S('%(%C%)', {'maxwidth': 20})
call G(5, '%-3C|%3s|', {'maxwidth': 10, 'fillchar': '5'})
call S('%{1/0}', {'maxwidth': 20, 'fillchar': '-'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
setlocal ft=markdown
set cul nu
call S('%(%)', {})
call S('%1Tx%X', {'maxwidth': 3, 'fillchar': '='})
call G(1, '%{v:lnum}', {'use_winbar': 1})
call G(39, '%{1/0}', {'maxwidth': 10, 'fillchar': '5'})
call G(3, '%.', {'maxwidth': 20, 'fillchar': '-'})
call S('%.3(abcdef%)', {'maxwidth': 20})
call S('%5n|', {'use_tabline': 1})
call G(39, '%a', {})
call S('%%%f', {'maxwidth': 1})
call S('%5(ab%)', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set fdc=2 scl=yes
set rnu
call S('%10f|', {'use_tabline': 1})
call G(1, '%h', {'maxwidth': 10, 'fillchar': '5'})
call S('%-5.3(abcdefghij%)', {'maxwidth': 5})
call S('%1Tx%X', {'use_tabline': 1})
call S('%.', {})
call G(3, '%n', {'use_tabline': 1})
call S('%{%''%%{1}''%}', {'maxwidth': 10, 'fillchar': '5'})
call S('%P', {'maxwidth': 5})
call G(39, '%{g:actual_curwin}', {'use_tabline': 1})
call S('%{&nu}', {'maxwidth': 40, 'fillchar': 'é'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! 12G$
call S('a%=b%=c', {'maxwidth': 10, 'fillchar': '5'})
call G(39, '%20(a%=b%)', {'maxwidth': 5})
call S('%-10f|', {'maxwidth': 1})
call G(3, '%-5(ab%)', {'maxwidth': 20})
call S('%{''a''}', {'maxwidth': 1})
call S('%b', {'maxwidth': 40, 'fillchar': 'é'})
call G(39, '%.3L', {'maxwidth': 20})
call S('%{%''%%f''%}', {'maxwidth': 10, 'fillchar': '5'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(3, '%m', {'maxwidth': 5})
call G(10, '%!''%{1}''', {'maxwidth': 5})
call S('%.2f', {'maxwidth': 20})
call G(1, '%c', {'maxwidth': 20})
call G(5, '%H', {'use_winbar': 1})
call G(10, '%!''%{1}''', {'maxwidth': 10, 'fillchar': '5'})
call G(1, '%6(éé%)', {})
call G(5, '%w', {'use_winbar': 1})
call G(10, '%l', {'use_tabline': 1})
call S('%!1', {'use_tabline': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
2,5fold
3,4fold
normal! 12G3|
call G(1, '%{%''%f''%}', {'maxwidth': 3, 'fillchar': '='})
call G(2, '%z', {'maxwidth': 1})
call G(1, '%{&nu}', {'use_winbar': 1})
call S('%=%C%=%s%=', {})
call G(5, '%-5(ab%)', {'use_winbar': 1})
call S('%o', {'maxwidth': 40, 'fillchar': 'é'})
call G(39, '%!1', {'maxwidth': 20})
call G(39, '%B', {'maxwidth': 1})
call G(3, '%@f@x%T', {'maxwidth': 20})
call G(2, '%.1C%.1s', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nu
set fdc=3 scl=yes:2 nu cul
2,5fold
3,4fold
sign define a text=A
sign place 1 line=3 name=a buffer=1
call G(1, '%<abcdef', {})
call S('%.3(abcdef%)', {'maxwidth': 10, 'fillchar': '5'})
call G(39, '%l%s', {'use_winbar': 1})
call S('%1Tx%X', {'maxwidth': 40, 'fillchar': 'é'})
call S('%{}', {'use_tabline': 1})
call S('%5n|', {'use_tabline': 1})
call S('%k', {'maxwidth': 20})
call S('%10f|', {'maxwidth': 10, 'fillchar': '5'})
call S('%{1+1}', {'maxwidth': 20, 'fillchar': '-'})
call G(10, '%$Error$x', {'maxwidth': 40, 'fillchar': 'é'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
2,5fold
2,5fold
3,4fold
normal! zR
call S('%r', {'maxwidth': 20, 'fillchar': '-'})
call S('%20(a%=b%)', {'maxwidth': 20, 'fillchar': '-'})
call G(1, '%5(%C%s%)', {'maxwidth': 10, 'fillchar': '5'})
call G(39, '%{%', {'use_winbar': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! 5G
2,5fold
call G(3, '%{', {'maxwidth': 20, 'fillchar': '-'})
call G(2, '%{g:actual_curbuf}', {'maxwidth': 20})
call G(1, '%#Error#x%#Search#y%*z', {'maxwidth': 20, 'fillchar': '-'})
call S('%1Tx%X', {'use_tabline': 1})
call S('%5(%C%s%)', {'maxwidth': 10, 'fillchar': '5'})
call S('%{{}}', {'maxwidth': 10, 'fillchar': '5'})
call S('%10f|', {})
call S('%{%', {'maxwidth': 1})
call S('%(%)', {'maxwidth': 40, 'fillchar': 'é'})
call G(3, '%$Error$x', {'maxwidth': 20})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%s%l', {'use_winbar': 1})
call G(39, '%{xyz}', {'use_winbar': 1})
call G(5, '%S', {'use_tabline': 1})
call G(39, '%m', {'use_tabline': 1})
call G(1, '%Y', {'maxwidth': 1})
call S('%b', {'maxwidth': 20, 'fillchar': '-'})
call S('%T', {'maxwidth': 20, 'fillchar': '-'})
call G(1, '%{{}}', {'maxwidth': 40, 'fillchar': 'é'})
call G(1, '%k', {'maxwidth': 10, 'fillchar': '5'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
2,5fold
call G(39, '%s', {'maxwidth': 10, 'fillchar': '5'})
call S('%=%C%=%s%=', {'maxwidth': 20})
call G(10, '%(%C%)', {'maxwidth': 10, 'fillchar': '5'})
call S('%{winnr()}', {})
call G(1, '%{}', {'maxwidth': 40, 'fillchar': 'é'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%-5(ab%)', {'use_tabline': 1})
call G(39, '%{}', {})
call G(10, '%$Error$x', {'maxwidth': 10, 'fillchar': '5'})
call S('%5n|', {'maxwidth': 20})
call G(5, '%{''a''}', {})
call G(10, '%5', {'maxwidth': 40, 'fillchar': 'é'})
call S('%5(ab%)', {'use_tabline': 1})
call S('%{%''%f''%}', {'maxwidth': 40, 'fillchar': 'é'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%20(a%=b%)', {'use_winbar': 1})
call S('%L', {'maxwidth': 20, 'fillchar': '-'})
call G(39, '%3(%=x%)', {})
call G(10, '%0f', {'maxwidth': 20, 'fillchar': '-'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(3, '%{%}', {'maxwidth': 3, 'fillchar': '='})
call G(10, '%s', {'maxwidth': 5})
call S('%s', {'maxwidth': 5})
call G(3, '%=%C%=%s%=', {})
call S('%.1C%.1s', {'maxwidth': 1})
call G(39, '%{%''%1*''%}', {'maxwidth': 40, 'fillchar': 'é'})
call G(2, '%-5(ab%)', {'maxwidth': 5})
call S('%{%''%%{1}''%}', {'maxwidth': 1})
call S('%{xyz}', {'maxwidth': 20})
call S('%{[1]}', {'maxwidth': 20})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set scl=number nu
call S('%1*x%2*y%0*z', {'maxwidth': 40, 'fillchar': 'é'})
call S('%(', {'use_winbar': 1})
call G(10, '%m', {})
call G(10, '%=', {'maxwidth': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nu fdc=2 scl=yes:2
sign define a text=A texthl=Todo numhl=Search culhl=Error
sign define b text=BB
sign place 1 line=2 name=a buffer=1
sign place 2 line=3 name=b buffer=1
sign place 3 line=3 name=a buffer=1
call G(39, '%{1+1}', {'maxwidth': 40, 'fillchar': 'é'})
call S('%B', {'maxwidth': 20})
call S('%05n', {'maxwidth': 3, 'fillchar': '='})
call S('%#Error#x%#Search#y%*z', {})
call S('%%', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(3, '%05n', {'use_tabline': 1})
call S('%-5.3(abcdefghij%)', {'use_winbar': 1})
call G(3, '%{''%f''}', {'maxwidth': 20})
call G(5, '%T', {'maxwidth': 40, 'fillchar': 'é'})
call S('%{%''%C%s''%}', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set scl=number nu
set scl=number nu
call G(3, '%l%s', {'use_tabline': 1})
call S('%o', {'maxwidth': 10, 'fillchar': '5'})
call S('%-', {'maxwidth': 10, 'fillchar': '5'})
call G(2, '%S', {'maxwidth': 10, 'fillchar': '5'})
call G(5, '%{"\x01"}', {'maxwidth': 1})
call S('%)', {'use_winbar': 1})
call G(3, '%5(%C%s%)', {'maxwidth': 10, 'fillchar': '5'})
call S('%m', {'maxwidth': 5})
call G(39, '%{%''%f''%}', {'use_tabline': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%k', {'maxwidth': 40, 'fillchar': 'é'})
call G(2, '%2.1(éé%)', {'maxwidth': 10, 'fillchar': '5'})
call G(5, '%(%C%)', {'use_tabline': 1})
call S('%{[1]}', {'use_winbar': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(2, '%q', {'use_winbar': 1})
call S('%3(%=x%)', {'maxwidth': 20})
call S('%@f@x%T', {'maxwidth': 20, 'fillchar': '-'})
call G(1, '%Y', {'maxwidth': 10, 'fillchar': '5'})
call G(39, '%{%''%%f''%}', {'maxwidth': 5})
call S('%{%''%C%s''%}', {})
call S('%%%f', {'maxwidth': 3, 'fillchar': '='})
call G(1, '%.', {'maxwidth': 3, 'fillchar': '='})
call G(3, '%5', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! x
call S('%{''é''}%f', {'use_winbar': 1})
call G(2, '%(a%=b%)', {'maxwidth': 10, 'fillchar': '5'})
call S('%(%f%)', {'maxwidth': 5})
call G(1, '%C%s%=%l ', {'maxwidth': 1})
call S('%-.', {'maxwidth': 20, 'fillchar': '-'})
call G(10, '%(a%=b%)', {'use_tabline': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(39, '%p', {'use_winbar': 1})
call S('%-3C|%3s|', {'maxwidth': 20})
call G(1, '%$Error$x', {'maxwidth': 10, 'fillchar': '5'})
call G(5, '%5', {})
call S('%!1', {})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set rnu
call G(10, '%.2f', {'maxwidth': 3, 'fillchar': '='})
call S('%t', {'maxwidth': 1})
call G(39, '%-10f|', {'maxwidth': 20})
call G(5, '%t', {'maxwidth': 40, 'fillchar': 'é'})
call S('%#Foo bar#x', {'maxwidth': 40, 'fillchar': 'é'})
call G(5, '%)', {})
call G(2, '%{%''%%{1}''%}', {'maxwidth': 10, 'fillchar': '5'})
call G(2, '%!1', {'maxwidth': 3, 'fillchar': '='})
call G(5, 'a%=b', {'use_winbar': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! x
call S('%{%''%%{1}''%}', {'maxwidth': 1})
call G(1, '%-', {'maxwidth': 40, 'fillchar': 'é'})
call G(2, '%-5.3(abcdefghij%)', {'maxwidth': 5})
call S('abc%<def', {})
call G(39, '%{''a''}', {'maxwidth': 3, 'fillchar': '='})
call G(1, '%Y', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set fdc=3 scl=yes:2 nu cul
2,5fold
3,4fold
sign define a text=A
sign place 1 line=3 name=a buffer=1
call G(10, 'x%#Normal#%{''''}%#Error#', {'maxwidth': 10, 'fillchar': '5'})
call S('%0f', {'use_winbar': 1})
call G(2, '%{{}}', {'maxwidth': 1})
call G(10, '%)', {'maxwidth': 3, 'fillchar': '='})
call S('%{&ft}', {'maxwidth': 20, 'fillchar': '-'})
call S('%{', {'maxwidth': 20, 'fillchar': '-'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(2, 'abc%<def', {'maxwidth': 20})
call S('%{&nu}', {'maxwidth': 40, 'fillchar': 'é'})
call G(3, '%{''é''}%f', {'maxwidth': 1})
call G(3, '%05n', {'maxwidth': 40, 'fillchar': 'é'})
call S('%{%', {'maxwidth': 40, 'fillchar': 'é'})
call S('%1*x%2*y%0*z', {'maxwidth': 40, 'fillchar': 'é'})
call S('%{%}', {'maxwidth': 20})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%{''a''}', {'maxwidth': 3, 'fillchar': '='})
call S('%{''%f''}', {'use_winbar': 1})
call G(2, '%o', {'use_winbar': 1})
call S('%{%''%%{1}''%}', {})
call G(5, '%-3.1f|', {'maxwidth': 10, 'fillchar': '5'})
call S('abc%<def', {'maxwidth': 20})
call G(2, '%a', {'maxwidth': 1})
call G(3, '%(a%=b%)', {})
call G(39, '%C%#Error#%s%#Search#%l', {'maxwidth': 20})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(10, '%-3.1f|', {'maxwidth': 10, 'fillchar': '5'})
call S('%{''a''}', {'maxwidth': 1})
call S('%(%f%)', {'maxwidth': 20, 'fillchar': '-'})
call S('%C%s%=%l ', {'maxwidth': 40, 'fillchar': 'é'})
call G(2, '%=%C%=%s%=', {'use_winbar': 1})
call S('%-3C|%3s|', {'maxwidth': 40, 'fillchar': 'é'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nu fdc=2 scl=yes:2
call S('%)', {'use_winbar': 1})
call G(1, '%{[1]}', {'maxwidth': 10, 'fillchar': '5'})
call S('%.', {'maxwidth': 40, 'fillchar': 'é'})
call G(10, '%@f@x%T', {'maxwidth': 1})
call S('%c', {})
call S('%z', {'maxwidth': 10, 'fillchar': '5'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set fdc=2 scl=yes
2,5fold
3,4fold
call G(5, '%f', {})
call G(39, '%k', {'maxwidth': 20})
call S('%Y', {'maxwidth': 20})
call G(1, '%{''a''}', {'use_tabline': 1})
call S('%P', {'maxwidth': 20, 'fillchar': '-'})
call S('%O', {'maxwidth': 20, 'fillchar': '-'})
call S('%5(ab%)', {'maxwidth': 5})
call G(1, '%o', {'maxwidth': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set scl=number nu
call S('%(%f%)', {'maxwidth': 40, 'fillchar': 'é'})
call S('%-', {'maxwidth': 1})
call S('%W', {})
call G(2, '%{''a''}', {'maxwidth': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%{xyz}', {'maxwidth': 5})
call G(39, '%{xyz}', {'maxwidth': 3, 'fillchar': '='})
call G(10, '%!''%{1}''', {'use_winbar': 1})
call S('abc%<def', {'maxwidth': 3, 'fillchar': '='})
call G(1, '%-.', {})
call S('%R', {'maxwidth': 20})
call G(2, '%{%''%%{1}''%}', {'maxwidth': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%{', {'maxwidth': 20, 'fillchar': '-'})
call S('%V', {'maxwidth': 3, 'fillchar': '='})
call G(3, '%5n|', {'use_winbar': 1})
call S('%m', {'use_winbar': 1})
call S('%3(%=x%)', {'maxwidth': 10, 'fillchar': '5'})
call S('%R', {'maxwidth': 1})
call G(39, '%0f', {'maxwidth': 20, 'fillchar': '-'})
call S('%(%f%)', {'maxwidth': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%10f|', {'maxwidth': 1})
call G(2, 'x%#Normal#%{''''}%#Error#', {'maxwidth': 20, 'fillchar': '-'})
call S('%{"a\tb"}', {'maxwidth': 20})
call G(2, '%=', {'maxwidth': 20})
call S('%$Error$x', {'use_tabline': 1})
call S('%5.2(abc%)', {'use_winbar': 1})
call S('%O', {'maxwidth': 40, 'fillchar': 'é'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(2, '%-.', {'maxwidth': 1})
call G(3, '%(%f%)', {'maxwidth': 40, 'fillchar': 'é'})
call S('%(%C%)', {'use_tabline': 1})
call G(10, '%n', {'use_winbar': 1})
call S('%B', {'maxwidth': 1})
call S('%10.3f|', {'maxwidth': 20, 'fillchar': '-'})
call G(3, '%{%x}', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set rnu
2,5fold
3,4fold
call S('%{%', {'maxwidth': 40, 'fillchar': 'é'})
call G(2, '%n', {'maxwidth': 1})
call G(5, '%-', {})
call G(39, 'x%', {'use_winbar': 1})
call S('%<abcdef', {'maxwidth': 3, 'fillchar': '='})
call S('%C', {'maxwidth': 20})
call G(3, '%$Error$x', {'maxwidth': 3, 'fillchar': '='})
call S('%z', {'maxwidth': 20, 'fillchar': '-'})
call S('%p', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
2,5fold
3,4fold
set fdc=3 scl=yes:2 nu cul
2,5fold
3,4fold
sign define a text=A
sign place 1 line=3 name=a buffer=1
call S('%-.', {'maxwidth': 20})
call G(1, '%o', {'maxwidth': 20})
call S('%2.1(éé%)', {'maxwidth': 20})
call G(1, 'a%=b%=c', {})
call G(10, '%{%''%1*''%}', {'use_winbar': 1})
call S('%!1', {'maxwidth': 20, 'fillchar': '-'})
call S('%{xyz}', {'maxwidth': 20, 'fillchar': '-'})
call G(3, '%$Error$x', {'maxwidth': 40, 'fillchar': 'é'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set fdc=3 scl=yes:2 nu cul
2,5fold
3,4fold
sign define a text=A
sign place 1 line=3 name=a buffer=1
set fdc=3 scl=yes:2 nu cul
2,5fold
3,4fold
sign define a text=A
sign place 1 line=3 name=a buffer=1
call G(39, '%6(éé%)', {'maxwidth': 40, 'fillchar': 'é'})
call G(3, '%L', {'maxwidth': 20})
call S('%$Error$x', {})
call G(10, '%{%''%1*''%}', {'use_tabline': 1})
call S('a%=b', {'maxwidth': 10, 'fillchar': '5'})
call G(1, '%{%''%1*''%}', {'maxwidth': 40, 'fillchar': 'é'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! x
call G(3, '%1Tx%X', {'maxwidth': 10, 'fillchar': '5'})
call G(5, '%#Foo bar#x', {'use_winbar': 1})
call S('%(%)', {'use_tabline': 1})
call G(10, '%10f|', {'maxwidth': 5})
call G(39, '%(', {'use_tabline': 1})
call G(39, '%{[1]}', {'maxwidth': 20})
call G(39, '%(', {'maxwidth': 3, 'fillchar': '='})
call G(2, '%.', {'maxwidth': 10, 'fillchar': '5'})
call S('%b', {'maxwidth': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%b', {'maxwidth': 1})
call G(2, '%1Tx%X', {'maxwidth': 20})
call G(5, '%!1', {'maxwidth': 20, 'fillchar': '-'})
call G(5, '%(', {'maxwidth': 3, 'fillchar': '='})
call G(39, '%{''%f''}', {'maxwidth': 5})
call S('%#Error#x%#Search#y%*z', {'maxwidth': 20, 'fillchar': '-'})
call S('%T', {'maxwidth': 1})
call S('%#Foo bar#x', {'maxwidth': 3, 'fillchar': '='})
call S('%10f|', {})
call G(1, '%6(éé%)', {'maxwidth': 5})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nu
set cul nu
call S('%.1C%.1s', {'maxwidth': 20})
call G(3, '%{%x}', {'use_tabline': 1})
call S('%{v:lnum}', {'maxwidth': 40, 'fillchar': 'é'})
call G(10, '%05n', {'use_winbar': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set fdc=2 scl=yes
call G(39, '%)', {})
call S('%.3L', {'maxwidth': 20})
call G(39, '%(%)', {'maxwidth': 20, 'fillchar': '-'})
call G(10, '%=', {'use_tabline': 1})
call S('%C%#Error#%s%#Search#%l', {'maxwidth': 20})
call G(39, '%{%', {'use_tabline': 1})
call G(5, 'a%=b%=c', {'maxwidth': 20, 'fillchar': '-'})
call S('%C', {'use_tabline': 1})
call G(3, '%.', {'use_tabline': 1})
call S('%S', {'use_winbar': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set fdc=auto:3 scl=auto:3 rnu
4,8fold
5,6fold
call G(3, '%{%', {'use_tabline': 1})
call S('%05n', {'maxwidth': 20})
call S('%!1', {'maxwidth': 20})
call S('%=', {'maxwidth': 20})
call G(3, '%<abcdef', {'maxwidth': 10, 'fillchar': '5'})
call S('%B', {'maxwidth': 20})
call G(3, '%o', {'maxwidth': 5})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
2,5fold
call G(39, '%W', {'maxwidth': 5})
call S('%6(éé%)', {'maxwidth': 40, 'fillchar': 'é'})
call S('%T', {'maxwidth': 3, 'fillchar': '='})
call G(10, '%z', {'maxwidth': 5})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(2, '%{%x}', {'use_winbar': 1})
call S('%{v:lnum}', {'maxwidth': 5})
call S('a%=b', {'use_tabline': 1})
call G(3, '%{{}}', {'maxwidth': 10, 'fillchar': '5'})
call G(3, '%.1n', {})
call G(2, '%.', {'maxwidth': 20, 'fillchar': '-'})
call G(3, '%99n', {'use_winbar': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
2,5fold
3,4fold
setlocal ft=markdown
call G(2, '%C', {'maxwidth': 10, 'fillchar': '5'})
call G(10, '%C%s%=%l ', {'maxwidth': 10, 'fillchar': '5'})
call S('%{%x}', {'use_winbar': 1})
call S('%Y', {})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set cul nu
call S('%W', {'use_tabline': 1})
call G(3, '%V', {'maxwidth': 1})
call G(2, '%(a%=b%)', {'use_tabline': 1})
call G(1, '%(%)', {'use_winbar': 1})
call G(2, '%{g:actual_curbuf}', {'use_winbar': 1})
call S('%(%#Error#x%)', {})
call S('%C', {'maxwidth': 20})
call S('%3(%=x%)', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nomodifiable
call G(3, '%{1+1}', {'use_tabline': 1})
call S('%(%#Error#x%)', {'maxwidth': 20, 'fillchar': '-'})
call G(39, '%(%)', {'maxwidth': 40, 'fillchar': 'é'})
call G(2, '%l', {'maxwidth': 3, 'fillchar': '='})
call S('%.3L', {'maxwidth': 40, 'fillchar': 'é'})
call G(1, '%10f|', {'use_winbar': 1})
call G(10, '%{&nu}', {'maxwidth': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(5, '%(%#Error#x%)', {'use_tabline': 1})
call S('%{[1]}', {'maxwidth': 20, 'fillchar': '-'})
call S('%{''a''}', {})
call S('%{''a''}', {'maxwidth': 20})
call G(3, '%(%C%)', {'use_winbar': 1})
call G(2, '%{winnr()}', {'use_winbar': 1})
call S('%{g:actual_curwin}', {'maxwidth': 10, 'fillchar': '5'})
call G(10, '%(%#Error#%)', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nu
setlocal ft=markdown
call S('%05n', {'maxwidth': 5})
call G(10, '%M', {'maxwidth': 5})
call S('%l%s', {'maxwidth': 3, 'fillchar': '='})
call S('%2.1(éé%)', {'maxwidth': 3, 'fillchar': '='})
call G(1, '%v', {'maxwidth': 40, 'fillchar': 'é'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nu rnu
call S('%%%f', {'use_winbar': 1})
call G(5, '%3(%=x%)', {'maxwidth': 1})
call G(5, '%.3L', {'maxwidth': 40, 'fillchar': 'é'})
call S('%y', {'maxwidth': 5})
call G(39, '%20(a%=b%)', {'maxwidth': 20})
call G(1, '%B', {'maxwidth': 10, 'fillchar': '5'})
call S('%C', {'maxwidth': 20, 'fillchar': '-'})
call S('%0f', {'use_winbar': 1})
call G(2, '%{1+1}', {'maxwidth': 20, 'fillchar': '-'})
call G(1, '%{%', {'maxwidth': 20})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%{&nu}', {'use_winbar': 1})
call S('%3(%=x%)', {'maxwidth': 20, 'fillchar': '-'})
call G(3, '%#Foo bar#x', {'maxwidth': 3, 'fillchar': '='})
call G(5, '%{%}', {'maxwidth': 20})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set fdc=auto:3 scl=auto:3 rnu
4,8fold
5,6fold
call G(5, '%{xyz}', {'maxwidth': 20, 'fillchar': '-'})
call G(1, '%(%#Error#%)', {'maxwidth': 40, 'fillchar': 'é'})
call S('%!''%{1}''', {'maxwidth': 20, 'fillchar': '-'})
call G(10, '%!1', {'maxwidth': 10, 'fillchar': '5'})
call S('%n', {'maxwidth': 10, 'fillchar': '5'})
call S('%05n', {'maxwidth': 3, 'fillchar': '='})
call G(10, '%{v:lnum}', {'maxwidth': 5})
call S('%y', {})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%(%)', {'maxwidth': 1})
call G(39, '%O', {'maxwidth': 40, 'fillchar': 'é'})
call G(39, '%{%}', {'use_winbar': 1})
call S('%{[1]}', {'maxwidth': 20})
call S('%b', {'use_winbar': 1})
call G(5, '%{winnr()}', {'use_tabline': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set rnu
call G(3, '%{[1]}', {'maxwidth': 20})
call S('%l%s', {'maxwidth': 20})
call S('%N', {'maxwidth': 20, 'fillchar': '-'})
call G(10, '%{''%f''}', {'use_tabline': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%l%s', {'maxwidth': 1})
call S('%#Error#x%#Search#y%*z', {'maxwidth': 10, 'fillchar': '5'})
call G(2, '%<abcdef', {'maxwidth': 10, 'fillchar': '5'})
call S('%a', {'maxwidth': 20})
call S('%.2f', {'maxwidth': 1})
call G(10, '%{1+1}', {'maxwidth': 1})
call S('%(', {'maxwidth': 20})
call S('%@f@x%T', {'maxwidth': 20})
call S('%-3C|%3s|', {'maxwidth': 3, 'fillchar': '='})
call S('%(%)', {'maxwidth': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(39, '%%', {'use_winbar': 1})
call S('%10.3f|', {'maxwidth': 20})
call G(5, '%h', {'use_tabline': 1})
call G(1, '%r', {'maxwidth': 5})
call G(10, '%!''%{1}''', {'use_tabline': 1})
call S('%b', {'maxwidth': 40, 'fillchar': 'é'})
call S('%10.3f|', {})
call G(5, '%N', {'maxwidth': 3, 'fillchar': '='})
call S('%@f@x%T', {'maxwidth': 20})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(39, '%a', {'maxwidth': 10, 'fillchar': '5'})
call S('%#Foo bar#x', {'use_tabline': 1})
call S('%1*x%2*y%0*z', {'maxwidth': 10, 'fillchar': '5'})
call G(39, '%#Foo bar#x', {'maxwidth': 3, 'fillchar': '='})
call G(2, '%#Error#x%#Search#y%*z', {})
call G(10, '%{&ft}', {'maxwidth': 10, 'fillchar': '5'})
call G(5, '%h', {'maxwidth': 20, 'fillchar': '-'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(3, '%p', {})
call S('%#Error#x%#Search#y%*z', {'maxwidth': 10, 'fillchar': '5'})
call S('%.', {'maxwidth': 3, 'fillchar': '='})
call G(1, '%-5.3(abcdefghij%)', {'maxwidth': 1})
call S('%{', {'use_tabline': 1})
call G(1, '%1Tx%X', {'maxwidth': 5})
call G(10, '%-5.3(abcdefghij%)', {'use_tabline': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nu rnu
call G(3, '%t', {'maxwidth': 1})
call G(5, '%!1', {'maxwidth': 3, 'fillchar': '='})
call S('%@f@x%T', {'maxwidth': 3, 'fillchar': '='})
call S('%{"a\tb"}', {'maxwidth': 3, 'fillchar': '='})
call G(1, '%{&nu}', {'use_winbar': 1})
call S('%-3C|%3s|', {'maxwidth': 20})
call S('%{v:lnum}', {'maxwidth': 20, 'fillchar': '-'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(1, '%{g:actual_curwin}', {'use_tabline': 1})
call S('%O', {'use_winbar': 1})
call G(5, '%(%#Error#%)', {'maxwidth': 20})
call S('%{fnamemodify(bufname(), '':t'')}', {'use_winbar': 1})
call G(39, '%#Foo bar#x', {'maxwidth': 5})
call G(39, '%O', {'maxwidth': 10, 'fillchar': '5'})
call G(3, '%99n', {'use_winbar': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(10, '%!''%f''', {'use_tabline': 1})
call G(10, '%{', {'maxwidth': 3, 'fillchar': '='})
call S('%1*x%2*y%0*z', {'maxwidth': 5})
call S('%10f|', {'maxwidth': 10, 'fillchar': '5'})
call S('%l%s', {'use_tabline': 1})
call G(39, '%@Cb@%l%T%C', {'maxwidth': 1})
call G(39, '%{"a\tb"}', {'use_winbar': 1})
call G(1, '%@Cb@%l%T%C', {'maxwidth': 20})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%l', {})
call S('%L', {'use_tabline': 1})
call G(5, '%O', {'use_winbar': 1})
call S('%10.3f|', {'maxwidth': 5})
call G(5, '%(%)', {'use_winbar': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set fdc=2 scl=yes
call S('%{[1]}', {'use_tabline': 1})
call S('%-3.1f|', {'maxwidth': 40, 'fillchar': 'é'})
call G(5, '%{%''%%{1}''%}', {'use_tabline': 1})
call G(39, '%5(ab%)', {})
call S('%{g:actual_curwin}', {'use_winbar': 1})
call G(1, '%1*x%2*y%0*z', {'use_tabline': 1})
call S('%-5n|', {'maxwidth': 40, 'fillchar': 'é'})
call G(1, '%.1n', {'maxwidth': 20, 'fillchar': '-'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%5.2(abc%)', {'maxwidth': 40, 'fillchar': 'é'})
call G(5, '%1*x%2*y%0*z', {'use_tabline': 1})
call G(1, '%%', {'use_tabline': 1})
call S('%(a%=b%)', {'maxwidth': 20, 'fillchar': '-'})
call G(39, '%5(ab%)', {'use_tabline': 1})
call G(1, '%{"a\tb"}', {'maxwidth': 3, 'fillchar': '='})
call G(39, '%{&ft}', {'maxwidth': 20, 'fillchar': '-'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%p', {'maxwidth': 10, 'fillchar': '5'})
call S('%)', {'maxwidth': 20})
call S('%$Error$x', {})
call S('%r', {'maxwidth': 20, 'fillchar': '-'})
call G(2, '%H', {'maxwidth': 20, 'fillchar': '-'})
call S('%#Error#x%#Search#y%*z', {'maxwidth': 40, 'fillchar': 'é'})
call S('%%', {'maxwidth': 20})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
2,5fold
normal! x
call S('%{}', {'maxwidth': 20, 'fillchar': '-'})
call S('%-5.3(abcdefghij%)', {'maxwidth': 5})
call S('%5(ab%)', {'maxwidth': 40, 'fillchar': 'é'})
call S('%T', {'maxwidth': 1})
call S('%{v:lnum}', {'maxwidth': 20})
call G(3, '%P', {'maxwidth': 20, 'fillchar': '-'})
call S('%1Tx%X', {'use_tabline': 1})
call G(3, '%.3L', {'maxwidth': 3, 'fillchar': '='})
call G(5, '%(%)', {'maxwidth': 20})
call S('%1Tx%X', {'use_winbar': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set fdc=3 scl=yes:2 nu cul
2,5fold
3,4fold
sign define a text=A
sign place 1 line=3 name=a buffer=1
call G(3, '%-3.1f|', {'use_winbar': 1})
call S('%{&ft}', {})
call S('%(', {'maxwidth': 1})
call S('%(%#Error#%)', {'use_tabline': 1})
call S('%{{}}', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%{%''%1*''%}', {'maxwidth': 5})
call G(3, '%(a%=b%)', {'use_tabline': 1})
call G(5, '%{%}', {'maxwidth': 40, 'fillchar': 'é'})
call S('%l', {'maxwidth': 20})
call G(10, '%R', {'maxwidth': 3, 'fillchar': '='})
call S('x%', {'maxwidth': 20})
call G(39, '%-10f|', {})
call G(3, '%{"\x01"}', {'maxwidth': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nu rnu
call S('a%=b%=c', {'maxwidth': 10, 'fillchar': '5'})
call G(39, '%.3L', {'maxwidth': 10, 'fillchar': '5'})
call G(5, '%10.3f|', {'maxwidth': 3, 'fillchar': '='})
call S('%@Cb@%l%T%C', {'use_tabline': 1})
call S('%(%C%)', {'maxwidth': 40, 'fillchar': 'é'})
call S('x%', {'use_winbar': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%l%s', {'maxwidth': 1})
call G(39, '%N', {'maxwidth': 1})
call S('%(%)', {'maxwidth': 10, 'fillchar': '5'})
call G(1, 'a%=b%=c', {'maxwidth': 3, 'fillchar': '='})
call S('%(%#Error#%)', {'maxwidth': 20, 'fillchar': '-'})
call G(10, '%-.', {'maxwidth': 5})
call S('%c', {'maxwidth': 3, 'fillchar': '='})
call G(2, '%-.', {'maxwidth': 20, 'fillchar': '-'})
call G(10, '%-', {'maxwidth': 20})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(3, 'x%', {'use_tabline': 1})
call S('%-', {'use_winbar': 1})
call S('%m', {'use_tabline': 1})
call G(1, 'a%=b', {'maxwidth': 1})
call S('%-5n|', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! 5G
call S('%1Tx%X', {'maxwidth': 20})
call S('abc%<def', {'maxwidth': 20})
call G(3, '%l', {'maxwidth': 10, 'fillchar': '5'})
call G(39, '%{}', {'use_winbar': 1})
call S('%-5.3(abcdefghij%)', {'use_winbar': 1})
call G(3, '%H', {'maxwidth': 1})
call G(10, '%Y', {'use_tabline': 1})
call G(1, '%10.3f|', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! x
normal! 12G$
call S('%.2f', {'maxwidth': 20})
call S('%O', {})
call G(39, '%!''%{1}''', {'use_tabline': 1})
call S('%5(ab%)', {'maxwidth': 3, 'fillchar': '='})
call S('a%=b%=c', {'maxwidth': 40, 'fillchar': 'é'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set fdc=auto:3 scl=auto:3 rnu
4,8fold
5,6fold
2,5fold
3,4fold
call S('%y', {'maxwidth': 1})
call G(39, '%10.3f|', {'maxwidth': 40, 'fillchar': 'é'})
call G(39, '%.2f', {'maxwidth': 3, 'fillchar': '='})
call G(10, '%S', {'maxwidth': 1})
call G(3, '%-3.1f|', {'maxwidth': 1})
call S('x%', {'maxwidth': 5})
call S('%{', {'use_winbar': 1})
call G(3, '%.1n', {'maxwidth': 40, 'fillchar': 'é'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
sign define a text=A texthl=Todo numhl=Search culhl=Error
sign define b text=BB
sign place 1 line=2 name=a buffer=1
sign place 2 line=3 name=b buffer=1
sign place 3 line=3 name=a buffer=1
call G(5, '%{%x}', {'maxwidth': 1})
call G(3, '%#Foo bar#x', {'maxwidth': 40, 'fillchar': 'é'})
call G(10, '%L', {'maxwidth': 20})
call G(5, '%{&ft}', {'maxwidth': 20})
call G(1, '%-3C|%3s|', {'maxwidth': 20})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%t', {'use_tabline': 1})
call S('%{g:actual_curbuf}', {'maxwidth': 20})
call S('x%#Normal#%{''''}%#Error#', {'maxwidth': 10, 'fillchar': '5'})
call S('%3(%=x%)', {'maxwidth': 5})
call S('%{%''%%{1}''%}', {'use_tabline': 1})
call S('%{''é''}%f', {'use_tabline': 1})
call G(3, '%%', {'maxwidth': 20})
call S('%(%#Error#%)', {'maxwidth': 20, 'fillchar': '-'})
call S('%s', {'use_tabline': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
split
wincmd w
call S('%(', {'maxwidth': 1})
call S('%C%#Error#%s%#Search#%l', {'maxwidth': 10, 'fillchar': '5'})
call S('%{%''%%{1}''%}', {'maxwidth': 10, 'fillchar': '5'})
call G(5, '%{''a''}', {'maxwidth': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
2,5fold
3,4fold
normal! zR
call G(10, '%@f@x%T', {'maxwidth': 20})
call S('%O', {'maxwidth': 1})
call G(2, '%{{}}', {'maxwidth': 5})
call G(10, '%{g:actual_curwin}', {})
call G(10, '%{%''%%{1}''%}', {})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(5, '%{v:lnum}', {'maxwidth': 3, 'fillchar': '='})
call G(3, '%.1C%.1s', {'maxwidth': 3, 'fillchar': '='})
call S('%2.1(éé%)', {'maxwidth': 3, 'fillchar': '='})
call S('%-3.1f|', {})
call G(1, '%(%#Error#x%)', {'use_tabline': 1})
call S('%k', {'maxwidth': 20})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set fdc=auto:3 scl=auto:3 rnu
4,8fold
5,6fold
setlocal ft=markdown
call S('%{''%f''}', {'maxwidth': 5})
call S('%%%f', {'maxwidth': 1})
call G(1, '%.', {'use_tabline': 1})
call S('%5.2(abc%)', {'maxwidth': 10, 'fillchar': '5'})
call S('%-5n|', {})
call S('%C', {'use_tabline': 1})
call G(3, 'x%#Normal#%{''''}%#Error#', {'maxwidth': 5})
call S('%-10f|', {'maxwidth': 40, 'fillchar': 'é'})
call S('%a', {'use_winbar': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! 5G
call S('%{[1]}', {'maxwidth': 20, 'fillchar': '-'})
call S('a%=b', {'maxwidth': 5})
call G(2, '%{''a''}', {'use_tabline': 1})
call G(10, '%n', {'maxwidth': 3, 'fillchar': '='})
call G(3, '%{''é''}%f', {'maxwidth': 10, 'fillchar': '5'})
call S('%v', {'maxwidth': 20, 'fillchar': '-'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%{v:lnum}', {'maxwidth': 5})
call G(5, '%C%s%=%l ', {'maxwidth': 10, 'fillchar': '5'})
call G(10, '%#Foo bar#x', {'maxwidth': 10, 'fillchar': '5'})
call G(1, '%C%#Error#%s%#Search#%l', {'maxwidth': 1})
call S('%{fnamemodify(bufname(), '':t'')}', {'maxwidth': 10, 'fillchar': '5'})
call G(1, '%(%C%)', {'maxwidth': 10, 'fillchar': '5'})
call G(1, '%a', {})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nu fdc=2 scl=yes:2
setlocal ft=markdown
call G(39, '%v', {'use_tabline': 1})
call S('%{1/0}', {'maxwidth': 20, 'fillchar': '-'})
call S('%O', {'use_tabline': 1})
call S('%n', {'maxwidth': 3, 'fillchar': '='})
call G(1, '%w', {'maxwidth': 20, 'fillchar': '-'})
call G(2, '%M', {'maxwidth': 40, 'fillchar': 'é'})
call G(1, '%@Cb@%l%T%C', {'maxwidth': 3, 'fillchar': '='})
call G(2, '%O', {'maxwidth': 40, 'fillchar': 'é'})
call G(1, '%-5.3(abcdefghij%)', {'maxwidth': 20})
call G(10, '%{', {'maxwidth': 5})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(3, '%-5.3(abcdefghij%)', {})
call G(2, '%o', {'maxwidth': 1})
call G(1, 'x%', {})
call G(39, '%{}', {})
call S('%{{}}', {'maxwidth': 20, 'fillchar': '-'})
call S('%!''%f''', {'maxwidth': 5})
call S('%-5(ab%)', {'maxwidth': 3, 'fillchar': '='})
call G(10, 'a%=b', {'use_tabline': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! x
set rnu
call S('%{%''%f''%}', {'maxwidth': 5})
call G(3, '%0f', {'maxwidth': 3, 'fillchar': '='})
call S('%-5.3(abcdefghij%)', {'maxwidth': 20, 'fillchar': '-'})
call G(5, '%(%#Error#x%)', {'maxwidth': 20, 'fillchar': '-'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
split
wincmd w
call S('x%#Normal#%{''''}%#Error#', {'maxwidth': 40, 'fillchar': 'é'})
call G(39, '%(%f%)', {'maxwidth': 5})
call G(39, '%{"\x01"}', {'maxwidth': 1})
call G(3, '%{%''%%{1}''%}', {'use_tabline': 1})
call S('%.3L', {'use_winbar': 1})
call S('%s%l', {'maxwidth': 40, 'fillchar': 'é'})
call G(1, '%{''%f''}', {'use_tabline': 1})
call S('%=%C%=%s%=', {'use_tabline': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nu fdc=2 scl=yes:2
call G(3, '%20(a%=b%)', {'maxwidth': 10, 'fillchar': '5'})
call G(2, 'x%#Normal#%{''''}%#Error#', {'maxwidth': 1})
call S('%-5.3(abcdefghij%)', {'use_winbar': 1})
call S('%$Error$x', {'maxwidth': 10, 'fillchar': '5'})
call G(5, '%{"a\tb"}', {'maxwidth': 20})
call S('%$Error$x', {'maxwidth': 10, 'fillchar': '5'})
call G(5, '%w', {'use_tabline': 1})
call G(10, '%1*%(%0*%)', {'use_winbar': 1})
call G(1, 'abc%<def', {'maxwidth': 40, 'fillchar': 'é'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set fdc=2 scl=yes
set fdc=2 scl=yes
call S('%{''é''}%f', {})
call G(10, '%B', {'use_winbar': 1})
call G(5, '%#Error#x%#Search#y%*z', {})
call S('abc%<def', {'use_winbar': 1})
call G(3, '%5.2(abc%)', {'use_tabline': 1})
call G(39, '%w', {'use_tabline': 1})
call G(10, '%20(a%=b%)', {'maxwidth': 10, 'fillchar': '5'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set et
normal! 4G
normal! 12G3|
call S('%{%', {'maxwidth': 3, 'fillchar': '='})
call G(10, '%S', {})
call S('%l%s', {'maxwidth': 1})
call S('%5(ab%)', {'use_tabline': 1})
call S('%{%''%C%s''%}', {'maxwidth': 5})
call S('%.', {'use_winbar': 1})
call G(10, '%n', {'maxwidth': 40, 'fillchar': 'é'})
call S('%N', {'maxwidth': 10, 'fillchar': '5'})
call S('%P', {})
call G(5, '%{%}', {'maxwidth': 20})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! 12G$
set nomodifiable
call G(5, '%99n', {'maxwidth': 5})
call S('%.3(abcdef%)', {'maxwidth': 3, 'fillchar': '='})
call S('%1Tx%X', {'maxwidth': 3, 'fillchar': '='})
call S('%05n', {'use_tabline': 1})
call G(3, '%k', {'use_winbar': 1})
call S('%2.1(éé%)', {'use_winbar': 1})
call G(1, '%2.1(éé%)', {'maxwidth': 20, 'fillchar': '-'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set fdc=auto:3 scl=auto:3 rnu
4,8fold
5,6fold
normal! 12G$
call S('%N', {'maxwidth': 5})
call S('%P', {'maxwidth': 10, 'fillchar': '5'})
call S('%.', {'maxwidth': 3, 'fillchar': '='})
call G(10, '%{%', {'maxwidth': 3, 'fillchar': '='})
call S('%p', {})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nu rnu
set nomodifiable
call G(5, '%)', {'use_winbar': 1})
call S('%@f@x%T', {'maxwidth': 20})
call S('%s', {'maxwidth': 5})
call S('%1*%(%0*%)', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set scl=number nu
call G(3, '%5', {'maxwidth': 1})
call G(10, '%{1/0}', {'maxwidth': 40, 'fillchar': 'é'})
call G(3, '%=', {'maxwidth': 10, 'fillchar': '5'})
call S('%5.2(abc%)', {'maxwidth': 5})
call G(10, '%-5n|', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set fdc=3 scl=yes:2 nu cul
2,5fold
3,4fold
sign define a text=A
sign place 1 line=3 name=a buffer=1
set fdc=3 scl=yes:2 nu cul
2,5fold
3,4fold
sign define a text=A
sign place 1 line=3 name=a buffer=1
call G(3, '%{winnr()}', {'maxwidth': 20, 'fillchar': '-'})
call G(2, '%r', {})
call S('x%#Normal#%{''''}%#Error#', {})
call G(1, '%Y', {'maxwidth': 20})
call S('%{%x}', {'maxwidth': 10, 'fillchar': '5'})
call S('%y', {})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
setlocal ft=markdown
call G(2, '%m', {'maxwidth': 40, 'fillchar': 'é'})
call G(3, '%.3(abcdef%)', {'maxwidth': 10, 'fillchar': '5'})
call G(10, '%f', {'maxwidth': 10, 'fillchar': '5'})
call S('%5(ab%)', {'use_winbar': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set rnu
normal! 5G
call G(39, '%m', {'maxwidth': 3, 'fillchar': '='})
call S('%{g:actual_curbuf}', {'maxwidth': 20})
call S('%1*x%2*y%0*z', {'use_winbar': 1})
call S('%{"a\tb"}', {'maxwidth': 10, 'fillchar': '5'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(5, '%$Error$x', {'maxwidth': 20})
call G(5, '%P', {'maxwidth': 10, 'fillchar': '5'})
call S('%<abcdef', {'maxwidth': 3, 'fillchar': '='})
call S('x%', {'use_tabline': 1})
call S('%{''é''}%f', {'maxwidth': 10, 'fillchar': '5'})
call S('%05n', {'use_winbar': 1})
call S('%t', {'use_tabline': 1})
call G(39, '%{', {'maxwidth': 20, 'fillchar': '-'})
call S('abc%<def', {})
call S('%a', {'maxwidth': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(39, '%Y', {})
call S('%$Error$x', {'maxwidth': 20, 'fillchar': '-'})
call G(5, '%-3.1f|', {'maxwidth': 20})
call S('%#Error#x%#Search#y%*z', {'maxwidth': 10, 'fillchar': '5'})
call S('%r', {'maxwidth': 20, 'fillchar': '-'})
call G(1, '%0f', {'maxwidth': 5})
call G(2, '%5.2(abc%)', {'use_tabline': 1})
call G(39, '%<abcdef', {'use_tabline': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
split
wincmd w
call S('%m', {'maxwidth': 3, 'fillchar': '='})
call G(1, '%10.3f|', {'use_winbar': 1})
call G(39, '%5.2(abc%)', {'maxwidth': 40, 'fillchar': 'é'})
call G(3, '%(%C%)', {'maxwidth': 3, 'fillchar': '='})
call G(10, 'a%=b%=c', {'maxwidth': 40, 'fillchar': 'é'})
call S('%B', {'maxwidth': 10, 'fillchar': '5'})
call S('%c', {'maxwidth': 3, 'fillchar': '='})
call G(5, '%-3C|%3s|', {'use_winbar': 1})
call S('%{"a\tb"}', {'use_winbar': 1})
call G(10, '%N', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nu fdc=2 scl=yes:2
call G(10, '%!1', {})
call G(3, '%-3C|%3s|', {'use_tabline': 1})
call G(39, '%{%', {'maxwidth': 40, 'fillchar': 'é'})
call G(39, '%t', {'use_tabline': 1})
call S('%5(%C%s%)', {'maxwidth': 20, 'fillchar': '-'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set et
normal! 4G
call S('%W', {'maxwidth': 5})
call S('%.2f', {'maxwidth': 3, 'fillchar': '='})
call S('%-5.3(abcdefghij%)', {'use_tabline': 1})
call G(5, '%V', {'maxwidth': 40, 'fillchar': 'é'})
call S('%@f@x%T', {'maxwidth': 5})
call S('%!''%{1}''', {'use_tabline': 1})
call G(3, '%10.3f|', {'maxwidth': 20, 'fillchar': '-'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
setlocal ft=markdown
call S('%.3(abcdef%)', {'maxwidth': 40, 'fillchar': 'é'})
call S('%-3.1f|', {'maxwidth': 20, 'fillchar': '-'})
call G(39, '%{''%f''}', {'maxwidth': 40, 'fillchar': 'é'})
call G(2, '%{&ft}', {'maxwidth': 20, 'fillchar': '-'})
call S('%.2f', {'maxwidth': 1})
call G(39, '%S', {'use_winbar': 1})
call S('%.2f', {'use_tabline': 1})
call G(10, '%-5n|', {'use_winbar': 1})
call G(10, '%6(éé%)', {'maxwidth': 10, 'fillchar': '5'})
call G(2, '%1*%(%0*%)', {'maxwidth': 20, 'fillchar': '-'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(2, '%(a%=b%)', {'maxwidth': 1})
call G(2, '%{[1]}', {'maxwidth': 10, 'fillchar': '5'})
call S('%(%)', {'maxwidth': 10, 'fillchar': '5'})
call G(2, '%{', {'use_tabline': 1})
call G(1, '%05n', {'maxwidth': 20, 'fillchar': '-'})
call S('%%%f', {'maxwidth': 5})
call S('%.2f', {'use_winbar': 1})
call G(39, '%k', {'maxwidth': 20})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(1, 'a%=b%=c', {'maxwidth': 3, 'fillchar': '='})
call S('%#Error#x%#Search#y%*z', {'maxwidth': 20, 'fillchar': '-'})
call S('%b', {'maxwidth': 20, 'fillchar': '-'})
call G(2, '%a', {'maxwidth': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(3, '%{', {'maxwidth': 5})
call G(2, '%20(a%=b%)', {'use_tabline': 1})
call G(5, 'x%#Normal#%{''''}%#Error#', {'maxwidth': 40, 'fillchar': 'é'})
call G(1, '%h', {'use_winbar': 1})
call G(10, '%{g:actual_curbuf}', {'use_tabline': 1})
call S('%v', {'maxwidth': 5})
call G(5, '%!''%f''', {'maxwidth': 5})
call S('%{%''%C%s''%}', {'maxwidth': 5})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set fdc=3 scl=yes:2 nu cul
2,5fold
3,4fold
sign define a text=A
sign place 1 line=3 name=a buffer=1
2,5fold
3,4fold
normal! zR
call G(10, '%{''é''}%f', {'maxwidth': 1})
call G(5, '%s%l', {'maxwidth': 5})
call S('%{"a\tb"}', {'maxwidth': 10, 'fillchar': '5'})
call S('%W', {'maxwidth': 40, 'fillchar': 'é'})
call S('%{{}}', {'maxwidth': 5})
call G(2, '%m', {})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set fdc=2 scl=yes
normal! x
call G(5, '%l', {'maxwidth': 20})
call G(1, '%q', {'maxwidth': 1})
call G(1, '%{%''%f''%}', {'use_winbar': 1})
call S('%q', {'maxwidth': 10, 'fillchar': '5'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%C%#Error#%s%#Search#%l', {'use_tabline': 1})
call S('%10.3f|', {'maxwidth': 3, 'fillchar': '='})
call G(39, '%v', {'maxwidth': 3, 'fillchar': '='})
call G(39, 'x%#Normal#%{''''}%#Error#', {'maxwidth': 40, 'fillchar': 'é'})
call S('%m', {'maxwidth': 1})
call S('%1*%(%0*%)', {'maxwidth': 20, 'fillchar': '-'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
2,5fold
3,4fold
sign define a text=A texthl=Todo numhl=Search culhl=Error
sign define b text=BB
sign place 1 line=2 name=a buffer=1
sign place 2 line=3 name=b buffer=1
sign place 3 line=3 name=a buffer=1
call G(5, '%{g:actual_curwin}', {'maxwidth': 3, 'fillchar': '='})
call S('%P', {'maxwidth': 20})
call S('%#Foo bar#x', {'use_tabline': 1})
call S('%=', {'use_tabline': 1})
call S('%(%)', {'use_tabline': 1})
call S('%h', {'maxwidth': 10, 'fillchar': '5'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set fdc=2 scl=yes
call G(3, '%(%#Error#%)', {'maxwidth': 20})
call S('%#Error#x%#Search#y%*z', {'use_tabline': 1})
call G(10, 'a%=b', {'use_tabline': 1})
call G(2, '%{xyz}', {'use_tabline': 1})
call G(10, 'x%#Normal#%{''''}%#Error#', {})
call G(39, '%(%f%)', {'maxwidth': 1})
call S('%99n', {'maxwidth': 20})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nu fdc=2 scl=yes:2
call G(10, '%H', {'maxwidth': 40, 'fillchar': 'é'})
call S('%{''é''}%f', {'use_winbar': 1})
call S('%5(%C%s%)', {'maxwidth': 10, 'fillchar': '5'})
call S('%m', {'use_tabline': 1})
call S('%L', {})
call G(5, '%{%}', {'maxwidth': 10, 'fillchar': '5'})
call G(5, '%{''é''}%f', {'maxwidth': 1})
call S('%=%C%=%s%=', {'maxwidth': 10, 'fillchar': '5'})
call G(5, '%W', {'use_winbar': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nu
set cul nu
call S('%{"a\tb"}', {'maxwidth': 20, 'fillchar': '-'})
call S('%V', {'maxwidth': 20})
call G(2, '%!1', {'use_tabline': 1})
call S('%(%#Error#x%)', {'maxwidth': 20})
call G(5, '%{&ft}', {'maxwidth': 40, 'fillchar': 'é'})
call G(3, '%2.1(éé%)', {'maxwidth': 10, 'fillchar': '5'})
call G(39, '%{{}}', {'maxwidth': 1})
call G(39, '%.3(abcdef%)', {'maxwidth': 40, 'fillchar': 'é'})
call G(5, '%{&nu}', {'maxwidth': 5})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set rnu
call S('%{%''%%{1}''%}', {'use_winbar': 1})
call S('%.1C%.1s', {'maxwidth': 5})
call S('%{''%f''}', {'use_tabline': 1})
call S('%{[1]}', {'use_tabline': 1})
call G(3, '%(%#Error#x%)', {'maxwidth': 20})
call G(10, '%{"a\tb"}', {'maxwidth': 20})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set ro
call G(1, 'x%#Normal#%{''''}%#Error#', {})
call G(10, '%-3C|%3s|', {'maxwidth': 3, 'fillchar': '='})
call S('%10.3f|', {'maxwidth': 5})
call G(2, '%O', {'maxwidth': 20})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set cul nu
set scl=number nu
call S('%S', {'maxwidth': 10, 'fillchar': '5'})
call S('%@f@x%T', {'use_tabline': 1})
call G(1, '%W', {'use_winbar': 1})
call S('abc%<def', {'maxwidth': 20, 'fillchar': '-'})
call G(1, '%{%''%1*''%}', {'maxwidth': 40, 'fillchar': 'é'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nu
call S('%{%''%1*''%}', {'use_tabline': 1})
call S('%{xyz}', {'use_tabline': 1})
call S('%10.3f|', {'use_tabline': 1})
call S('%{"a\tb"}', {'use_winbar': 1})
call S('%o', {'use_tabline': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! 12G3|
call S('%m', {'maxwidth': 20, 'fillchar': '-'})
call G(3, '%w', {'maxwidth': 3, 'fillchar': '='})
call G(1, '%%%f', {'maxwidth': 3, 'fillchar': '='})
call G(5, '%p', {'maxwidth': 20})
call G(5, '%W', {'maxwidth': 3, 'fillchar': '='})
call G(10, '%@Cb@%l%T%C', {'maxwidth': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nu rnu
call G(1, '%l%s', {'maxwidth': 40, 'fillchar': 'é'})
call S('%{%''%1*''%}', {'maxwidth': 10, 'fillchar': '5'})
call G(10, '%@Cb@%l%T%C', {'use_tabline': 1})
call G(1, '%(%C%)', {'maxwidth': 10, 'fillchar': '5'})
call G(1, '%3(%=x%)', {})
call G(5, '%{}', {'maxwidth': 5})
call G(1, '%{"\x01"}', {})
call G(3, '%W', {'maxwidth': 20})
call S('%{winnr()}', {})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%L', {})
call G(10, '%.3L', {'maxwidth': 10, 'fillchar': '5'})
call S('%-3.1f|', {'maxwidth': 5})
call G(2, '%{%''%1*''%}', {'maxwidth': 3, 'fillchar': '='})
call G(2, 'abc%<def', {'maxwidth': 20})
call S('%{1/0}', {'maxwidth': 5})
call G(1, '%M', {'maxwidth': 20})
call G(5, '%-5n|', {'maxwidth': 40, 'fillchar': 'é'})
call S('%l%s', {'maxwidth': 40, 'fillchar': 'é'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set cul nu
call S('%!1', {})
call G(1, '%(%#Error#%)', {'maxwidth': 20, 'fillchar': '-'})
call G(3, '%{%''%%{1}''%}', {})
call G(5, '%{g:actual_curwin}', {'use_winbar': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set ft=lua
set cul nu
call S('%W', {'maxwidth': 1})
call G(39, '%!''%{1}''', {'use_winbar': 1})
call G(3, '%{g:actual_curwin}', {'maxwidth': 20})
call G(5, '%6(éé%)', {'maxwidth': 3, 'fillchar': '='})
call S('%B', {'maxwidth': 1})
call S('%{&nu}', {'maxwidth': 20, 'fillchar': '-'})
call G(3, '%p', {'use_winbar': 1})
call S('%{%''%1*''%}', {'use_winbar': 1})
call S('%<abcdef', {'use_winbar': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
2,5fold
3,4fold
call G(5, '%M', {'use_winbar': 1})
call G(39, '%p', {'maxwidth': 3, 'fillchar': '='})
call S('%M', {'maxwidth': 40, 'fillchar': 'é'})
call G(10, '%t', {})
call G(1, '%{g:actual_curbuf}', {'maxwidth': 3, 'fillchar': '='})
call S('%{%}', {'use_winbar': 1})
call S('%a', {'maxwidth': 20, 'fillchar': '-'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%!''%f''', {'maxwidth': 20, 'fillchar': '-'})
call S('%5.2(abc%)', {'maxwidth': 3, 'fillchar': '='})
call S('%{%''%%f''%}', {})
call G(3, '%c', {'maxwidth': 20, 'fillchar': '-'})
call G(1, '%{', {'use_tabline': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%!1', {'use_tabline': 1})
call S('%{fnamemodify(bufname(), '':t'')}', {'use_winbar': 1})
call S('%(%f%)', {'maxwidth': 20, 'fillchar': '-'})
call S('%{%', {'maxwidth': 20, 'fillchar': '-'})
call G(10, 'abc%<def', {'maxwidth': 3, 'fillchar': '='})
call S('%.3L', {'maxwidth': 3, 'fillchar': '='})
call G(5, '%{''%f''}', {'maxwidth': 10, 'fillchar': '5'})
call G(3, '%#Error#x%#Search#y%*z', {'maxwidth': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
split
wincmd w
call S('%P', {'maxwidth': 20, 'fillchar': '-'})
call S('%{%''%1*''%}', {'maxwidth': 20, 'fillchar': '-'})
call S('%(%f%)', {'use_tabline': 1})
call G(2, '%{%''%1*''%}', {'maxwidth': 10, 'fillchar': '5'})
call S('%0f', {'maxwidth': 3, 'fillchar': '='})
call S('%)', {})
call G(5, '%.', {'use_tabline': 1})
call S('%R', {'maxwidth': 5})
call G(1, '%P', {'maxwidth': 20, 'fillchar': '-'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%w', {'maxwidth': 3, 'fillchar': '='})
call G(2, '%Y', {'maxwidth': 3, 'fillchar': '='})
call S('%l%s', {'maxwidth': 1})
call G(3, '%6(éé%)', {'maxwidth': 20})
call G(5, '%y', {'maxwidth': 20})
call G(39, '%{%''%%f''%}', {'maxwidth': 3, 'fillchar': '='})
call G(3, '%#Foo bar#x', {'use_tabline': 1})
call G(3, '%-3C|%3s|', {})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(2, '%{''%f''}', {})
call G(3, '%C%s%=%l ', {'use_tabline': 1})
call G(10, '%!''%f''', {'maxwidth': 20, 'fillchar': '-'})
call G(5, '%{winnr()}', {'maxwidth': 5})
call S('%k', {'maxwidth': 40, 'fillchar': 'é'})
call G(5, '%{&nu}', {'maxwidth': 3, 'fillchar': '='})
call S('%%', {'use_tabline': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set fdc=auto:3 scl=auto:3 rnu
4,8fold
5,6fold
call S('%C%s%=%l ', {'maxwidth': 40, 'fillchar': 'é'})
call G(3, '%(%f%)', {'maxwidth': 20})
call S('%-3.1f|', {'maxwidth': 40, 'fillchar': 'é'})
call S('%(%#Error#x%)', {'maxwidth': 40, 'fillchar': 'é'})
call S('%{%x}', {'maxwidth': 20})
call S('%c', {'maxwidth': 20, 'fillchar': '-'})
call S('%#Error#x%#Search#y%*z', {'maxwidth': 10, 'fillchar': '5'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%f', {'maxwidth': 3, 'fillchar': '='})
call S('%M', {'maxwidth': 10, 'fillchar': '5'})
call S('%(%#Error#x%)', {'use_winbar': 1})
call S('%1Tx%X', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nu fdc=2 scl=yes:2
normal! x
call G(5, '%-3.1f|', {'maxwidth': 20})
call G(3, '%10f|', {'use_winbar': 1})
call S('%p', {'maxwidth': 10, 'fillchar': '5'})
call G(10, '%L', {'maxwidth': 40, 'fillchar': 'é'})
call S('%M', {'maxwidth': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(10, '%99n', {'maxwidth': 20})
call S('%{%}', {'maxwidth': 40, 'fillchar': 'é'})
call G(5, '%v', {'maxwidth': 20, 'fillchar': '-'})
call S('%(%C%)', {'use_tabline': 1})
call G(10, '%#Foo bar#x', {'use_winbar': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%k', {'maxwidth': 40, 'fillchar': 'é'})
call S('%C%#Error#%s%#Search#%l', {'use_tabline': 1})
call G(3, '%.', {'maxwidth': 10, 'fillchar': '5'})
call S('%=%C%=%s%=', {'maxwidth': 20, 'fillchar': '-'})
call S('%R', {'use_winbar': 1})
call G(39, '%20(a%=b%)', {'use_winbar': 1})
call S('%f', {'use_tabline': 1})
call G(5, '%-3C|%3s|', {'maxwidth': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set fdc=3 scl=yes:2 nu cul
2,5fold
3,4fold
sign define a text=A
sign place 1 line=3 name=a buffer=1
call G(10, '%(', {'maxwidth': 3, 'fillchar': '='})
call S('x%', {'maxwidth': 1})
call G(10, '%-5n|', {'maxwidth': 10, 'fillchar': '5'})
call S('%5', {})
call S('%{xyz}', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%(%f%)', {'maxwidth': 1})
call S('%n', {'use_tabline': 1})
call S('%{xyz}', {'maxwidth': 1})
call S('%2.1(éé%)', {'use_tabline': 1})
call S('%.1n', {'maxwidth': 20, 'fillchar': '-'})
call S('%{1+1}', {'maxwidth': 3, 'fillchar': '='})
call S('%#Foo bar#x', {'maxwidth': 3, 'fillchar': '='})
call G(3, '%s%l', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(3, '%a', {'maxwidth': 20})
call S('x%#Normal#%{''''}%#Error#', {})
call S('%1*%(%0*%)', {})
call S('%10.3f|', {'maxwidth': 20})
call G(3, '%{"a\tb"}', {'maxwidth': 10, 'fillchar': '5'})
call G(2, '%{''é''}%f', {'maxwidth': 40, 'fillchar': 'é'})
call G(10, '%0f', {'maxwidth': 5})
call S('%{''a''}', {'maxwidth': 1})
call G(10, '%h', {'maxwidth': 1})
call G(39, '%-5.3(abcdefghij%)', {'use_tabline': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! 12G$
set et
normal! 4G
call G(39, '%(%)', {'maxwidth': 40, 'fillchar': 'é'})
call S('%.3(abcdef%)', {})
call S('%V', {'maxwidth': 1})
call G(3, '%.', {'maxwidth': 3, 'fillchar': '='})
call S('%v', {'maxwidth': 20, 'fillchar': '-'})
call G(1, '%=%C%=%s%=', {})
call S('%{%''%C%s''%}', {})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nomodifiable
call S('%-', {'maxwidth': 3, 'fillchar': '='})
call G(10, '%C%s%=%l ', {'maxwidth': 3, 'fillchar': '='})
call G(1, '%p', {'maxwidth': 10, 'fillchar': '5'})
call G(3, '%{&ft}', {'maxwidth': 5})
call G(2, '%05n', {'maxwidth': 1})
call S('%o', {'maxwidth': 40, 'fillchar': 'é'})
call S('%{%''%%{1}''%}', {'maxwidth': 20, 'fillchar': '-'})
call G(2, '%R', {'maxwidth': 5})
call S('%l%s', {'maxwidth': 40, 'fillchar': 'é'})
call G(2, '%{}', {})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(3, '%{"\x01"}', {'maxwidth': 10, 'fillchar': '5'})
call G(39, '%{%x}', {'maxwidth': 10, 'fillchar': '5'})
call S('x%', {'use_tabline': 1})
call S('%1*%(%0*%)', {'maxwidth': 10, 'fillchar': '5'})
call S('%{g:actual_curwin}', {'use_winbar': 1})
call G(10, '%q', {'maxwidth': 20})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(1, '%#Error#x%#Search#y%*z', {'maxwidth': 5})
call G(39, '%6(éé%)', {'use_winbar': 1})
call S('%b', {'use_tabline': 1})
call G(39, '%10f|', {'maxwidth': 20, 'fillchar': '-'})
call G(10, '%{''%f''}', {'maxwidth': 1})
call S('%V', {'use_winbar': 1})
call G(3, '%P', {'maxwidth': 10, 'fillchar': '5'})
call G(3, '%s', {'maxwidth': 5})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%{1/0}', {'maxwidth': 20})
call S('%@Cb@%l%T%C', {'maxwidth': 20, 'fillchar': '-'})
call G(2, '%)', {'maxwidth': 20})
call G(1, '%-3C|%3s|', {'maxwidth': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%v', {'maxwidth': 20})
call G(3, '%m', {})
call S('%w', {})
call G(5, '%5.2(abc%)', {'maxwidth': 20, 'fillchar': '-'})
call S('%{%''%f''%}', {'maxwidth': 10, 'fillchar': '5'})
call S('%3(%=x%)', {'maxwidth': 5})
call G(10, '%!''%{1}''', {'maxwidth': 20})
call S('%(%f%)', {'maxwidth': 10, 'fillchar': '5'})
call G(5, '%V', {'use_tabline': 1})
call G(39, '%.', {'maxwidth': 20, 'fillchar': '-'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! x
call S('a%=b', {'maxwidth': 20, 'fillchar': '-'})
call G(2, '%=%C%=%s%=', {'use_winbar': 1})
call S('%y', {'use_tabline': 1})
call G(3, '%h', {'maxwidth': 20})
call S('%l', {'use_tabline': 1})
call S('%{"a\tb"}', {'use_winbar': 1})
call S('%l%s', {'use_winbar': 1})
call S('%20(a%=b%)', {'maxwidth': 1})
call G(39, '%!''%{1}''', {'maxwidth': 10, 'fillchar': '5'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set fdc=auto:3 scl=auto:3 rnu
4,8fold
5,6fold
call S('%.2f', {'maxwidth': 20})
call G(3, '%-3.1f|', {'maxwidth': 3, 'fillchar': '='})
call S('%L', {'maxwidth': 5})
call G(2, '%$Error$x', {'maxwidth': 20})
call S('a%=b%=c', {'use_winbar': 1})
call G(5, '%{%', {'maxwidth': 20})
call G(10, '%{''%f''}', {'maxwidth': 5})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! 5G
call S('%s%l', {'maxwidth': 10, 'fillchar': '5'})
call S('%y', {})
call G(5, '%=%C%=%s%=', {'use_tabline': 1})
call G(1, '%1Tx%X', {})
call S('%S', {'maxwidth': 20})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%1*x%2*y%0*z', {})
call S('%{}', {'maxwidth': 10, 'fillchar': '5'})
call S('%3(%=x%)', {})
call G(5, '%O', {'maxwidth': 10, 'fillchar': '5'})
call S('%{%}', {'use_tabline': 1})
call G(2, 'abc%<def', {'maxwidth': 20, 'fillchar': '-'})
call S('%3(%=x%)', {'maxwidth': 20, 'fillchar': '-'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(5, '%!''%f''', {'maxwidth': 3, 'fillchar': '='})
call G(5, '%f', {'use_winbar': 1})
call G(10, '%k', {'maxwidth': 3, 'fillchar': '='})
call S('%1*x%2*y%0*z', {'maxwidth': 40, 'fillchar': 'é'})
call S('%R', {'maxwidth': 5})
call S('%1*%(%0*%)', {'maxwidth': 1})
call G(3, '%T', {'maxwidth': 5})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nu rnu
2,5fold
call G(1, '%c', {'use_tabline': 1})
call G(3, '%.', {'maxwidth': 3, 'fillchar': '='})
call S('%!1', {'maxwidth': 3, 'fillchar': '='})
call G(5, '%q', {})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nomodifiable
call G(10, '%y', {'maxwidth': 40, 'fillchar': 'é'})
call G(2, '%-.', {'maxwidth': 1})
call S('%=', {'maxwidth': 1})
call S('x%#Normal#%{''''}%#Error#', {'maxwidth': 10, 'fillchar': '5'})
call S('%!''%f''', {'maxwidth': 10, 'fillchar': '5'})
call G(5, '%!''%{1}''', {'use_tabline': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
split
wincmd w
call G(10, '%(%#Error#x%)', {'maxwidth': 5})
call G(39, '%{g:actual_curwin}', {'maxwidth': 40, 'fillchar': 'é'})
call S('%{%''%%{1}''%}', {'maxwidth': 1})
call S('%1*%(%0*%)', {})
call S('%k', {'maxwidth': 3, 'fillchar': '='})
call S('%10f|', {'use_winbar': 1})
call G(10, '%o', {'use_winbar': 1})
call G(39, '%y', {})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(10, '%@f@x%T', {'maxwidth': 20})
call S('%#Foo bar#x', {'maxwidth': 1})
call G(10, '%C', {'maxwidth': 1})
call G(3, '%P', {'maxwidth': 5})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set fdc=auto:3 scl=auto:3 rnu
4,8fold
5,6fold
call S('%{%''%%{1}''%}', {'maxwidth': 3, 'fillchar': '='})
call G(10, '%C', {'use_winbar': 1})
call S('%H', {'maxwidth': 5})
call G(1, '%S', {'maxwidth': 3, 'fillchar': '='})
call S('%5', {'maxwidth': 3, 'fillchar': '='})
call S('%(%C%)', {'maxwidth': 5})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nu fdc=2 scl=yes:2
call S('%(%f%)', {'maxwidth': 1})
call G(5, '%-', {'maxwidth': 20})
call S('%1Tx%X', {'use_tabline': 1})
call G(1, '%-5.3(abcdefghij%)', {'maxwidth': 10, 'fillchar': '5'})
call S('%Y', {'use_tabline': 1})
call S('%{%', {'maxwidth': 5})
call G(10, '%V', {'maxwidth': 10, 'fillchar': '5'})
call G(1, '%z', {'maxwidth': 20, 'fillchar': '-'})
call S('%-', {'maxwidth': 10, 'fillchar': '5'})
call G(5, '%.2f', {'maxwidth': 20, 'fillchar': '-'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(1, 'a%=b%=c', {'maxwidth': 20})
call S('%{xyz}', {'maxwidth': 40, 'fillchar': 'é'})
call G(1, '%{%}', {'use_tabline': 1})
call G(2, '%{fnamemodify(bufname(), '':t'')}', {'use_winbar': 1})
call G(10, '%P', {'maxwidth': 1})
call S('%C%#Error#%s%#Search#%l', {'maxwidth': 40, 'fillchar': 'é'})
call G(10, '%10.3f|', {'maxwidth': 20})
call S('%v', {'maxwidth': 20, 'fillchar': '-'})
call G(1, '%5(%C%s%)', {'use_winbar': 1})
call G(10, '%(a%=b%)', {'maxwidth': 10, 'fillchar': '5'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set ft=lua
call G(1, 'a%=b%=c', {'use_winbar': 1})
call G(39, '%5.2(abc%)', {'use_tabline': 1})
call S('%{}', {'maxwidth': 40, 'fillchar': 'é'})
call G(5, 'abc%<def', {'maxwidth': 5})
call G(5, '%-3C|%3s|', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! 12G3|
set ft=lua
call G(1, '%L', {})
call S('%B', {'use_tabline': 1})
call S('%{"\x01"}', {'maxwidth': 40, 'fillchar': 'é'})
call G(39, '%C%#Error#%s%#Search#%l', {'maxwidth': 3, 'fillchar': '='})
call G(10, '%(a%=b%)', {'maxwidth': 20, 'fillchar': '-'})
call S('%(%C%)', {'maxwidth': 40, 'fillchar': 'é'})
call S('%10.3f|', {'maxwidth': 10, 'fillchar': '5'})
call S('%5(%C%s%)', {'use_tabline': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
2,5fold
3,4fold
call G(3, '%k', {'maxwidth': 20})
call G(3, 'a%=b', {})
call S('%{%}', {'use_winbar': 1})
call S('%(', {'maxwidth': 40, 'fillchar': 'é'})
call S('%-5n|', {'maxwidth': 10, 'fillchar': '5'})
call G(5, '%{[1]}', {'maxwidth': 5})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%{''é''}%f', {'maxwidth': 3, 'fillchar': '='})
call G(5, '%{v:lnum}', {'maxwidth': 5})
call G(5, '%1Tx%X', {'use_winbar': 1})
call S('%5(ab%)', {'use_winbar': 1})
call S('%Y', {'maxwidth': 3, 'fillchar': '='})
call G(39, '%10f|', {'maxwidth': 1})
call G(39, '%{{}}', {'maxwidth': 5})
call G(2, '%(%#Error#%)', {'maxwidth': 20, 'fillchar': '-'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! 12G$
call G(10, '%{%x}', {'maxwidth': 20})
call G(10, '%-5n|', {'maxwidth': 3, 'fillchar': '='})
call S('%M', {'maxwidth': 20})
call S('%w', {'maxwidth': 5})
call G(39, '%p', {'use_winbar': 1})
call S('%{fnamemodify(bufname(), '':t'')}', {'maxwidth': 1})
call G(10, '%m', {})
call S('%20(a%=b%)', {'maxwidth': 20})
call G(3, '%t', {'use_tabline': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nu rnu
2,5fold
3,4fold
normal! zR
call G(10, '%(%#Error#x%)', {'maxwidth': 20, 'fillchar': '-'})
call S('%S', {'maxwidth': 3, 'fillchar': '='})
call G(39, '%.3(abcdef%)', {})
call S('%<abcdef', {'maxwidth': 20, 'fillchar': '-'})
call G(1, '%.1C%.1s', {'use_winbar': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%6(éé%)', {'maxwidth': 3, 'fillchar': '='})
call G(2, '%{%', {'maxwidth': 3, 'fillchar': '='})
call S('%.3(abcdef%)', {'maxwidth': 10, 'fillchar': '5'})
call G(2, '%m', {'maxwidth': 20, 'fillchar': '-'})
call S('%1*x%2*y%0*z', {'maxwidth': 20})
call G(10, '%{%', {'maxwidth': 5})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
split
wincmd w
call S('%!''%{1}''', {'maxwidth': 1})
call S('%-5.3(abcdefghij%)', {'maxwidth': 20})
call G(5, '%P', {'maxwidth': 5})
call G(39, '%.3L', {'maxwidth': 5})
call G(5, '%-.', {'maxwidth': 3, 'fillchar': '='})
call G(5, '%f', {'maxwidth': 10, 'fillchar': '5'})
call G(2, '%{%}', {'use_winbar': 1})
call G(2, '%.3L', {'use_winbar': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set fdc=3 scl=yes:2 nu cul
2,5fold
3,4fold
sign define a text=A
sign place 1 line=3 name=a buffer=1
set nu fdc=2 scl=yes:2
call S('%{%''%f''%}', {'maxwidth': 10, 'fillchar': '5'})
call G(5, '%v', {})
call G(39, '%S', {'maxwidth': 10, 'fillchar': '5'})
call G(39, '%z', {'use_winbar': 1})
call G(3, '%{%''%%{1}''%}', {'maxwidth': 40, 'fillchar': 'é'})
call S('%t', {'maxwidth': 20, 'fillchar': '-'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%(a%=b%)', {})
call S('a%=b', {'use_tabline': 1})
call S('%S', {'maxwidth': 40, 'fillchar': 'é'})
call G(2, '%{''é''}%f', {'maxwidth': 20})
call S('%{%''%%f''%}', {'maxwidth': 3, 'fillchar': '='})
call S('%H', {'maxwidth': 10, 'fillchar': '5'})
call S('%0f', {'maxwidth': 40, 'fillchar': 'é'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set ro
call G(5, '%20(a%=b%)', {'maxwidth': 5})
call S('abc%<def', {'maxwidth': 20})
call G(10, '%p', {'use_winbar': 1})
call G(5, '%v', {'maxwidth': 20})
call G(2, '%6(éé%)', {'use_winbar': 1})
call S('%q', {'maxwidth': 10, 'fillchar': '5'})
call S('%q', {'use_tabline': 1})
call G(39, '%(%f%)', {'maxwidth': 5})
call S('%{fnamemodify(bufname(), '':t'')}', {'use_tabline': 1})
call S('%1Tx%X', {'maxwidth': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set fdc=3 scl=yes:2 nu cul
2,5fold
3,4fold
sign define a text=A
sign place 1 line=3 name=a buffer=1
call S('abc%<def', {'maxwidth': 1})
call G(1, '%{''%f''}', {'maxwidth': 10, 'fillchar': '5'})
call G(10, '%k', {'maxwidth': 40, 'fillchar': 'é'})
call S('%s', {})
call G(2, '%%', {})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(3, '%-3C|%3s|', {'maxwidth': 3, 'fillchar': '='})
call S('%{%}', {'maxwidth': 5})
call S('%o', {'use_tabline': 1})
call G(1, '%n', {'use_tabline': 1})
call S('%10f|', {'use_winbar': 1})
call S('%{%''%%{1}''%}', {'use_winbar': 1})
call G(3, '%{g:actual_curbuf}', {'maxwidth': 40, 'fillchar': 'é'})
call S('%-5(ab%)', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! 12G$
set fdc=auto:3 scl=auto:3 rnu
4,8fold
5,6fold
call S('%3(%=x%)', {'maxwidth': 20})
call G(2, '%l%s', {'maxwidth': 10, 'fillchar': '5'})
call S('%(%C%)', {'maxwidth': 20})
call G(1, '%{%''%C%s''%}', {})
call S('%V', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
split
wincmd w
call G(3, '%{{}}', {'use_tabline': 1})
call G(10, '%=', {})
call G(1, '%V', {})
call S('%C', {'maxwidth': 3, 'fillchar': '='})
call S('%{xyz}', {'use_tabline': 1})
call G(2, '%-10f|', {'maxwidth': 20})
call S('%{1+1}', {'maxwidth': 20, 'fillchar': '-'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(1, '%3(%=x%)', {'use_tabline': 1})
call S('%{}', {'use_tabline': 1})
call G(10, '%6(éé%)', {'maxwidth': 10, 'fillchar': '5'})
call G(3, '%3(%=x%)', {'maxwidth': 20})
call G(3, '%20(a%=b%)', {'maxwidth': 5})
call S('%=%C%=%s%=', {'maxwidth': 1})
call S('%h', {'maxwidth': 20})
call S('%.2f', {'maxwidth': 20, 'fillchar': '-'})
call G(10, '%.2f', {'maxwidth': 10, 'fillchar': '5'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
2,5fold
set fdc=2 scl=yes
call G(2, '%-3C|%3s|', {'maxwidth': 20})
call S('%z', {'use_winbar': 1})
call G(3, 'a%=b%=c', {'use_winbar': 1})
call G(2, '%-5n|', {'maxwidth': 20})
call S('%S', {'maxwidth': 5})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%10f|', {'maxwidth': 20})
call G(5, '%{%''%1*''%}', {'use_winbar': 1})
call G(5, '%w', {'maxwidth': 20})
call G(5, '%(%f%)', {'maxwidth': 20})
call S('%{%''%f''%}', {'use_winbar': 1})
call S('%-5.3(abcdefghij%)', {'maxwidth': 40, 'fillchar': 'é'})
call S('%{%''%C%s''%}', {'maxwidth': 20})
call G(39, '%W', {})
call G(3, '%n', {'use_winbar': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
2,5fold
call S('%6(éé%)', {'use_winbar': 1})
call S('%s%l', {'maxwidth': 1})
call G(2, 'x%', {'use_winbar': 1})
call G(1, '%P', {'maxwidth': 20})
call G(10, '%@Cb@%l%T%C', {})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! 12G$
call G(5, '%v', {})
call S('%t', {'maxwidth': 40, 'fillchar': 'é'})
call S('%1*x%2*y%0*z', {'maxwidth': 40, 'fillchar': 'é'})
call S('%m', {'use_winbar': 1})
call G(5, '%1*x%2*y%0*z', {'maxwidth': 40, 'fillchar': 'é'})
call S('%1Tx%X', {'maxwidth': 20, 'fillchar': '-'})
call S('%{%x}', {'maxwidth': 5})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set rnu
sign define a text=A texthl=Todo numhl=Search culhl=Error
sign define b text=BB
sign place 1 line=2 name=a buffer=1
sign place 2 line=3 name=b buffer=1
sign place 3 line=3 name=a buffer=1
call S('%@f@x%T', {'maxwidth': 40, 'fillchar': 'é'})
call S('%5(ab%)', {'maxwidth': 10, 'fillchar': '5'})
call G(3, '%z', {'maxwidth': 40, 'fillchar': 'é'})
call S('%0f', {'maxwidth': 20})
call S('%r', {'maxwidth': 5})
call S('%1*x%2*y%0*z', {'maxwidth': 5})
call S('%(', {'maxwidth': 20, 'fillchar': '-'})
call G(3, '%(%#Error#%)', {'use_tabline': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(39, '%k', {'use_winbar': 1})
call S('%{''a''}', {'maxwidth': 3, 'fillchar': '='})
call G(39, '%c', {'maxwidth': 3, 'fillchar': '='})
call S('%L', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(2, '%(%C%)', {'use_tabline': 1})
call S('%h', {'use_tabline': 1})
call G(3, '%(', {})
call G(5, '%.2f', {'maxwidth': 3, 'fillchar': '='})
call G(10, '%%', {'maxwidth': 3, 'fillchar': '='})
call S('%-10f|', {'maxwidth': 40, 'fillchar': 'é'})
call S('%{&nu}', {'maxwidth': 20})
call S('%{"\x01"}', {'use_tabline': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nomodifiable
call S('%C', {'maxwidth': 10, 'fillchar': '5'})
call S('%-3C|%3s|', {'maxwidth': 1})
call S('%{}', {'maxwidth': 5})
call G(2, '%{&nu}', {'maxwidth': 3, 'fillchar': '='})
call S('%(%f%)', {'use_tabline': 1})
call G(10, '%t', {'use_winbar': 1})
call G(39, 'a%=b%=c', {'maxwidth': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%(%#Error#x%)', {'maxwidth': 5})
call S('%{}', {'maxwidth': 1})
call S('%{1/0}', {'maxwidth': 20, 'fillchar': '-'})
call S('%{xyz}', {'maxwidth': 40, 'fillchar': 'é'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%{g:actual_curbuf}', {'maxwidth': 1})
call S('%!1', {'maxwidth': 40, 'fillchar': 'é'})
call G(39, '%{%''%%{1}''%}', {'use_tabline': 1})
call S('%6(éé%)', {'use_winbar': 1})
call G(1, '%3(%=x%)', {'maxwidth': 40, 'fillchar': 'é'})
call S('%{g:actual_curbuf}', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set scl=number nu
setlocal ft=markdown
call S('%-5.3(abcdefghij%)', {'maxwidth': 10, 'fillchar': '5'})
call S('%Y', {'maxwidth': 3, 'fillchar': '='})
call S('%-5(ab%)', {'maxwidth': 10, 'fillchar': '5'})
call S('%(', {'maxwidth': 1})
call S('%(%#Error#x%)', {'maxwidth': 40, 'fillchar': 'é'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%5', {'maxwidth': 3, 'fillchar': '='})
call S('a%=b%=c', {'use_tabline': 1})
call G(5, '%5', {'maxwidth': 1})
call S('%{%''%C%s''%}', {'maxwidth': 5})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('abc%<def', {'maxwidth': 10, 'fillchar': '5'})
call G(5, '%v', {'maxwidth': 40, 'fillchar': 'é'})
call G(2, '%-5.3(abcdefghij%)', {})
call G(1, '%p', {'maxwidth': 5})
call S('%5.2(abc%)', {'maxwidth': 10, 'fillchar': '5'})
call G(1, '%05n', {'use_tabline': 1})
call G(10, '%-.', {'use_winbar': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
2,5fold
3,4fold
call S('%#Foo bar#x', {'maxwidth': 10, 'fillchar': '5'})
call G(3, '%(%#Error#x%)', {})
call S('%!''%f''', {'maxwidth': 10, 'fillchar': '5'})
call S('%-3.1f|', {'use_tabline': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%5n|', {'use_tabline': 1})
call S('%C%s%=%l ', {'maxwidth': 10, 'fillchar': '5'})
call G(3, '%{''é''}%f', {'maxwidth': 20})
call G(1, '%@f@x%T', {'use_tabline': 1})
call G(39, '%-3C|%3s|', {'use_tabline': 1})
call S('%.3L', {'maxwidth': 3, 'fillchar': '='})
call S('%{''%f''}', {'use_winbar': 1})
call S('%s', {'maxwidth': 10, 'fillchar': '5'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(1, '%!1', {})
call S('%{''%f''}', {'maxwidth': 5})
call S('%1*%(%0*%)', {'maxwidth': 40, 'fillchar': 'é'})
call G(5, '%.1n', {'maxwidth': 5})
call G(39, '%W', {'maxwidth': 5})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nu
set fdc=auto:3 scl=auto:3 rnu
4,8fold
5,6fold
call S('%{%', {'maxwidth': 20, 'fillchar': '-'})
call S('%(%#Error#x%)', {'maxwidth': 1})
call G(3, '%%', {'maxwidth': 20, 'fillchar': '-'})
call G(10, '%{%''%f''%}', {'maxwidth': 20, 'fillchar': '-'})
call S('%{%''%1*''%}', {'maxwidth': 10, 'fillchar': '5'})
call S('%{1/0}', {'maxwidth': 3, 'fillchar': '='})
call S('%5n|', {'maxwidth': 20})
call S('%{1+1}', {})
call G(39, '%o', {'maxwidth': 1})
call G(3, '%.3L', {})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set et
normal! 4G
call S('%q', {'use_tabline': 1})
call G(3, 'x%', {'maxwidth': 20})
call G(2, '%{winnr()}', {'use_tabline': 1})
call G(2, '%O', {'maxwidth': 10, 'fillchar': '5'})
call S('%R', {'maxwidth': 20})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%r', {'maxwidth': 1})
call G(3, '%(%#Error#%)', {'maxwidth': 20})
call S('%v', {'maxwidth': 1})
call S('%10.3f|', {'maxwidth': 40, 'fillchar': 'é'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set ft=lua
call G(1, '%q', {'maxwidth': 3, 'fillchar': '='})
call G(3, '%n', {})
call G(10, 'x%#Normal#%{''''}%#Error#', {'maxwidth': 1})
call G(2, '%{%''%1*''%}', {'maxwidth': 3, 'fillchar': '='})
call G(5, '%.1n', {'maxwidth': 20})
call G(1, '%Y', {'use_winbar': 1})
call S('%m', {'maxwidth': 1})
call S('%@Cb@%l%T%C', {'maxwidth': 1})
call G(5, '%-.', {'maxwidth': 5})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nu fdc=2 scl=yes:2
normal! 5G
call G(1, '%B', {'maxwidth': 3, 'fillchar': '='})
call G(2, '%5n|', {'maxwidth': 20})
call G(2, '%{}', {'maxwidth': 40, 'fillchar': 'é'})
call G(10, '%P', {'maxwidth': 3, 'fillchar': '='})
call S('%{"a\tb"}', {'use_tabline': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nu fdc=2 scl=yes:2
set nu rnu
call S('%C%s%=%l ', {'maxwidth': 40, 'fillchar': 'é'})
call G(5, '%C', {'maxwidth': 10, 'fillchar': '5'})
call S('%{''%f''}', {'use_tabline': 1})
call S('%{''é''}%f', {})
call S('%{}', {})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
setlocal ft=markdown
call G(5, '%{%}', {'maxwidth': 40, 'fillchar': 'é'})
call G(39, '%{&nu}', {})
call S('%{%''%%{1}''%}', {'maxwidth': 1})
call S('%<abcdef', {'maxwidth': 10, 'fillchar': '5'})
call S('%@Cb@%l%T%C', {'maxwidth': 20, 'fillchar': '-'})
call S('%%', {'maxwidth': 5})
call G(39, '%{fnamemodify(bufname(), '':t'')}', {'maxwidth': 40, 'fillchar': 'é'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%(%#Error#%)', {'maxwidth': 40, 'fillchar': 'é'})
call G(2, '%!''%{1}''', {})
call S('%2.1(éé%)', {'maxwidth': 20})
call S('%t', {'maxwidth': 20, 'fillchar': '-'})
call S('%v', {'maxwidth': 10, 'fillchar': '5'})
call S('%{%x}', {'use_tabline': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(3, '%C%s%=%l ', {'use_winbar': 1})
call G(39, '%-3C|%3s|', {'use_tabline': 1})
call S('%O', {'use_winbar': 1})
call G(2, '%{%''%%f''%}', {'maxwidth': 40, 'fillchar': 'é'})
call G(2, '%a', {})
call G(39, '%{%''%%f''%}', {'maxwidth': 40, 'fillchar': 'é'})
call S('%.3(abcdef%)', {'maxwidth': 10, 'fillchar': '5'})
call S('%-3C|%3s|', {'maxwidth': 20})
call S('%5(%C%s%)', {'maxwidth': 20, 'fillchar': '-'})
call G(10, '%n', {'maxwidth': 10, 'fillchar': '5'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(39, '%s', {'use_winbar': 1})
call S('a%=b%=c', {'maxwidth': 3, 'fillchar': '='})
call G(2, '%{''%f''}', {'maxwidth': 20})
call S('%-3.1f|', {'maxwidth': 1})
call S('%s%l', {'maxwidth': 5})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(5, '%.3(abcdef%)', {'maxwidth': 20})
call G(39, '%{v:lnum}', {'maxwidth': 3, 'fillchar': '='})
call G(1, '%{%''%%{1}''%}', {'maxwidth': 10, 'fillchar': '5'})
call G(39, '%#Foo bar#x', {'maxwidth': 1})
call G(3, '%{%''%%f''%}', {'maxwidth': 40, 'fillchar': 'é'})
call G(5, '%@Cb@%l%T%C', {'use_winbar': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nu fdc=2 scl=yes:2
call S('a%=b%=c', {'maxwidth': 40, 'fillchar': 'é'})
call S('%f', {'maxwidth': 1})
call G(39, '%=', {'maxwidth': 40, 'fillchar': 'é'})
call S('x%', {'maxwidth': 10, 'fillchar': '5'})
call S('%)', {'maxwidth': 10, 'fillchar': '5'})
call S('%m', {'maxwidth': 3, 'fillchar': '='})
call G(2, '%z', {'maxwidth': 20})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
sign define a text=A texthl=Todo numhl=Search culhl=Error
sign define b text=BB
sign place 1 line=2 name=a buffer=1
sign place 2 line=3 name=b buffer=1
sign place 3 line=3 name=a buffer=1
set fdc=auto:3 scl=auto:3 rnu
4,8fold
5,6fold
call S('%V', {'maxwidth': 5})
call G(3, '%.', {'maxwidth': 3, 'fillchar': '='})
call G(5, '%L', {'maxwidth': 3, 'fillchar': '='})
call G(1, '%{xyz}', {'use_tabline': 1})
call S('%{xyz}', {})
call S('%5.2(abc%)', {'use_tabline': 1})
call G(1, '%b', {'maxwidth': 20, 'fillchar': '-'})
call G(39, '%{''%f''}', {'maxwidth': 20, 'fillchar': '-'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nomodifiable
call S('%.2f', {'maxwidth': 5})
call G(2, '%)', {'maxwidth': 20, 'fillchar': '-'})
call S('%L', {'use_tabline': 1})
call G(5, '%-5.3(abcdefghij%)', {'use_tabline': 1})
call S('%{[1]}', {'maxwidth': 40, 'fillchar': 'é'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nu rnu
normal! x
call S('%{&ft}', {'maxwidth': 5})
call G(2, '%!1', {'maxwidth': 5})
call S('%{''%f''}', {'maxwidth': 10, 'fillchar': '5'})
call G(5, '%20(a%=b%)', {'use_winbar': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%{g:actual_curbuf}', {'maxwidth': 10, 'fillchar': '5'})
call S('%{"\x01"}', {'maxwidth': 1})
call S('%-5(ab%)', {'use_winbar': 1})
call G(3, '%l', {'use_tabline': 1})
call G(2, '%s', {})
call S('x%', {'maxwidth': 3, 'fillchar': '='})
call G(10, '%O', {'use_tabline': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set fdc=auto:3 scl=auto:3 rnu
4,8fold
5,6fold
set ro
call G(1, '%2.1(éé%)', {'maxwidth': 3, 'fillchar': '='})
call S('%w', {'maxwidth': 40, 'fillchar': 'é'})
call S('%05n', {'maxwidth': 40, 'fillchar': 'é'})
call S('%.2f', {'maxwidth': 1})
call S('%=%C%=%s%=', {'maxwidth': 20, 'fillchar': '-'})
call G(39, '%z', {'maxwidth': 1})
call G(2, 'a%=b%=c', {'maxwidth': 20, 'fillchar': '-'})
call S('%f', {'maxwidth': 20})
call G(39, '%f', {'maxwidth': 20})
call G(10, '%C%#Error#%s%#Search#%l', {'maxwidth': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set fdc=auto:3 scl=auto:3 rnu
4,8fold
5,6fold
normal! 12G$
call S('%{%''%C%s''%}', {'use_tabline': 1})
call S('%(%#Error#x%)', {'maxwidth': 1})
call S('%{&ft}', {'use_tabline': 1})
call S('a%=b', {'maxwidth': 20, 'fillchar': '-'})
call S('%a', {'maxwidth': 10, 'fillchar': '5'})
call S('%C%s%=%l ', {'maxwidth': 5})
call S('%{''%f''}', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(3, '%(%f%)', {'use_tabline': 1})
call S('x%#Normal#%{''''}%#Error#', {'maxwidth': 20})
call S('%w', {'maxwidth': 10, 'fillchar': '5'})
call S('%05n', {'maxwidth': 20})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%5.2(abc%)', {'maxwidth': 10, 'fillchar': '5'})
call G(10, '%.3(abcdef%)', {'maxwidth': 20, 'fillchar': '-'})
call G(3, '%!''%{1}''', {'use_tabline': 1})
call G(1, '%{}', {'maxwidth': 5})
call S('%b', {'maxwidth': 40, 'fillchar': 'é'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
2,5fold
3,4fold
set fdc=3 scl=yes:2 nu cul
2,5fold
3,4fold
sign define a text=A
sign place 1 line=3 name=a buffer=1
call G(39, '%S', {'use_winbar': 1})
call S('%H', {'maxwidth': 20})
call S('%{''%f''}', {'maxwidth': 10, 'fillchar': '5'})
call G(2, '%(a%=b%)', {'maxwidth': 20, 'fillchar': '-'})
call G(1, '%R', {'use_winbar': 1})
call G(2, '%$Error$x', {})
call G(2, '%v', {'maxwidth': 40, 'fillchar': 'é'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set ro
call G(10, '%-5(ab%)', {'use_tabline': 1})
call S('%{%''%%f''%}', {})
call G(2, '%.3(abcdef%)', {'use_winbar': 1})
call S('%{{}}', {'maxwidth': 40, 'fillchar': 'é'})
call S('%o', {'maxwidth': 40, 'fillchar': 'é'})
call G(39, '%{%x}', {'maxwidth': 20})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! 5G
set rnu
call G(2, '%(%)', {'maxwidth': 40, 'fillchar': 'é'})
call S('%.1C%.1s', {'maxwidth': 40, 'fillchar': 'é'})
call S('%.2f', {'maxwidth': 3, 'fillchar': '='})
call S('%{1+1}', {'maxwidth': 20})
call G(10, '%{&ft}', {})
call G(39, '%V', {'maxwidth': 20, 'fillchar': '-'})
call S('%.3(abcdef%)', {'use_winbar': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nu
call G(2, 'abc%<def', {'maxwidth': 1})
call G(2, '%s', {'maxwidth': 5})
call G(10, '%10.3f|', {'use_tabline': 1})
call G(5, '%N', {'use_winbar': 1})
call S('%m', {'maxwidth': 1})
call G(5, '%@Cb@%l%T%C', {'maxwidth': 5})
call S('%{[1]}', {})
call S('a%=b', {'maxwidth': 20})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%r', {'maxwidth': 10, 'fillchar': '5'})
call G(2, '%R', {'use_winbar': 1})
call G(39, '%b', {'maxwidth': 1})
call G(3, '%{%''%%f''%}', {'maxwidth': 20, 'fillchar': '-'})
call S('%{', {'maxwidth': 20, 'fillchar': '-'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! 12G3|
set et
normal! 4G
call G(1, '%w', {'use_winbar': 1})
call S('%{&ft}', {'maxwidth': 40, 'fillchar': 'é'})
call S('%(%#Error#%)', {'maxwidth': 20, 'fillchar': '-'})
call G(5, '%{"a\tb"}', {})
call G(10, '%s%l', {'maxwidth': 1})
call S('%5.2(abc%)', {'maxwidth': 5})
call G(3, '%-.', {'maxwidth': 40, 'fillchar': 'é'})
call G(2, '%R', {'maxwidth': 20})
call S('%=%C%=%s%=', {'use_winbar': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set ro
set ft=lua
call S('%C%#Error#%s%#Search#%l', {'maxwidth': 20})
call G(3, '%10f|', {'maxwidth': 10, 'fillchar': '5'})
call S('%6(éé%)', {'maxwidth': 20, 'fillchar': '-'})
call G(1, '%1*%(%0*%)', {'maxwidth': 5})
call S('%(%C%)', {'use_winbar': 1})
call S('%5n|', {'maxwidth': 3, 'fillchar': '='})
call G(39, '%@f@x%T', {'maxwidth': 1})
call G(1, '%{fnamemodify(bufname(), '':t'')}', {'maxwidth': 3, 'fillchar': '='})
call S('%@Cb@%l%T%C', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%5', {'maxwidth': 20})
call G(39, '%{}', {'maxwidth': 1})
call G(3, '%(%#Error#%)', {'maxwidth': 3, 'fillchar': '='})
call S('%1Tx%X', {'maxwidth': 10, 'fillchar': '5'})
call S('%T', {'use_tabline': 1})
call G(39, '%q', {'maxwidth': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%1Tx%X', {'use_winbar': 1})
call G(5, '%f', {'maxwidth': 1})
call S('%V', {'maxwidth': 5})
call S('%{''%f''}', {'maxwidth': 3, 'fillchar': '='})
call G(3, '%y', {'maxwidth': 5})
call S('%6(éé%)', {})
call G(39, '%{1+1}', {'maxwidth': 40, 'fillchar': 'é'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(3, '%l', {'maxwidth': 20, 'fillchar': '-'})
call G(3, '%%', {'use_tabline': 1})
call G(2, '%p', {'maxwidth': 40, 'fillchar': 'é'})
call S('%.3L', {'maxwidth': 5})
call S('%{%''%1*''%}', {'maxwidth': 40, 'fillchar': 'é'})
call S('%$Error$x', {'maxwidth': 40, 'fillchar': 'é'})
call G(3, '%5(ab%)', {'maxwidth': 10, 'fillchar': '5'})
call G(39, 'x%', {'maxwidth': 20})
call S('%w', {'maxwidth': 40, 'fillchar': 'é'})
call S('%H', {'use_tabline': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! 12G3|
set fdc=2 scl=yes
call G(39, '%2.1(éé%)', {'maxwidth': 20, 'fillchar': '-'})
call G(39, '%{xyz}', {'maxwidth': 20, 'fillchar': '-'})
call G(1, '%C%s%=%l ', {'use_winbar': 1})
call S('%@f@x%T', {'maxwidth': 3, 'fillchar': '='})
call S('%{%', {'maxwidth': 3, 'fillchar': '='})
call S('%(', {'maxwidth': 1})
call G(39, '%{}', {})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! 12G3|
call G(2, '%<abcdef', {'maxwidth': 5})
call S('%{"a\tb"}', {'maxwidth': 1})
call S('x%#Normal#%{''''}%#Error#', {'maxwidth': 10, 'fillchar': '5'})
call G(1, '%6(éé%)', {})
call G(39, '%S', {'maxwidth': 40, 'fillchar': 'é'})
call G(39, '%$Error$x', {})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(10, '%(%#Error#x%)', {'maxwidth': 20})
call S('%-', {})
call S('%5(ab%)', {'use_tabline': 1})
call G(39, '%{''a''}', {'maxwidth': 20, 'fillchar': '-'})
call S('abc%<def', {'maxwidth': 20, 'fillchar': '-'})
call S('%{''a''}', {'maxwidth': 20, 'fillchar': '-'})
call S('%W', {'maxwidth': 3, 'fillchar': '='})
call S('%5n|', {'maxwidth': 20, 'fillchar': '-'})
call S('%y', {'use_tabline': 1})
call S('%b', {'maxwidth': 10, 'fillchar': '5'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%5.2(abc%)', {'maxwidth': 20})
call S('%C%#Error#%s%#Search#%l', {'use_tabline': 1})
call S('%{1+1}', {'maxwidth': 3, 'fillchar': '='})
call S('%{xyz}', {'maxwidth': 20})
call G(1, '%$Error$x', {'use_winbar': 1})
call G(2, '%-.', {'use_tabline': 1})
call G(10, '%-.', {'use_tabline': 1})
call G(5, '%99n', {'maxwidth': 20, 'fillchar': '-'})
call G(39, '%a', {'maxwidth': 3, 'fillchar': '='})
call S('%1*%(%0*%)', {'maxwidth': 20, 'fillchar': '-'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! 12G3|
call S('%10f|', {'use_winbar': 1})
call S('%10f|', {'maxwidth': 3, 'fillchar': '='})
call S('%(a%=b%)', {'maxwidth': 1})
call S('%(%)', {'use_tabline': 1})
call S('%s', {'maxwidth': 40, 'fillchar': 'é'})
call G(2, '%-3C|%3s|', {'use_winbar': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(39, '%!''%{1}''', {'maxwidth': 20})
call G(39, '%%', {'maxwidth': 5})
call S('%{&ft}', {'maxwidth': 20, 'fillchar': '-'})
call G(5, '%!''%f''', {'maxwidth': 1})
call G(3, '%{%''%1*''%}', {'maxwidth': 5})
call S('%-5(ab%)', {'use_winbar': 1})
call G(2, '%#Foo bar#x', {'maxwidth': 10, 'fillchar': '5'})
call S('%{v:lnum}', {'use_tabline': 1})
call G(2, '%(%)', {'maxwidth': 20, 'fillchar': '-'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
setlocal ft=markdown
call G(1, '%(%#Error#%)', {'use_tabline': 1})
call G(3, '%.1n', {'maxwidth': 20})
call G(2, '%5(ab%)', {})
call G(5, '%=', {'maxwidth': 40, 'fillchar': 'é'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
2,5fold
2,5fold
call S('a%=b', {'maxwidth': 20})
call G(5, '%5(%C%s%)', {})
call S('%C%#Error#%s%#Search#%l', {'use_tabline': 1})
call S('%-5.3(abcdefghij%)', {'maxwidth': 5})
call G(5, '%$Error$x', {'use_winbar': 1})
call G(3, '%3(%=x%)', {'maxwidth': 1})
call S('a%=b%=c', {})
call S('%a', {'use_winbar': 1})
call G(10, '%L', {'maxwidth': 20})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set rnu
call G(2, '%!1', {'maxwidth': 1})
call S('%{1+1}', {'maxwidth': 5})
call G(2, '%k', {'maxwidth': 20})
call G(1, '%w', {'maxwidth': 5})
call S('%(%#Error#%)', {'maxwidth': 1})
call G(1, '%{%x}', {'maxwidth': 20, 'fillchar': '-'})
call S('%{%''%%f''%}', {'maxwidth': 3, 'fillchar': '='})
call S('%.3(abcdef%)', {'maxwidth': 5})
call S('%{%''%C%s''%}', {'maxwidth': 5})
call G(39, '%L', {'use_winbar': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(39, '%{&nu}', {'maxwidth': 5})
call S('%f', {'maxwidth': 3, 'fillchar': '='})
call S('%1*x%2*y%0*z', {'maxwidth': 3, 'fillchar': '='})
call S('%3(%=x%)', {'maxwidth': 40, 'fillchar': 'é'})
call G(3, '%5(ab%)', {'use_winbar': 1})
call G(10, '%{', {'maxwidth': 5})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! 5G
normal! x
call S('%Y', {'use_tabline': 1})
call S('%Y', {'maxwidth': 3, 'fillchar': '='})
call G(10, '%!1', {'maxwidth': 40, 'fillchar': 'é'})
call S('%B', {})
call G(2, '%#Foo bar#x', {'maxwidth': 20})
call S('%1*x%2*y%0*z', {'maxwidth': 20})
call S('%P', {'maxwidth': 20, 'fillchar': '-'})
call G(3, '%O', {'use_tabline': 1})
call S('%C%s%=%l ', {'maxwidth': 1})
call S('%{''a''}', {'use_tabline': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nomodifiable
call G(2, '%(%#Error#x%)', {'maxwidth': 20, 'fillchar': '-'})
call S('%M', {'use_tabline': 1})
call G(1, '%.3L', {'maxwidth': 5})
call G(2, '%{1+1}', {'maxwidth': 20})
call S('%m', {'use_tabline': 1})
call G(3, '%{{}}', {'maxwidth': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set fdc=auto:3 scl=auto:3 rnu
4,8fold
5,6fold
2,5fold
3,4fold
call S('%O', {'maxwidth': 20, 'fillchar': '-'})
call G(10, '%99n', {'maxwidth': 3, 'fillchar': '='})
call S('%.', {})
call S('%M', {'maxwidth': 10, 'fillchar': '5'})
call S('%{''é''}%f', {'maxwidth': 1})
call G(10, '%{"a\tb"}', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nu
call G(3, '%5n|', {'maxwidth': 5})
call S('%H', {'maxwidth': 1})
call G(5, '%P', {'maxwidth': 40, 'fillchar': 'é'})
call S('%<abcdef', {'use_winbar': 1})
call G(39, '%#Foo bar#x', {'maxwidth': 5})
call S('%5n|', {'maxwidth': 20, 'fillchar': '-'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! 5G
call G(3, '%99n', {'use_winbar': 1})
call S('%1*x%2*y%0*z', {'maxwidth': 20})
call S('%=%C%=%s%=', {'maxwidth': 10, 'fillchar': '5'})
call G(10, '%{%x}', {'maxwidth': 20})
call S('%z', {'maxwidth': 20})
call S('%5', {'maxwidth': 20, 'fillchar': '-'})
call S('%l%s', {'maxwidth': 20, 'fillchar': '-'})
call S('%{%''%f''%}', {'maxwidth': 10, 'fillchar': '5'})
call S('%C', {'maxwidth': 5})
call G(10, '%{&nu}', {'maxwidth': 10, 'fillchar': '5'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! 12G3|
call G(10, '%C%#Error#%s%#Search#%l', {'maxwidth': 20})
call S('%b', {'use_tabline': 1})
call G(2, '%!''%{1}''', {'use_winbar': 1})
call S('%s', {'maxwidth': 10, 'fillchar': '5'})
call G(39, '%{&nu}', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set fdc=3 scl=yes:2 nu cul
2,5fold
3,4fold
sign define a text=A
sign place 1 line=3 name=a buffer=1
2,5fold
call S('%.1n', {'maxwidth': 20})
call G(5, 'x%', {'maxwidth': 20})
call S('%=', {'maxwidth': 5})
call G(10, '%n', {'use_tabline': 1})
call G(39, '%o', {'maxwidth': 20})
call G(3, '%a', {'use_tabline': 1})
call S('%{%''%f''%}', {})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(39, '%{%}', {'maxwidth': 10, 'fillchar': '5'})
call S('%#Foo bar#x', {'maxwidth': 40, 'fillchar': 'é'})
call G(1, '%{%''%1*''%}', {'maxwidth': 1})
call G(5, '%{{}}', {'maxwidth': 20})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(3, '%@f@x%T', {'maxwidth': 10, 'fillchar': '5'})
call S('%{&ft}', {'maxwidth': 5})
call S('%(%)', {'maxwidth': 1})
call G(10, '%-5.3(abcdefghij%)', {'maxwidth': 1})
call S('%#Foo bar#x', {'maxwidth': 10, 'fillchar': '5'})
call G(39, '%.3(abcdef%)', {'maxwidth': 1})
call G(5, '%(', {'use_winbar': 1})
call G(2, '%z', {'maxwidth': 20, 'fillchar': '-'})
call S('%3(%=x%)', {'maxwidth': 5})
call S('%)', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nomodifiable
set ft=lua
call S('%n', {'maxwidth': 5})
call S('%{%''%C%s''%}', {'maxwidth': 1})
call G(3, '%.1C%.1s', {'use_tabline': 1})
call S('%%%f', {'maxwidth': 10, 'fillchar': '5'})
call S('%05n', {'maxwidth': 5})
call G(10, '%.1n', {'use_tabline': 1})
call G(39, '%{xyz}', {'maxwidth': 5})
call G(3, '%{%x}', {'maxwidth': 10, 'fillchar': '5'})
call G(2, '%m', {'maxwidth': 20})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
2,5fold
3,4fold
normal! zR
call G(39, '%{&nu}', {'maxwidth': 20})
call S('%{"\x01"}', {'maxwidth': 40, 'fillchar': 'é'})
call S('%10.3f|', {'maxwidth': 1})
call G(39, '%s%l', {})
call S('%V', {'maxwidth': 20})
call S('%2.1(éé%)', {'maxwidth': 5})
call G(5, '%#Error#x%#Search#y%*z', {'maxwidth': 40, 'fillchar': 'é'})
call G(1, '%a', {'maxwidth': 3, 'fillchar': '='})
call G(1, '%N', {})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('abc%<def', {'use_tabline': 1})
call G(10, '%10f|', {'use_tabline': 1})
call S('%20(a%=b%)', {'maxwidth': 20, 'fillchar': '-'})
call G(5, '%{g:actual_curbuf}', {'maxwidth': 20, 'fillchar': '-'})
call S('%{"\x01"}', {'maxwidth': 3, 'fillchar': '='})
call G(3, '%{{}}', {'maxwidth': 3, 'fillchar': '='})
call S('%{"a\tb"}', {'maxwidth': 20})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set et
normal! 4G
normal! 12G3|
call G(10, '%{''a''}', {'use_winbar': 1})
call S('%{''%f''}', {'maxwidth': 3, 'fillchar': '='})
call G(5, '%{%''%%{1}''%}', {'use_tabline': 1})
call G(2, '%20(a%=b%)', {'maxwidth': 10, 'fillchar': '5'})
call G(39, '%<abcdef', {'use_tabline': 1})
call S('%<abcdef', {'maxwidth': 20, 'fillchar': '-'})
call S('%{1+1}', {'maxwidth': 20, 'fillchar': '-'})
call G(10, '%c', {'maxwidth': 20, 'fillchar': '-'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%p', {'maxwidth': 10, 'fillchar': '5'})
call G(5, '%C%#Error#%s%#Search#%l', {'use_winbar': 1})
call G(1, 'a%=b', {})
call S('%#Error#x%#Search#y%*z', {'maxwidth': 10, 'fillchar': '5'})
call G(10, '%S', {'maxwidth': 40, 'fillchar': 'é'})
call S('%.1n', {})
call G(1, '%M', {'maxwidth': 5})
call S('%a', {'maxwidth': 5})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nu fdc=2 scl=yes:2
normal! 12G3|
call S('%(%f%)', {})
call G(1, '%{v:lnum}', {'use_winbar': 1})
call G(1, '%{&nu}', {'maxwidth': 40, 'fillchar': 'é'})
call S('%=', {'maxwidth': 40, 'fillchar': 'é'})
call G(3, '%q', {'use_winbar': 1})
call S('%-.', {'use_tabline': 1})
call S('%v', {})
call S('%0f', {'maxwidth': 20, 'fillchar': '-'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%{%''%%{1}''%}', {})
call S('%{&ft}', {})
call S('%{%''%%f''%}', {})
call S('%T', {'maxwidth': 10, 'fillchar': '5'})
call G(10, '%.3(abcdef%)', {'maxwidth': 40, 'fillchar': 'é'})
call G(3, '%C%s%=%l ', {'maxwidth': 20})
call G(5, '%{g:actual_curwin}', {})
call S('%-5.3(abcdefghij%)', {'maxwidth': 5})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! 5G
2,5fold
call S('%{%}', {'maxwidth': 40, 'fillchar': 'é'})
call G(39, '%1*x%2*y%0*z', {'maxwidth': 40, 'fillchar': 'é'})
call G(3, '%m', {})
call G(5, '%-.', {'maxwidth': 10, 'fillchar': '5'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(2, '%10f|', {'maxwidth': 3, 'fillchar': '='})
call S('%@Cb@%l%T%C', {'maxwidth': 3, 'fillchar': '='})
call S('%{"a\tb"}', {'maxwidth': 5})
call G(2, 'a%=b%=c', {'use_winbar': 1})
call G(39, '%5(ab%)', {'maxwidth': 40, 'fillchar': 'é'})
call G(3, '%{%''%%f''%}', {'maxwidth': 1})
call S('%)', {'maxwidth': 10, 'fillchar': '5'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%p', {'maxwidth': 20})
call S('%C', {'maxwidth': 1})
call G(39, '%%', {'maxwidth': 5})
call S('%C', {'use_winbar': 1})
call S('%!''%f''', {'maxwidth': 40, 'fillchar': 'é'})
call S('%(%)', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
sign define a text=A texthl=Todo numhl=Search culhl=Error
sign define b text=BB
sign place 1 line=2 name=a buffer=1
sign place 2 line=3 name=b buffer=1
sign place 3 line=3 name=a buffer=1
set fdc=2 scl=yes
call S('%t', {})
call G(2, '%{&ft}', {'maxwidth': 5})
call G(39, '%)', {'maxwidth': 20, 'fillchar': '-'})
call G(10, '%M', {'maxwidth': 1})
call G(2, '%s%l', {'maxwidth': 20, 'fillchar': '-'})
call G(2, '%{%''%%f''%}', {'use_winbar': 1})
call S('%{%}', {'use_tabline': 1})
call S('%5n|', {'maxwidth': 40, 'fillchar': 'é'})
call S('%-5.3(abcdefghij%)', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nomodifiable
2,5fold
3,4fold
call G(2, '%-5.3(abcdefghij%)', {'maxwidth': 10, 'fillchar': '5'})
call G(2, '%{1/0}', {'use_tabline': 1})
call S('%5(%C%s%)', {'maxwidth': 3, 'fillchar': '='})
call S('%-10f|', {'maxwidth': 3, 'fillchar': '='})
call S('%#Foo bar#x', {'maxwidth': 5})
call G(5, '%!''%f''', {'maxwidth': 5})
call S('%99n', {'maxwidth': 40, 'fillchar': 'é'})
call G(5, '%-3.1f|', {'use_winbar': 1})
call G(2, '%f', {'maxwidth': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(39, '%{g:actual_curbuf}', {})
call S('x%#Normal#%{''''}%#Error#', {'maxwidth': 20})
call G(10, '%{%', {'use_winbar': 1})
call S('%f', {'maxwidth': 40, 'fillchar': 'é'})
call G(10, '%z', {})
call G(2, '%N', {'maxwidth': 10, 'fillchar': '5'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! 5G
call S('%{"\x01"}', {'maxwidth': 10, 'fillchar': '5'})
call S('%5(ab%)', {'maxwidth': 5})
call G(3, '%f', {'maxwidth': 10, 'fillchar': '5'})
call S('%)', {'use_tabline': 1})
call S('%T', {'maxwidth': 5})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nu
call S('%{"a\tb"}', {'maxwidth': 3, 'fillchar': '='})
call S('%{[1]}', {'maxwidth': 20, 'fillchar': '-'})
call S('%R', {'maxwidth': 20, 'fillchar': '-'})
call G(1, '%b', {'use_winbar': 1})
call S('%P', {'maxwidth': 40, 'fillchar': 'é'})
call G(39, '%k', {'maxwidth': 3, 'fillchar': '='})
call G(1, '%.1C%.1s', {'maxwidth': 1})
call S('a%=b', {'maxwidth': 3, 'fillchar': '='})
call G(5, '%n', {'maxwidth': 1})
call S('%v', {'maxwidth': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
2,5fold
3,4fold
call G(2, '%T', {'maxwidth': 3, 'fillchar': '='})
call G(39, '%l%s', {'maxwidth': 10, 'fillchar': '5'})
call S('%(%#Error#%)', {'use_winbar': 1})
call S('%{v:lnum}', {'use_winbar': 1})
call S('%Y', {'use_tabline': 1})
call G(1, '%V', {'maxwidth': 3, 'fillchar': '='})
call S('%(%#Error#x%)', {'maxwidth': 20})
call S('%r', {'maxwidth': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nu fdc=2 scl=yes:2
call G(1, '%{fnamemodify(bufname(), '':t'')}', {'maxwidth': 3, 'fillchar': '='})
call G(3, '%10.3f|', {'maxwidth': 3, 'fillchar': '='})
call S('%#Error#x%#Search#y%*z', {'maxwidth': 3, 'fillchar': '='})
call S('%S', {'maxwidth': 40, 'fillchar': 'é'})
call S('abc%<def', {'maxwidth': 10, 'fillchar': '5'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set rnu
call G(10, '%y', {'maxwidth': 20, 'fillchar': '-'})
call G(5, '%-10f|', {'maxwidth': 3, 'fillchar': '='})
call S('x%#Normal#%{''''}%#Error#', {'maxwidth': 3, 'fillchar': '='})
call G(39, '%-5(ab%)', {'maxwidth': 40, 'fillchar': 'é'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(5, '%{%x}', {'maxwidth': 20})
call S('%T', {'maxwidth': 20})
call G(2, '%.', {'maxwidth': 1})
call G(5, '%{%''%f''%}', {})
call G(10, '%6(éé%)', {'maxwidth': 10, 'fillchar': '5'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(2, '%-5n|', {'maxwidth': 10, 'fillchar': '5'})
call G(1, '%W', {'maxwidth': 20, 'fillchar': '-'})
call S('%=', {'maxwidth': 3, 'fillchar': '='})
call G(5, '%{"\x01"}', {'use_winbar': 1})
call S('%99n', {'use_tabline': 1})
call S('%W', {'maxwidth': 10, 'fillchar': '5'})
call S('%(%f%)', {'maxwidth': 10, 'fillchar': '5'})
call S('%L', {'use_winbar': 1})
call G(5, '%1*%(%0*%)', {'maxwidth': 1})
call G(10, '%m', {'maxwidth': 40, 'fillchar': 'é'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set rnu
set ft=lua
call S('%20(a%=b%)', {'maxwidth': 5})
call S('%{''é''}%f', {'maxwidth': 20, 'fillchar': '-'})
call G(39, '%B', {'use_tabline': 1})
call G(1, '%L', {'maxwidth': 20})
call G(2, '%{%', {'use_winbar': 1})
call G(3, '%#Error#x%#Search#y%*z', {'use_tabline': 1})
call G(1, 'x%', {'maxwidth': 10, 'fillchar': '5'})
call S('%k', {'maxwidth': 40, 'fillchar': 'é'})
call G(10, '%o', {'maxwidth': 20, 'fillchar': '-'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(1, '%(', {'maxwidth': 40, 'fillchar': 'é'})
call S('%(%#Error#x%)', {'maxwidth': 20, 'fillchar': '-'})
call G(5, '%W', {'use_winbar': 1})
call S('%T', {'maxwidth': 20})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(2, '%l', {'use_tabline': 1})
call G(2, '%2.1(éé%)', {'maxwidth': 40, 'fillchar': 'é'})
call S('%{"\x01"}', {'use_winbar': 1})
call G(10, '%a', {'maxwidth': 20, 'fillchar': '-'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set et
normal! 4G
2,5fold
3,4fold
normal! zR
call S('%{1/0}', {'maxwidth': 20})
call G(10, '%{{}}', {'maxwidth': 20, 'fillchar': '-'})
call S('%.3L', {'use_winbar': 1})
call G(1, '%-5.3(abcdefghij%)', {'maxwidth': 1})
call G(39, '%t', {'maxwidth': 20})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! 12G$
set nu fdc=2 scl=yes:2
call S('%-10f|', {'maxwidth': 3, 'fillchar': '='})
call S('%{%''%C%s''%}', {'maxwidth': 40, 'fillchar': 'é'})
call S('%.', {'maxwidth': 1})
call S('%{[1]}', {'maxwidth': 20, 'fillchar': '-'})
call G(39, '%-', {'use_tabline': 1})
call G(3, '%.3L', {'maxwidth': 40, 'fillchar': 'é'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set scl=number nu
call G(10, '%{%''%f''%}', {'maxwidth': 10, 'fillchar': '5'})
call S('%{1/0}', {'maxwidth': 10, 'fillchar': '5'})
call S('%B', {'maxwidth': 20})
call S('%r', {'maxwidth': 20})
call G(39, '%-3C|%3s|', {'use_tabline': 1})
call G(1, '%o', {'maxwidth': 5})
call S('%c', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%-5(ab%)', {'maxwidth': 3, 'fillchar': '='})
call G(1, '%@f@x%T', {'use_winbar': 1})
call G(1, '%l%s', {})
call G(1, '%{fnamemodify(bufname(), '':t'')}', {'use_winbar': 1})
call G(5, '%20(a%=b%)', {'use_tabline': 1})
call G(1, '%{%''%C%s''%}', {'maxwidth': 20})
call S('%!''%{1}''', {'maxwidth': 20})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(3, '%{%''%%{1}''%}', {'maxwidth': 20, 'fillchar': '-'})
call G(10, '%{g:actual_curbuf}', {'maxwidth': 40, 'fillchar': 'é'})
call G(2, '%n', {'maxwidth': 3, 'fillchar': '='})
call S('%{%''%1*''%}', {'maxwidth': 40, 'fillchar': 'é'})
call S('%5n|', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(10, '%k', {'maxwidth': 20, 'fillchar': '-'})
call S('%{"\x01"}', {'maxwidth': 5})
call G(39, '%R', {'maxwidth': 1})
call S('%P', {'maxwidth': 20, 'fillchar': '-'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set fdc=3 scl=yes:2 nu cul
2,5fold
3,4fold
sign define a text=A
sign place 1 line=3 name=a buffer=1
normal! 12G$
call G(1, '%m', {'maxwidth': 20, 'fillchar': '-'})
call G(39, '%H', {'use_winbar': 1})
call G(3, '%5(%C%s%)', {'maxwidth': 10, 'fillchar': '5'})
call S('%{"a\tb"}', {'maxwidth': 20})
call G(10, '%{''a''}', {'maxwidth': 40, 'fillchar': 'é'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set fdc=auto:3 scl=auto:3 rnu
4,8fold
5,6fold
sign define a text=A texthl=Todo numhl=Search culhl=Error
sign define b text=BB
sign place 1 line=2 name=a buffer=1
sign place 2 line=3 name=b buffer=1
sign place 3 line=3 name=a buffer=1
call G(1, '%q', {'maxwidth': 3, 'fillchar': '='})
call G(39, '%%%f', {'maxwidth': 5})
call G(5, '%v', {'maxwidth': 1})
call G(3, '%{&ft}', {'maxwidth': 3, 'fillchar': '='})
call S('%{[1]}', {'maxwidth': 20, 'fillchar': '-'})
call G(39, '%@f@x%T', {'use_winbar': 1})
call G(39, '%c', {'maxwidth': 3, 'fillchar': '='})
call G(1, '%w', {'use_winbar': 1})
call S('%{%x}', {'use_tabline': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('abc%<def', {'use_tabline': 1})
call G(3, '%(', {'use_tabline': 1})
call G(3, '%10.3f|', {'maxwidth': 10, 'fillchar': '5'})
call S('%5(ab%)', {'use_winbar': 1})
call S('%{"a\tb"}', {'maxwidth': 20, 'fillchar': '-'})
call G(5, '%{xyz}', {'use_tabline': 1})
call G(3, '%.3L', {'use_tabline': 1})
call G(3, '%s', {'maxwidth': 10, 'fillchar': '5'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! 12G3|
call S('%%', {'maxwidth': 3, 'fillchar': '='})
call S('x%', {'maxwidth': 5})
call S('%.3(abcdef%)', {'maxwidth': 20, 'fillchar': '-'})
call G(5, '%-10f|', {'maxwidth': 40, 'fillchar': 'é'})
call S('%s', {'maxwidth': 10, 'fillchar': '5'})
call G(2, '%.1n', {'maxwidth': 1})
call G(39, '%%%f', {'maxwidth': 20})
call G(10, '%l%s', {'maxwidth': 20, 'fillchar': '-'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
2,5fold
3,4fold
set nu rnu
call S('%S', {'maxwidth': 3, 'fillchar': '='})
call G(10, '%05n', {'maxwidth': 10, 'fillchar': '5'})
call G(39, '%{%}', {'maxwidth': 1})
call G(1, '%-5.3(abcdefghij%)', {'maxwidth': 10, 'fillchar': '5'})
call G(5, '%-5(ab%)', {'maxwidth': 20, 'fillchar': '-'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! 12G$
call G(2, '%5(%C%s%)', {'use_tabline': 1})
call G(2, '%L', {'maxwidth': 3, 'fillchar': '='})
call S('%{{}}', {'maxwidth': 20, 'fillchar': '-'})
call G(5, '%{%''%f''%}', {'maxwidth': 40, 'fillchar': 'é'})
call G(1, '%l', {'maxwidth': 40, 'fillchar': 'é'})
call S('%.3L', {'maxwidth': 10, 'fillchar': '5'})
call G(10, '%V', {'maxwidth': 3, 'fillchar': '='})
call S('%{}', {'maxwidth': 40, 'fillchar': 'é'})
call S('%m', {'maxwidth': 1})
call G(2, '%{fnamemodify(bufname(), '':t'')}', {'use_winbar': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! 12G$
set nomodifiable
call G(5, '%.1n', {'maxwidth': 40, 'fillchar': 'é'})
call S('%(', {'maxwidth': 10, 'fillchar': '5'})
call G(39, '%T', {'use_tabline': 1})
call G(3, '%{v:lnum}', {'use_winbar': 1})
call S('%m', {'use_tabline': 1})
call G(3, '%W', {'use_tabline': 1})
call G(10, '%$Error$x', {'maxwidth': 5})
call S('%(%)', {'maxwidth': 20})
call S('%0f', {'maxwidth': 5})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(1, '%!''%{1}''', {'maxwidth': 40, 'fillchar': 'é'})
call G(5, '%k', {'use_winbar': 1})
call G(39, '%b', {'maxwidth': 5})
call G(10, '%o', {'maxwidth': 1})
call S('abc%<def', {'maxwidth': 40, 'fillchar': 'é'})
call S('%{1+1}', {'use_winbar': 1})
call G(39, '%{v:lnum}', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set fdc=2 scl=yes
2,5fold
3,4fold
call G(10, '%S', {'maxwidth': 10, 'fillchar': '5'})
call G(5, '%{%''%C%s''%}', {'maxwidth': 1})
call S('%(%C%)', {'maxwidth': 5})
call S('%99n', {'maxwidth': 5})
call S('%{fnamemodify(bufname(), '':t'')}', {'maxwidth': 10, 'fillchar': '5'})
call G(3, '%y', {'use_winbar': 1})
call G(10, '%{%', {'maxwidth': 10, 'fillchar': '5'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set fdc=2 scl=yes
set fdc=2 scl=yes
call G(2, '%(%f%)', {})
call G(3, '%n', {'maxwidth': 20})
call S('%%%f', {'maxwidth': 3, 'fillchar': '='})
call G(10, '%<abcdef', {})
call S('%(%C%)', {'use_tabline': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
sign define a text=A texthl=Todo numhl=Search culhl=Error
sign define b text=BB
sign place 1 line=2 name=a buffer=1
sign place 2 line=3 name=b buffer=1
sign place 3 line=3 name=a buffer=1
call S('a%=b%=c', {'maxwidth': 3, 'fillchar': '='})
call S('%1Tx%X', {'maxwidth': 10, 'fillchar': '5'})
call G(10, '%{%}', {'use_winbar': 1})
call S('%10.3f|', {})
call S('%S', {'maxwidth': 10, 'fillchar': '5'})
call G(2, '%{%', {'maxwidth': 1})
call S('%(%)', {'maxwidth': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set ft=lua
call G(5, '%l', {'maxwidth': 5})
call S('%5(ab%)', {'use_winbar': 1})
call G(3, '%=', {'use_tabline': 1})
call G(2, '%{1+1}', {'use_winbar': 1})
call G(5, '%(%#Error#%)', {'use_winbar': 1})
call S('%-10f|', {'use_winbar': 1})
call S('%20(a%=b%)', {'use_tabline': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! x
normal! 12G$
call G(5, '%z', {'maxwidth': 20})
call S('%{fnamemodify(bufname(), '':t'')}', {'maxwidth': 3, 'fillchar': '='})
call G(5, '%O', {'maxwidth': 20})
call S('%C%s%=%l ', {'maxwidth': 20, 'fillchar': '-'})
call G(10, '%C%s%=%l ', {'maxwidth': 3, 'fillchar': '='})
call G(1, 'abc%<def', {'maxwidth': 20, 'fillchar': '-'})
call S('%a', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set fdc=2 scl=yes
set nu fdc=2 scl=yes:2
call S('a%=b', {'use_tabline': 1})
call G(10, '%l', {'maxwidth': 3, 'fillchar': '='})
call G(39, '%-3.1f|', {'maxwidth': 40, 'fillchar': 'é'})
call S('%{%''%%f''%}', {'maxwidth': 20, 'fillchar': '-'})
call S('%a', {'maxwidth': 20})
call G(5, '%{%', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set fdc=3 scl=yes:2 nu cul
2,5fold
3,4fold
sign define a text=A
sign place 1 line=3 name=a buffer=1
call G(3, '%m', {'maxwidth': 20})
call S('%0f', {})
call S('%.1C%.1s', {'maxwidth': 1})
call G(2, '%{"\x01"}', {})
call G(2, '%C%s%=%l ', {'maxwidth': 1})
call S('%V', {'use_winbar': 1})
call S('%{g:actual_curwin}', {'maxwidth': 20, 'fillchar': '-'})
call S('%a', {'maxwidth': 20})
call S('%{}', {})
call S('%l%s', {'maxwidth': 5})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nu fdc=2 scl=yes:2
set nu rnu
call G(5, '%{&nu}', {'maxwidth': 3, 'fillchar': '='})
call G(1, 'abc%<def', {'maxwidth': 10, 'fillchar': '5'})
call S('%y', {'maxwidth': 3, 'fillchar': '='})
call G(1, '%W', {'maxwidth': 3, 'fillchar': '='})
call G(39, '%P', {})
call G(1, '%!''%{1}''', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%(%f%)', {'maxwidth': 10, 'fillchar': '5'})
call S('%(%f%)', {'maxwidth': 3, 'fillchar': '='})
call G(5, '%a', {'maxwidth': 20})
call S('%{[1]}', {'use_tabline': 1})
call S('%{xyz}', {'maxwidth': 10, 'fillchar': '5'})
call S('%h', {'maxwidth': 20, 'fillchar': '-'})
call G(10, '%6(éé%)', {'maxwidth': 5})
call S('%-5.3(abcdefghij%)', {'maxwidth': 5})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(10, '%20(a%=b%)', {'maxwidth': 1})
call G(2, '%L', {'maxwidth': 5})
call G(2, '%{%}', {'maxwidth': 10, 'fillchar': '5'})
call S('%T', {'use_tabline': 1})
call S('%(%C%)', {'maxwidth': 20})
call G(39, '%-3C|%3s|', {'maxwidth': 20, 'fillchar': '-'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nu rnu
call S('%3(%=x%)', {'maxwidth': 3, 'fillchar': '='})
call G(5, '%{%', {'use_tabline': 1})
call S('%@f@x%T', {'use_tabline': 1})
call G(39, '%t', {'maxwidth': 1})
call G(10, '%5.2(abc%)', {'maxwidth': 3, 'fillchar': '='})
call S('%{xyz}', {})
call G(5, '%6(éé%)', {})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(5, '%z', {})
call S('%L', {'maxwidth': 40, 'fillchar': 'é'})
call G(2, '%$Error$x', {'use_tabline': 1})
call G(2, '%B', {'use_tabline': 1})
call G(5, '%-5.3(abcdefghij%)', {'maxwidth': 5})
call G(39, '%y', {'maxwidth': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(5, '%{%''%f''%}', {'use_tabline': 1})
call S('%5.2(abc%)', {'maxwidth': 20, 'fillchar': '-'})
call S('%3(%=x%)', {'use_tabline': 1})
call S('%(%#Error#x%)', {'maxwidth': 40, 'fillchar': 'é'})
call S('a%=b%=c', {'maxwidth': 20})
call G(1, '%(%f%)', {'maxwidth': 20, 'fillchar': '-'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set fdc=3 scl=yes:2 nu cul
2,5fold
3,4fold
sign define a text=A
sign place 1 line=3 name=a buffer=1
call S('a%=b%=c', {'maxwidth': 10, 'fillchar': '5'})
call G(10, '%5', {})
call G(2, '%99n', {'maxwidth': 20, 'fillchar': '-'})
call G(5, '%.1n', {'maxwidth': 20, 'fillchar': '-'})
call S('%{%x}', {'use_tabline': 1})
call S('%-', {'use_tabline': 1})
call G(10, '%1*%(%0*%)', {'maxwidth': 1})
call S('%H', {'maxwidth': 20})
call G(5, '%{&ft}', {'maxwidth': 3, 'fillchar': '='})
call S('%O', {'maxwidth': 40, 'fillchar': 'é'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%s%l', {'use_winbar': 1})
call S('%!1', {'use_tabline': 1})
call G(2, '%{%''%C%s''%}', {'maxwidth': 20, 'fillchar': '-'})
call S('x%#Normal#%{''''}%#Error#', {'maxwidth': 3, 'fillchar': '='})
call G(5, '%{%''%1*''%}', {'maxwidth': 20, 'fillchar': '-'})
call G(1, '%R', {'maxwidth': 20})
call G(5, '%5.2(abc%)', {'maxwidth': 40, 'fillchar': 'é'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set fdc=auto:3 scl=auto:3 rnu
4,8fold
5,6fold
call S('%L', {'maxwidth': 20})
call G(3, '%.', {'maxwidth': 40, 'fillchar': 'é'})
call G(10, '%3(%=x%)', {'use_winbar': 1})
call G(3, '%(%C%)', {'maxwidth': 5})
call S('%H', {'maxwidth': 3, 'fillchar': '='})
call G(10, '%{%''%f''%}', {'use_winbar': 1})
call S('%c', {'maxwidth': 20, 'fillchar': '-'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! x
split
wincmd w
call S('x%#Normal#%{''''}%#Error#', {})
call S('%05n', {'maxwidth': 3, 'fillchar': '='})
call G(2, '%z', {'use_winbar': 1})
call S('%S', {'maxwidth': 40, 'fillchar': 'é'})
call S('%<abcdef', {'maxwidth': 1})
call S('%s%l', {'maxwidth': 5})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set et
normal! 4G
call S('%{v:lnum}', {'use_tabline': 1})
call G(10, '%%', {'maxwidth': 3, 'fillchar': '='})
call G(1, '%{%''%f''%}', {'maxwidth': 1})
call G(10, '%r', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set nu
call S('%{%x}', {'maxwidth': 40, 'fillchar': 'é'})
call G(10, '%T', {'maxwidth': 20})
call S('%5(%C%s%)', {'maxwidth': 20})
call S('%.3(abcdef%)', {'maxwidth': 3, 'fillchar': '='})
call G(1, '%10.3f|', {'maxwidth': 3, 'fillchar': '='})
call G(5, '%C%#Error#%s%#Search#%l', {'maxwidth': 5})
call G(39, '%H', {'use_tabline': 1})
call S('%O', {'use_tabline': 1})
call G(3, '%5(%C%s%)', {})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(5, '%{fnamemodify(bufname(), '':t'')}', {'maxwidth': 20, 'fillchar': '-'})
call S('%.3L', {'maxwidth': 3, 'fillchar': '='})
call G(39, '%n', {'maxwidth': 3, 'fillchar': '='})
call G(39, '%{"\x01"}', {'maxwidth': 10, 'fillchar': '5'})
call G(1, '%-5(ab%)', {'maxwidth': 20})
call S('%{&ft}', {'maxwidth': 20, 'fillchar': '-'})
call G(39, '%(%f%)', {'maxwidth': 10, 'fillchar': '5'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(3, '%{%''%1*''%}', {'maxwidth': 20})
call S('%#Error#x%#Search#y%*z', {'use_tabline': 1})
call S('%n', {'use_winbar': 1})
call G(39, '%{fnamemodify(bufname(), '':t'')}', {'use_winbar': 1})
call G(3, '%{%x}', {'maxwidth': 10, 'fillchar': '5'})
call G(39, '%S', {'maxwidth': 40, 'fillchar': 'é'})
call S('%{%x}', {'maxwidth': 20, 'fillchar': '-'})
call G(2, '%W', {'maxwidth': 10, 'fillchar': '5'})
call S('%5', {'maxwidth': 5})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(1, '%y', {'maxwidth': 20, 'fillchar': '-'})
call G(3, 'a%=b%=c', {'maxwidth': 1})
call G(3, '%C', {})
call G(10, '%W', {})
call G(1, '%(%#Error#x%)', {'maxwidth': 5})
call G(1, '%v', {'use_tabline': 1})
call S('%!1', {'maxwidth': 20})
call G(39, '%20(a%=b%)', {'maxwidth': 10, 'fillchar': '5'})
call G(1, '%O', {'maxwidth': 40, 'fillchar': 'é'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
setlocal ft=markdown
set fdc=auto:3 scl=auto:3 rnu
4,8fold
5,6fold
call G(39, '%{winnr()}', {'use_tabline': 1})
call G(10, '%{g:actual_curwin}', {'maxwidth': 3, 'fillchar': '='})
call S('%{{}}', {'maxwidth': 1})
call S('%N', {'use_winbar': 1})
call G(2, '%-5n|', {'use_winbar': 1})
call G(3, '%{%''%C%s''%}', {'use_tabline': 1})
call G(1, '%(a%=b%)', {})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
setlocal ft=markdown
set et
normal! 4G
call G(39, '%.2f', {'use_winbar': 1})
call G(2, '%%%f', {'maxwidth': 40, 'fillchar': 'é'})
call S('%{', {'maxwidth': 3, 'fillchar': '='})
call S('%)', {'maxwidth': 20})
call S('%1Tx%X', {'maxwidth': 40, 'fillchar': 'é'})
call G(10, '%{{}}', {'maxwidth': 40, 'fillchar': 'é'})
call G(39, '%{{}}', {'maxwidth': 40, 'fillchar': 'é'})
call G(1, '%-3C|%3s|', {'maxwidth': 40, 'fillchar': 'é'})
call G(39, '%3(%=x%)', {'maxwidth': 40, 'fillchar': 'é'})
call G(2, '%{%''%%f''%}', {'maxwidth': 20, 'fillchar': '-'})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%.3L', {'maxwidth': 10, 'fillchar': '5'})
call G(2, '%2.1(éé%)', {'maxwidth': 20})
call S('%C%s%=%l ', {'maxwidth': 20})
call S('%$Error$x', {'maxwidth': 20})
call G(2, '%{v:lnum}', {'maxwidth': 40, 'fillchar': 'é'})
call G(39, '%B', {})
call S('%{"a\tb"}', {'maxwidth': 20, 'fillchar': '-'})
call G(5, '%r', {'maxwidth': 40, 'fillchar': 'é'})
call S('%-5n|', {'maxwidth': 20, 'fillchar': '-'})
call S('%99n', {'use_winbar': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call S('%%%f', {'use_tabline': 1})
call G(2, '%-', {'maxwidth': 20})
call S('%1*x%2*y%0*z', {'maxwidth': 1})
call G(10, 'a%=b%=c', {})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! 12G$
call G(2, '%=%C%=%s%=', {'maxwidth': 20, 'fillchar': '-'})
call S('%6(éé%)', {})
call S('%.', {'maxwidth': 10, 'fillchar': '5'})
call G(39, '%1*x%2*y%0*z', {'maxwidth': 3, 'fillchar': '='})
call G(3, '%{1/0}', {'maxwidth': 20})
call S('%a', {'maxwidth': 3, 'fillchar': '='})
call G(39, '%o', {'maxwidth': 40, 'fillchar': 'é'})
call G(39, '%6(éé%)', {'maxwidth': 3, 'fillchar': '='})
call S('%10.3f|', {'maxwidth': 3, 'fillchar': '='})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set ft=lua
call S('%z', {'maxwidth': 1})
call G(2, '%z', {'use_tabline': 1})
call G(1, '%r', {'maxwidth': 3, 'fillchar': '='})
call G(3, '%f', {'use_winbar': 1})
call S('%b', {})
call G(1, '%m', {'maxwidth': 20, 'fillchar': '-'})
call S('%k', {'maxwidth': 20})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
set et
normal! 4G
2,5fold
3,4fold
call G(3, '%-5(ab%)', {'maxwidth': 3, 'fillchar': '='})
call S('a%=b%=c', {'maxwidth': 5})
call S('%(', {'use_tabline': 1})
call G(5, '%{%''%C%s''%}', {'maxwidth': 5})
call G(5, '%q', {'maxwidth': 1})
call G(1, '%C', {'maxwidth': 5})
call S('%5n|', {'maxwidth': 5})
call S('%{"\x01"}', {'use_winbar': 1})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
normal! 12G$
call S('%{%', {'maxwidth': 10, 'fillchar': '5'})
call G(3, '%5(%C%s%)', {})
call S('%-10f|', {})
call S('%=', {'use_tabline': 1})
call G(3, '%10f|', {'use_winbar': 1})
call S('%v', {'maxwidth': 40, 'fillchar': 'é'})
call G(3, '%.', {'maxwidth': 20})
call G(39, '%@f@x%T', {'maxwidth': 5})
call G(1, '%@Cb@%l%T%C', {'maxwidth': 20})
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! S(fmt, ...) abort
  let opts = a:0 ? a:1 : {}
  try
    let o = nvim_eval_statusline(a:fmt, extend({'highlights': v:true}, opts))
    echo string(a:fmt) . ' | ' . string(o.str) . ' | ' . o.width . ' | ' . join(map(copy(o.highlights), {_, h -> h.start . ':' . h.group . ':' . join(h.groups, '+')}), ' ')
  catch
    echo string(a:fmt) . ' !! ' . v:exception
  endtry
endfunction
function! G(lnum, fmt, ...) abort
  call call('S', [a:fmt, extend({'use_statuscol_lnum': a:lnum}, a:0 ? a:1 : {})])
endfunction
call G(39, '%z', {'maxwidth': 3, 'fillchar': '='})
call G(1, '%{''%f''}', {'maxwidth': 40, 'fillchar': 'é'})
call G(2, '%#Error#x%#Search#y%*z', {'maxwidth': 5})
call G(39, '%f', {'maxwidth': 20, 'fillchar': '-'})
call G(2, '%w', {'maxwidth': 40, 'fillchar': 'é'})
call G(10, '%.1n', {'use_winbar': 1})
call S('%{%''%C%s''%}', {})
