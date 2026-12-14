function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=russian-jcuken
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("i" . 'f jgG' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('F', 'i'), maparg('F', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=russian-jcuken
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("i\<C-^>x\<C-^>" . 'YVQpZycxK a zn' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('F', 'i'), maparg('F', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=russian-jcuken
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("i" . 'U kFuDF iTDzRq' . "\<CR>" . 'qRzDTi FDuFk U' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('F', 'i'), maparg('F', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=russian-jcuken
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("/" . 'h kMuC KpBWb' . "\<Esc>", 'xt')
call add(g:r, [@/, histget('/')])
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('F', 'i'), maparg('F', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=russian-jcuken
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("A" . 'zocEeQA Cu' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('F', 'i'), maparg('F', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=greek_utf-8
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("i" . 'szn w bªzErvB' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('Q', 'i'), maparg('Q', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=greek_utf-8
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("i\<C-^>x\<C-^>" . 'rYK dD dyq br' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('Q', 'i'), maparg('Q', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=greek_utf-8
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("i" . 'dkCyyihSE' . "\<CR>" . 'EShiyyCkd' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('Q', 'i'), maparg('Q', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=greek_utf-8
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("/" . 'cNy  BTKY nxg' . "\<Esc>", 'xt')
call add(g:r, [@/, histget('/')])
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('Q', 'i'), maparg('Q', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=greek_utf-8
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("A" . 'DvQMVuª O' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('Q', 'i'), maparg('Q', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=hebrew_utf-8
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("i" . 'U lEwj pnytt' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('a', 'i'), maparg('a', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=hebrew_utf-8
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("i\<C-^>x\<C-^>" . 'ar Eslkrx' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('a', 'i'), maparg('a', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=hebrew_utf-8
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("i" . '   rUr oIlUa' . "\<CR>" . 'aUlIo rUr   ' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('a', 'i'), maparg('a', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=hebrew_utf-8
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("/" . 'jyiUDwok' . "\<Esc>", 'xt')
call add(g:r, [@/, histget('/')])
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('a', 'i'), maparg('a', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=hebrew_utf-8
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("A" . ' jtr bd' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('a', 'i'), maparg('a', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=arabic
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("i" . 'gzaXe WB' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('q', 'i'), maparg('q', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=arabic
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("i\<C-^>x\<C-^>" . 'rR dwIi' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('q', 'i'), maparg('q', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=arabic
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("i" . 'uiqp' . "\<CR>" . 'pqiu' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('q', 'i'), maparg('q', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=arabic
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("/" . 'e  DdwWV' . "\<Esc>", 'xt')
call add(g:r, [@/, histget('/')])
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('q', 'i'), maparg('q', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=arabic
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("A" . 'ykgKljABQH rG' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('q', 'i'), maparg('q', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=arabic_utf-8
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("i" . ' WyuniVG' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('q', 'i'), maparg('q', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=arabic_utf-8
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("i\<C-^>x\<C-^>" . 'MfxVpLlF sf i' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('q', 'i'), maparg('q', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=arabic_utf-8
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("i" . 'dLTosUNY ' . "\<CR>" . ' YNUsoTLd' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('q', 'i'), maparg('q', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=arabic_utf-8
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("/" . 'nTELz uKt' . "\<Esc>", 'xt')
call add(g:r, [@/, histget('/')])
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('q', 'i'), maparg('q', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=arabic_utf-8
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("A" . 'xguGmna' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('q', 'i'), maparg('q', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=dvorak
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("i" . 'e  tbTMlqr' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('q', 'i'), maparg('q', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=dvorak
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("i\<C-^>x\<C-^>" . 'vZo b' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('q', 'i'), maparg('q', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=dvorak
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("i" . 'jBPhMSSmvO ' . "\<CR>" . ' OvmSSMhPBj' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('q', 'i'), maparg('q', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=dvorak
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("/" . 'XCpd PIV' . "\<Esc>", 'xt')
call add(g:r, [@/, histget('/')])
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('q', 'i'), maparg('q', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=dvorak
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("A" . ' e PLc ITYZZ' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('q', 'i'), maparg('q', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=german-qwertz
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("i" . 'YYYzY' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('y', 'i'), maparg('y', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=german-qwertz
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("i\<C-^>x\<C-^>" . 'z Yz ZZy yZy' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('y', 'i'), maparg('y', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=german-qwertz
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("i" . 'zY y YzyzZZy' . "\<CR>" . 'yZZzyzY y Yz' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('y', 'i'), maparg('y', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=german-qwertz
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("/" . '   Yy yz' . "\<Esc>", 'xt')
call add(g:r, [@/, histget('/')])
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('y', 'i'), maparg('y', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=german-qwertz
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("A" . 'yZy yYY ZZ' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('y', 'i'), maparg('y', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=bulgarian-phonetic
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("i" . 'h V Iu' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('A', 'i'), maparg('A', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=bulgarian-phonetic
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("i\<C-^>x\<C-^>" . 'WVIkliWw ky' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('A', 'i'), maparg('A', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=bulgarian-phonetic
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("i" . 'bPPlzwklDP' . "\<CR>" . 'PDlkwzlPPb' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('A', 'i'), maparg('A', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=bulgarian-phonetic
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("/" . 'pBIBN AnbOok' . "\<Esc>", 'xt')
call add(g:r, [@/, histget('/')])
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('A', 'i'), maparg('A', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=bulgarian-phonetic
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("A" . 'Hff   q UhHjF' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('A', 'i'), maparg('A', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=ukrainian-jcuken
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("i" . 'tkzsz' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('F', 'i'), maparg('F', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=ukrainian-jcuken
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("i\<C-^>x\<C-^>" . 'OesOlV' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('F', 'i'), maparg('F', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=ukrainian-jcuken
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("i" . 'JaJ f vsS' . "\<CR>" . 'Ssv f JaJ' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('F', 'i'), maparg('F', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=ukrainian-jcuken
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("/" . 'dgfF ltCbMT' . "\<Esc>", 'xt')
call add(g:r, [@/, histget('/')])
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('F', 'i'), maparg('F', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=ukrainian-jcuken
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("A" . 'OGdkpZtro' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('F', 'i'), maparg('F', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=polish-slash_utf-8
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("i" . 'ftbgbua' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('a', 'i'), maparg('a', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=polish-slash_utf-8
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("i\<C-^>x\<C-^>" . 'jewaglfxgs' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('a', 'i'), maparg('a', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=polish-slash_utf-8
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("i" . 'geqc   kuch' . "\<CR>" . 'hcuk   cqeg' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('a', 'i'), maparg('a', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=polish-slash_utf-8
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("/" . 'pxq zulfsqljl' . "\<Esc>", 'xt')
call add(g:r, [@/, histget('/')])
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('a', 'i'), maparg('a', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=polish-slash_utf-8
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("A" . ' zrlibrruna' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('a', 'i'), maparg('a', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=turkish-q
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("i" . 'œiœii' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('i', 'i'), maparg('i', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=turkish-q
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("i\<C-^>x\<C-^>" . 'œi  ª' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('i', 'i'), maparg('i', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=turkish-q
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("i" . 'ªœœºiiºœª' . "\<CR>" . 'ªœºiiºœœª' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('i', 'i'), maparg('i', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=turkish-q
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("/" . 'º  º  œœ œ i' . "\<Esc>", 'xt')
call add(g:r, [@/, histget('/')])
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('i', 'i'), maparg('i', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=turkish-q
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("A" . ' iªœ' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('i', 'i'), maparg('i', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=persian
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("i" . 's bbqyxeokx   ' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('a', 'i'), maparg('a', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=persian
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("i\<C-^>x\<C-^>" . ' mmpe w eegxr' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('a', 'i'), maparg('a', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=persian
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("i" . 'cmrigfw pknnh' . "\<CR>" . 'hnnkp wfgirmc' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('a', 'i'), maparg('a', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=persian
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("/" . 'o imsk r' . "\<Esc>", 'xt')
call add(g:r, [@/, histget('/')])
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('a', 'i'), maparg('a', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=persian
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("A" . 'gvm e  op o' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('a', 'i'), maparg('a', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=kana
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("i" . 'nOnOoAnoN' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('a', 'i'), maparg('a', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=kana
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("i\<C-^>x\<C-^>" . 'In   eAE' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('a', 'i'), maparg('a', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=kana
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("i" . 'UOInI' . "\<CR>" . 'InIOU' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('a', 'i'), maparg('a', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=kana
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("/" . 'eoAa  e' . "\<Esc>", 'xt')
call add(g:r, [@/, histget('/')])
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('a', 'i'), maparg('a', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=kana
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("A" . 'ooaNiOoUinu Ie' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('a', 'i'), maparg('a', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=pinyin
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("i" . 'k zkleoaun ' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('a', 'i'), maparg('a', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=pinyin
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("i\<C-^>x\<C-^>" . 'oqx fykdfnr' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('a', 'i'), maparg('a', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=pinyin
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("i" . ' oxkoucgb hm' . "\<CR>" . 'mh bgcuokxo ' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('a', 'i'), maparg('a', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=pinyin
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("/" . 'olps' . "\<Esc>", 'xt')
call add(g:r, [@/, histget('/')])
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('a', 'i'), maparg('a', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=pinyin
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("A" . 'fmhaqytdfqx' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('a', 'i'), maparg('a', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=czech_utf-8
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("i" . 'jwga z' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('a', 'i'), maparg('a', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=czech_utf-8
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("i\<C-^>x\<C-^>" . 'tok kaooy ' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('a', 'i'), maparg('a', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=czech_utf-8
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("i" . 'k h iprjkidou' . "\<CR>" . 'uodikjrpi h k' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('a', 'i'), maparg('a', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=czech_utf-8
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("/" . 'ufxfew wftr ' . "\<Esc>", 'xt')
call add(g:r, [@/, histget('/')])
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('a', 'i'), maparg('a', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=czech_utf-8
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("A" . 't yrq wdev ' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('a', 'i'), maparg('a', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=magyar_utf-8
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("i" . 'tn  nrevr  qil' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('a', 'i'), maparg('a', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=magyar_utf-8
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("i\<C-^>x\<C-^>" . 'g pute' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('a', 'i'), maparg('a', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=magyar_utf-8
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("i" . 'mkzvon' . "\<CR>" . 'novzkm' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('a', 'i'), maparg('a', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=magyar_utf-8
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("/" . 'bcgqy' . "\<Esc>", 'xt')
call add(g:r, [@/, histget('/')])
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('a', 'i'), maparg('a', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=magyar_utf-8
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("A" . ' s rwdw' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('a', 'i'), maparg('a', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=serbian_utf-8
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("i" . ' YYP TXa' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('Q', 'i'), maparg('Q', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=serbian_utf-8
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("i\<C-^>x\<C-^>" . 'xm muPcD nda' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('Q', 'i'), maparg('Q', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=serbian_utf-8
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("i" . 'DAaUW  BhggO' . "\<CR>" . 'OgghB  WUaAD' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('Q', 'i'), maparg('Q', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=serbian_utf-8
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("/" . 'K Y I' . "\<Esc>", 'xt')
call add(g:r, [@/, histget('/')])
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('Q', 'i'), maparg('Q', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=serbian_utf-8
call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])
call feedkeys("A" . 'ASJbDsFjg' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
call add(g:r, getline(1, '$'))
call add(g:r, [&iminsert, &imsearch, maparg('Q', 'i'), maparg('Q', 'l'), len(split(execute('lmap'), "\n"))])
set kmp=
call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), "\n"))])
echo g:r
"---
set kmp=nonexistentxyz
echo &kmp &iminsert
set kmp=bad/name
echo &kmp
set kmp=russian-jcuken
echo &kmp &iminsert &imsearch
set kmp=nonexistentxyz
echo &kmp &iminsert
setlocal kmp=
echo &kmp &iminsert &imsearch
set kmp&
echo &kmp
set imsearch=0 kmp=greek_utf-8
echo &iminsert &imsearch
set kmp=
echo &iminsert &imsearch
"---
echo execute('loadkeymap')
silent! loadkeymap
echo v:errmsg
"---
let g:lines = ['"a comment', '', 'a  x', 'b\ty  "after', 'cc  yy', 'e   z   w']
call writefile(['let b:keymap_name = "mine"', 'loadkeymap'] + g:lines, 'mine.vim')
call mkdir('keymap', 'p')
call rename('mine.vim', 'keymap/mine.vim')
set rtp=.
set kmp=mine
echo &kmp get(b:, 'keymap_name', '-') &iminsert
echo execute('lmap')
call feedkeys("iabcde\<Esc>", 'xt')
echo getline(1)
set kmp=
echo execute('lmap')
call delete('keymap', 'rf')
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
setglobal kmp=russian-jcuken
call add(g:r, [&kmp, &g:kmp, &iminsert, len(split(execute('lmap'), "\n")), get(b:, 'keymap_name', '-')])
enew
call add(g:r, [&kmp, &g:kmp, &iminsert, &imsearch, len(split(execute('lmap'), "\n")), get(b:, 'keymap_name', '-')])
call feedkeys("i" . 'BKSK' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
setglobal kmp=
enew
call add(g:r, [&kmp, &g:kmp, len(split(execute('lmap'), "\n")), exists('b:keymap_name')])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
setglobal kmp=russian-jcuken
call add(g:r, [&kmp, &g:kmp, &iminsert, len(split(execute('lmap'), "\n")), get(b:, 'keymap_name', '-')])
new
call add(g:r, [&kmp, &g:kmp, &iminsert, &imsearch, len(split(execute('lmap'), "\n")), get(b:, 'keymap_name', '-')])
call feedkeys("i" . 'BKSK' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
setglobal kmp=
enew
call add(g:r, [&kmp, &g:kmp, len(split(execute('lmap'), "\n")), exists('b:keymap_name')])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
setglobal kmp=russian-jcuken
call add(g:r, [&kmp, &g:kmp, &iminsert, len(split(execute('lmap'), "\n")), get(b:, 'keymap_name', '-')])
vnew
call add(g:r, [&kmp, &g:kmp, &iminsert, &imsearch, len(split(execute('lmap'), "\n")), get(b:, 'keymap_name', '-')])
call feedkeys("i" . 'BKSK' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
setglobal kmp=
enew
call add(g:r, [&kmp, &g:kmp, len(split(execute('lmap'), "\n")), exists('b:keymap_name')])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
setglobal kmp=russian-jcuken
call add(g:r, [&kmp, &g:kmp, &iminsert, len(split(execute('lmap'), "\n")), get(b:, 'keymap_name', '-')])
enew!
call add(g:r, [&kmp, &g:kmp, &iminsert, &imsearch, len(split(execute('lmap'), "\n")), get(b:, 'keymap_name', '-')])
call feedkeys("i" . 'BKSK' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
setglobal kmp=
enew
call add(g:r, [&kmp, &g:kmp, len(split(execute('lmap'), "\n")), exists('b:keymap_name')])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
setglobal kmp=greek_utf-8
call add(g:r, [&kmp, &g:kmp, &iminsert, len(split(execute('lmap'), "\n")), get(b:, 'keymap_name', '-')])
enew
call add(g:r, [&kmp, &g:kmp, &iminsert, &imsearch, len(split(execute('lmap'), "\n")), get(b:, 'keymap_name', '-')])
call feedkeys("i" . 'cKJ' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
setglobal kmp=
enew
call add(g:r, [&kmp, &g:kmp, len(split(execute('lmap'), "\n")), exists('b:keymap_name')])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
setglobal kmp=greek_utf-8
call add(g:r, [&kmp, &g:kmp, &iminsert, len(split(execute('lmap'), "\n")), get(b:, 'keymap_name', '-')])
new
call add(g:r, [&kmp, &g:kmp, &iminsert, &imsearch, len(split(execute('lmap'), "\n")), get(b:, 'keymap_name', '-')])
call feedkeys("i" . 'cKJ' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
setglobal kmp=
enew
call add(g:r, [&kmp, &g:kmp, len(split(execute('lmap'), "\n")), exists('b:keymap_name')])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
setglobal kmp=greek_utf-8
call add(g:r, [&kmp, &g:kmp, &iminsert, len(split(execute('lmap'), "\n")), get(b:, 'keymap_name', '-')])
vnew
call add(g:r, [&kmp, &g:kmp, &iminsert, &imsearch, len(split(execute('lmap'), "\n")), get(b:, 'keymap_name', '-')])
call feedkeys("i" . 'cKJ' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
setglobal kmp=
enew
call add(g:r, [&kmp, &g:kmp, len(split(execute('lmap'), "\n")), exists('b:keymap_name')])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
setglobal kmp=greek_utf-8
call add(g:r, [&kmp, &g:kmp, &iminsert, len(split(execute('lmap'), "\n")), get(b:, 'keymap_name', '-')])
enew!
call add(g:r, [&kmp, &g:kmp, &iminsert, &imsearch, len(split(execute('lmap'), "\n")), get(b:, 'keymap_name', '-')])
call feedkeys("i" . 'cKJ' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
setglobal kmp=
enew
call add(g:r, [&kmp, &g:kmp, len(split(execute('lmap'), "\n")), exists('b:keymap_name')])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
setglobal kmp=arabic
call add(g:r, [&kmp, &g:kmp, &iminsert, len(split(execute('lmap'), "\n")), get(b:, 'keymap_name', '-')])
enew
call add(g:r, [&kmp, &g:kmp, &iminsert, &imsearch, len(split(execute('lmap'), "\n")), get(b:, 'keymap_name', '-')])
call feedkeys("i" . 'cVm' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
setglobal kmp=
enew
call add(g:r, [&kmp, &g:kmp, len(split(execute('lmap'), "\n")), exists('b:keymap_name')])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
setglobal kmp=arabic
call add(g:r, [&kmp, &g:kmp, &iminsert, len(split(execute('lmap'), "\n")), get(b:, 'keymap_name', '-')])
new
call add(g:r, [&kmp, &g:kmp, &iminsert, &imsearch, len(split(execute('lmap'), "\n")), get(b:, 'keymap_name', '-')])
call feedkeys("i" . 'cVm' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
setglobal kmp=
enew
call add(g:r, [&kmp, &g:kmp, len(split(execute('lmap'), "\n")), exists('b:keymap_name')])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
setglobal kmp=arabic
call add(g:r, [&kmp, &g:kmp, &iminsert, len(split(execute('lmap'), "\n")), get(b:, 'keymap_name', '-')])
vnew
call add(g:r, [&kmp, &g:kmp, &iminsert, &imsearch, len(split(execute('lmap'), "\n")), get(b:, 'keymap_name', '-')])
call feedkeys("i" . 'cVm' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
setglobal kmp=
enew
call add(g:r, [&kmp, &g:kmp, len(split(execute('lmap'), "\n")), exists('b:keymap_name')])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
setglobal kmp=arabic
call add(g:r, [&kmp, &g:kmp, &iminsert, len(split(execute('lmap'), "\n")), get(b:, 'keymap_name', '-')])
enew!
call add(g:r, [&kmp, &g:kmp, &iminsert, &imsearch, len(split(execute('lmap'), "\n")), get(b:, 'keymap_name', '-')])
call feedkeys("i" . 'cVm' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
setglobal kmp=
enew
call add(g:r, [&kmp, &g:kmp, len(split(execute('lmap'), "\n")), exists('b:keymap_name')])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
setglobal kmp=dvorak
call add(g:r, [&kmp, &g:kmp, &iminsert, len(split(execute('lmap'), "\n")), get(b:, 'keymap_name', '-')])
enew
call add(g:r, [&kmp, &g:kmp, &iminsert, &imsearch, len(split(execute('lmap'), "\n")), get(b:, 'keymap_name', '-')])
call feedkeys("i" . 'uai' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
setglobal kmp=
enew
call add(g:r, [&kmp, &g:kmp, len(split(execute('lmap'), "\n")), exists('b:keymap_name')])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
setglobal kmp=dvorak
call add(g:r, [&kmp, &g:kmp, &iminsert, len(split(execute('lmap'), "\n")), get(b:, 'keymap_name', '-')])
new
call add(g:r, [&kmp, &g:kmp, &iminsert, &imsearch, len(split(execute('lmap'), "\n")), get(b:, 'keymap_name', '-')])
call feedkeys("i" . 'uai' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
setglobal kmp=
enew
call add(g:r, [&kmp, &g:kmp, len(split(execute('lmap'), "\n")), exists('b:keymap_name')])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
setglobal kmp=dvorak
call add(g:r, [&kmp, &g:kmp, &iminsert, len(split(execute('lmap'), "\n")), get(b:, 'keymap_name', '-')])
vnew
call add(g:r, [&kmp, &g:kmp, &iminsert, &imsearch, len(split(execute('lmap'), "\n")), get(b:, 'keymap_name', '-')])
call feedkeys("i" . 'uai' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
setglobal kmp=
enew
call add(g:r, [&kmp, &g:kmp, len(split(execute('lmap'), "\n")), exists('b:keymap_name')])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
setglobal kmp=dvorak
call add(g:r, [&kmp, &g:kmp, &iminsert, len(split(execute('lmap'), "\n")), get(b:, 'keymap_name', '-')])
enew!
call add(g:r, [&kmp, &g:kmp, &iminsert, &imsearch, len(split(execute('lmap'), "\n")), get(b:, 'keymap_name', '-')])
call feedkeys("i" . 'uai' . "\<Esc>", 'xt')
call add(g:r, getline(1, '$'))
setglobal kmp=
enew
call add(g:r, [&kmp, &g:kmp, len(split(execute('lmap'), "\n")), exists('b:keymap_name')])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=russian-jcuken
call setline(1, ['KcYMCb'])
normal! 0
call feedkeys("$fW\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=russian-jcuken
call setline(1, ['TzmG DkH'])
normal! 0
call feedkeys("3lfc,\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=russian-jcuken
call setline(1, ['UWLASKpFFWgاmd'])
normal! 0
call feedkeys("lfH;\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=russian-jcuken
call setline(1, ['JraPUb'])
normal! 0
call feedkeys("ltK\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=russian-jcuken
call setline(1, ['hاBgrWqpJJ reuاD'])
normal! 0
call feedkeys("$dtj\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=russian-jcuken
call setline(1, ['xDxKلqاMbxRg'])
normal! 0
call feedkeys("$fZ\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=russian-jcuken
call setline(1, ['l fxJnrиv xPEWDd'])
normal! 0
call feedkeys("$cfxX\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=russian-jcuken
call setline(1, ['uDelgSXPx'])
normal! 0
call feedkeys("l3fa\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=russian-jcuken
call setline(1, ['UtttqX'])
normal! 0
call feedkeys("lfS;\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=russian-jcuken
call setline(1, ['nиGuKeUlSck'])
normal! 0
call feedkeys("$2rR\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=russian-jcuken
call setline(1, ['للTRrAcAQ'])
normal! 0
call feedkeys("lvfb\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=russian-jcuken
call setline(1, ['hHiQzgcf'])
normal! 0
call feedkeys("3fy\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=greek_utf-8
call setline(1, ['BIrMxاlgct'])
normal! 0
call feedkeys("3ltF\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=greek_utf-8
call setline(1, ['tqgdTRUd'])
normal! 0
call feedkeys("3lyfc\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=greek_utf-8
call setline(1, ['QbTiPmVFhMwUnP'])
normal! 0
call feedkeys("lrv\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=greek_utf-8
call setline(1, ['KyJtnuJVehIv'])
normal! 0
call feedkeys("cfxk\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=greek_utf-8
call setline(1, ['xnjCRhtZskT'])
normal! 0
call feedkeys("$3fG\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=greek_utf-8
call setline(1, ['xuTاAلиX'])
normal! 0
call feedkeys("3lFK\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=greek_utf-8
call setline(1, ['DuZghZkWlUQbmbE'])
normal! 0
call feedkeys("$3fK\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=greek_utf-8
call setline(1, ['ZcBdpUuEBFuvz'])
normal! 0
call feedkeys("$tR\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=greek_utf-8
call setline(1, ['ohusKUqZU kSlYQD'])
normal! 0
call feedkeys("$vfU\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=greek_utf-8
call setline(1, ['اYuvPf'])
normal! 0
call feedkeys("3lfe,\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=greek_utf-8
call setline(1, ['sWILiAoU'])
normal! 0
call feedkeys("lrd\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=greek_utf-8
call setline(1, ['pebXgMjHmaиwSqاs'])
normal! 0
call feedkeys("3lcfxL\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=arabic
call setline(1, ['tmHZtyGvR'])
normal! 0
call feedkeys("$re\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=arabic
call setline(1, ['WQItCfHNoNلWWtk'])
normal! 0
call feedkeys("3lTi\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=arabic
call setline(1, ['HBhiuGHUxoVjCQ'])
normal! 0
call feedkeys("3lyfs\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=arabic
call setline(1, ['mBriFejApfiD'])
normal! 0
call feedkeys("2rc\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=arabic
call setline(1, ['KPmVrRMQD'])
normal! 0
call feedkeys("lvfr\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=arabic
call setline(1, ['иnLEDlXWXbBRo'])
normal! 0
call feedkeys("$vfK\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=arabic
call setline(1, ['uxxfpGbJl'])
normal! 0
call feedkeys("lFz\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=arabic
call setline(1, ['QXCwrmUOzVTTrS'])
normal! 0
call feedkeys("l3fu\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=arabic
call setline(1, ['XYVSxajqSxwgTzeT'])
normal! 0
call feedkeys("lTU\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=arabic
call setline(1, ['mIRWptYucq t'])
normal! 0
call feedkeys("ru\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=arabic
call setline(1, ['ToDgLQll'])
normal! 0
call feedkeys("3lFx\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=arabic
call setline(1, ['InJKMHh'])
normal! 0
call feedkeys("lff,\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=dvorak
call setline(1, ['CMAgIIXPdBVNCbU'])
normal! 0
call feedkeys("$fa;\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=dvorak
call setline(1, ['ElNWorQلtIWلhwx'])
normal! 0
call feedkeys("$dtU\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=dvorak
call setline(1, ['GuSPbلOQRhtQuo'])
normal! 0
call feedkeys("ltu\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=dvorak
call setline(1, ['qNMxxSDFCjgN'])
normal! 0
call feedkeys("3ldtz\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=dvorak
call setline(1, ['cWиikUbuNvGcDydD'])
normal! 0
call feedkeys("3lfX\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=dvorak
call setline(1, ['BhkLk Tlt'])
normal! 0
call feedkeys("lFJ\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=dvorak
call setline(1, ['iKHиnftDl'])
normal! 0
call feedkeys("l2rb\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=dvorak
call setline(1, ['YiاTeSz'])
normal! 0
call feedkeys("lvfL\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=dvorak
call setline(1, ['wXuARQnSKqL'])
normal! 0
call feedkeys("ldfy\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=dvorak
call setline(1, ['AvnPywBP'])
normal! 0
call feedkeys("vrN\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=dvorak
call setline(1, ['LemCpt'])
normal! 0
call feedkeys("lcfxp\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=dvorak
call setline(1, ['qoFznnjuQYmn'])
normal! 0
call feedkeys("3lyfw\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=hebrew_utf-8
call setline(1, ['cDgbgxuиDjxUEdkE'])
normal! 0
call feedkeys("lfg,\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=hebrew_utf-8
call setline(1, ['Digиthn '])
normal! 0
call feedkeys("3ldts\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=hebrew_utf-8
call setline(1, ['xUEwUjzbgpysn'])
normal! 0
call feedkeys("3lyfg\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=hebrew_utf-8
call setline(1, ['fnиmqDل zpkylلc'])
normal! 0
call feedkeys("$yfy\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=hebrew_utf-8
call setline(1, ['qorbd tاzxj'])
normal! 0
call feedkeys("rm\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=hebrew_utf-8
call setline(1, ['mxexgweof'])
normal! 0
call feedkeys("ldfk\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=hebrew_utf-8
call setline(1, ['msUfrtxljpdj'])
normal! 0
call feedkeys("lfg;\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=hebrew_utf-8
call setline(1, ['mUbvnnsUjs'])
normal! 0
call feedkeys("yfu\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=hebrew_utf-8
call setline(1, ['rvgesvnyc'])
normal! 0
call feedkeys("lyfb\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=hebrew_utf-8
call setline(1, ['kaqomrnиprwsDmиل'])
normal! 0
call feedkeys("lFs\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=hebrew_utf-8
call setline(1, ['suvxلxoodaEve'])
normal! 0
call feedkeys("lcfxy\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
let g:r = []
set nonu
set kmp=hebrew_utf-8
call setline(1, ['gpln l'])
normal! 0
call feedkeys("$vfU\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @"])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
set nonu noru nosc
let g:r = []
call setline(1, ['abc def', 'xyz'])
set arab
call add(g:r, [&arab, &rl, &arshape, &deco, &kmp, &iminsert, &imsearch])
set noarab
call add(g:r, [&arab, &rl, &arshape, &deco, &kmp, &iminsert, &imsearch])
set tbidi
set arab
call add(g:r, [&arab, &rl, &arshape, &deco, &kmp, &iminsert, &imsearch])
set notbidi noarab
set arab
call add(g:r, [&arab, &rl, &arshape, &deco, &kmp])
echo g:r
"---
function! Mode() abort
  redraw
  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')
endfunction
set nonu noru nosc
let g:r = []
call setline(1, ['abc def', 'xyz'])
set noarab
call add(g:r, [&arab, &rl, &arshape, &deco, &kmp, &iminsert, &imsearch])
set noarab
call add(g:r, [&arab, &rl, &arshape, &deco, &kmp, &iminsert, &imsearch])
set tbidi
set arab
call add(g:r, [&arab, &rl, &arshape, &deco, &kmp, &iminsert, &imsearch])
set notbidi noarab
set arab
call add(g:r, [&arab, &rl, &arshape, &deco, &kmp])
echo g:r
