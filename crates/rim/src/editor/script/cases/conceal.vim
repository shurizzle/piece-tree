set nonu noru nosc
set cole=1
set cocu=nv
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
call setline(1, ['chfchjccfahi', '日 zzz', 'kappa'])
call matchadd('Conceal', 'bb*', 10, -1, {'conceal': '+'})
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=nv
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
call setline(1, ['alpha		'])
vsplit
vertical resize 12
call matchaddpos('Conceal', [[1, 3, 3]], -1, -1, {'conceal': '+'})
call matchadd('Conceal', 'a[a-z]', 5, -1, {'conceal': '+'})
call matchadd('Conceal', '[aeiou]', 10, -1, {'conceal': 'X'})
call matchadd('Search', 'a[a-z]', 5)
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=n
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
call setline(1, ['ecibgiddaifgajeghicffiddc', 'efagaddhjbca', 'iota '])
vsplit
vertical resize 40
call matchadd('Conceal', 'a[a-z]', 0, -1, {'conceal': ''})
call matchaddpos('Conceal', [[2, 1, 1]], 10, -1, {'conceal': ''})
call matchadd('Conceal', '\t', 10, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(2, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=nvic
set ts=8
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['jibfajcdcgfb', 'gamma	gamma		alpha beta beta '])
vsplit
vertical resize 12
call matchadd('Conceal', '[ \t][ \t]', 0, -1, {'conceal': 'X'})
call matchadd('Conceal', '日', -1, -1, {'conceal': '日'})
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=nv
set cul
set ts=4
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bjbbabijeecdgddgbcedjfibf', 'gbhceggjcijgfbfhdchbdihbi', '日zzz	日日 	x yy yyyy yyxxyy', 'delta	beta		gamma	alpha		'])
vsplit
vertical resize 20
call matchadd('Conceal', '\d\d', -1, -1, {'conceal': '+'})
call matchaddpos('Conceal', [[1, 3, 2]], 0, -1, {'conceal': '·'})
call matchaddpos('Conceal', [[1, 8, 4]], 5, -1, {'conceal': 'X'})
call matchadd('Search', 'a[a-z]', 5)
let g:r = []
normal! gg0
call cursor(4, 12)
call add(g:r, Where())
call cursor(3, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=n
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
call setline(1, ['zzz 日x日日zzzx'])
call matchadd('Conceal', 'alpha', 10, -1, {'conceal': '·'})
call matchadd('Search', '[aeiou]', 5)
let g:r = []
normal! gg0
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=n
set lcs=conceal:·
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
call setline(1, ['eefjfcfhafdjhfgiaibgahgdc', 'alpha delta	gamma	delta gamma	', 'ajhieeiaeafi'])
vsplit
vertical resize 20
call matchadd('Conceal', '.', 5, -1, {'conceal': ''})
call matchadd('Conceal', '[ \t][ \t]', 5, -1, {'conceal': 'ab'})
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
call cursor(2, 30)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=
set lcs=conceal:·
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
call setline(1, ['alpha beta delta		beta alpha	', 'ghccahcgjbjfccbbefgeecjidhhbeifeajdeedfchdedi'])
vsplit
vertical resize 40
call matchadd('Conceal', 'alpha', 10, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=n
set nowrap
set cul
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
call setline(1, ['a日bca', 'é日é日日本a語😀語語é本bcé日語😀語abc本語'])
vsplit
vertical resize 12
call matchadd('Conceal', '.', 10, -1, {'conceal': '+'})
call matchadd('Search', '.', 20)
let g:r = []
normal! gg0
call cursor(2, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=n
set lcs=conceal:·
set nowrap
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
call setline(1, ['fahbedbhbhjddddejbjhhjjbccajceagijfafdfgcjfca', 'eebbdggeacej', 'dabhajjbebadhdbbfffecafgg', '	x日 日'])
vsplit
vertical resize 12
call matchadd('Conceal', 'gamma [a-z]', 10, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=n
set nowrap
set sbr=+
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zzzzzzyyx		 ', 'xxyy	', 'jccbg'])
call matchadd('Conceal', '[ \t][ \t]', 10, -1, {'conceal': 'ab'})
call matchadd('Conceal', '[a-d]*e', 0, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(3, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=n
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
call setline(1, ['fddhcejjbhee'])
call matchadd('Conceal', '日', 10, -1, {'conceal': '+'})
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=nv
set sbr=↪ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta gamma	alpha	alpha beta	gamma	beta gamma ', 'jagfieiegbaajbgdbcfbgicdh', 'beta	alpha		gamma	gamma delta '])
call matchadd('Conceal', '\t', -1, -1, {'conceal': '日'})
let g:r = []
normal! gg0
call cursor(3, 2)
call add(g:r, Where())
call cursor(3, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=
set nu
set ts=4
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta	beta	alpha	alpha		alpha	beta	alpha gamma ', 'fbejbhabdfgadgfdicjegcjgh', '			xxxzzzx	zzz'])
call matchadd('Conceal', '[ \t]', 10, -1, {'conceal': 'ab'})
call matchadd('Conceal', '[ \t][ \t]', 5, -1, {'conceal': '日'})
call matchadd('Conceal', '日', 5, -1, {'conceal': 'ab'})
let g:r = []
normal! gg0
call cursor(3, 5)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(2, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=nv
set nu
set list
set ts=3
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['本bca語😀語😀日語語é語語😀語ébc😀語日😀bcéé本bc😀語本bc本ébc😀😀é😀語本'])
vsplit
vertical resize 12
call matchaddpos('Conceal', [[1, 17, 7]], 0, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=
set list
set ts=3
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gegdjdhjcccdhjghebcjhaigidcbffaaegeihibcgehcg'])
call matchadd('Conceal', '\t', 10, -1, {'conceal': 'X'})
call matchadd('Conceal', 'xx', 5, -1, {'conceal': 'X'})
call matchaddpos('Conceal', [[1, 8, 4]], 0, -1, {'conceal': 'ab'})
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=
set cul
set sbr=↪ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['hjaehfcihicjahjccbgiejbcg', 'bcbcxéxxxaxxaxxaxéxaxxbcbcéxbcxxxxaxxbcxxbcxx'])
vsplit
vertical resize 20
call matchadd('Conceal', 'xx', 5, -1, {'conceal': '日'})
call matchadd('Search', 'a[a-z]', 5)
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
call cursor(2, 5)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=nvic
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['mu lambda et', 'zzzx	xx 	 yy  zzzzzzzzzxzzz', 'ahifajdbecjd'])
call matchaddpos('Conceal', [[1, 6, 3]], 10, -1, {'conceal': '日'})
call matchadd('Conceal', 'alpha', 10, -1, {'conceal': '+'})
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
call cursor(2, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=
set lcs=conceal:~
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['eta eta lambda kappa eta '])
vsplit
vertical resize 12
call matchaddpos('Conceal', [[1, 7, 4]], 5, -1, {'conceal': 'X'})
call matchadd('Conceal', 'xx', 5, -1, {'conceal': 'ab'})
call matchaddpos('Conceal', [[1, 1, 2]], 10, -1, {'conceal': 'X'})
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=
set nowrap
set ts=2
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
call setline(1, ['本語abc'])
call matchadd('Conceal', '[a-d]*e', 5, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=n
set lcs=conceal:~
set ts=4
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ejcfgaffifeaicjahijbgdccd'])
call matchadd('Conceal', 'bb*', 5, -1, {'conceal': '+'})
call matchadd('Conceal', '[ \t][ \t]', -1, -1, {'conceal': ''})
call matchadd('Search', '\t', 20)
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=
set lcs=conceal:~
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
call setline(1, ['gamma	gamma		beta	alpha gamma	'])
vsplit
vertical resize 12
call matchadd('Conceal', '.', 5, -1, {'conceal': '+'})
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=n
set ts=4
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['jcggfdbehbghijhaijgdfdehgicdajijdiicfegfdjaii', 'xxéxbcxxxxéaéaaxééaxéaxabc', 'zzzzzzyyzzz '])
vsplit
vertical resize 20
call matchadd('Conceal', 'e[a-z]', 10, -1, {'conceal': '日'})
call matchaddpos('Conceal', [[3, 3, 1]], 5, -1, {'conceal': ''})
call matchadd('Conceal', '.', 10, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ebabbdcfdjifahdaebgahgdchgacffifgbgcijehhbfda', '日😀😀ébc本本abcé語a日本a日日語😀😀語bc本a語本😀本😀日a日é語aé本a語ébc', 'jgbji', 'delta		'])
vsplit
vertical resize 20
call matchaddpos('Conceal', [[3, 1, 1]], 10, -1, {'conceal': ''})
call matchadd('Conceal', '\t', 0, -1, {'conceal': 'ab'})
let g:r = []
normal! gg0
call cursor(4, 44)
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
call cursor(4, 30)
call add(g:r, Where())
call cursor(3, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=n
set lcs=conceal:~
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
call setline(1, ['ébc😀語語a😀日日😀日a日語本😀本aaa😀日ébc'])
vsplit
vertical resize 40
call matchaddpos('Conceal', [[1, 3, 2]], 5, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=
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
call setline(1, ['gamma	', 'kappa gamma ', 'zzz		', 'jefgahajhbgfbhecddhiajeeigfabecdejiddhbjfchci'])
vsplit
vertical resize 40
call matchadd('Conceal', '.', 10, -1, {'conceal': 'X'})
call matchadd('Conceal', 'ab', 5, -1, {'conceal': ''})
call matchadd('Search', '\d\d', 20)
let g:r = []
normal! gg0
call cursor(4, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=nv
set list
set ts=2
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
call setline(1, ['theta zeta b'])
vsplit
vertical resize 12
call matchadd('Conceal', '[ \t][ \t]', -1, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=
set list
set bri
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
call setline(1, ['hebdgicehhejdchbjddhcadab'])
vsplit
vertical resize 40
call matchadd('Conceal', '[aeiou]', -1, -1, {'conceal': '+'})
call matchadd('Search', '[ \t]', 20)
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=nv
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
call setline(1, ['gamma', 'xxxyyxx	yyyyzzzzzz	yyxxxyy	yy	xyyxx		zzzxzzzyy', 'aééabcaxaxxxbcxxxxxaxxéxxxxaaxabcxxxxxxxxabca'])
vsplit
vertical resize 12
call matchadd('Conceal', '[ \t]', 5, -1, {'conceal': '日'})
call matchadd('Conceal', '日', -1, -1, {'conceal': '+'})
call matchadd('Conceal', 'bb*', 10, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(3, 5)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=nv
set ts=3
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zeta lambda gamma theta g', 'mu io', 'ciaigddjjjac'])
call matchadd('Conceal', 'gamma [a-z]', -1, -1, {'conceal': '日'})
call matchadd('Conceal', 'xx', 5, -1, {'conceal': '·'})
call matchadd('Conceal', 'a[a-z]', 5, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=nv
set lcs=conceal:~
set bri
set sbr=+
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['fbdfc'])
call matchaddpos('Conceal', [[1, 4, 2]], 10, -1, {'conceal': 'X'})
call matchadd('Conceal', '[ \t]', -1, -1, {'conceal': 'X'})
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=n
set nowrap
set ts=8
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['agjif'])
vsplit
vertical resize 12
call matchadd('Conceal', 'bb*', 10, -1, {'conceal': '·'})
call matchadd('Conceal', 'gamma [a-z]', 10, -1, {'conceal': ''})
call matchadd('Conceal', 'ab', 10, -1, {'conceal': 'ab'})
call matchadd('Search', '[ \t]', 5)
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=n
set nowrap
set nu
set ts=8
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['djedbgajcjbdefjfbhacadaid', 'gedjaaghgggfcbhfciejejfaijagcijiiegffiffjhajc', 'x  	zzzxyy 日xyy日zzz日x yyyy日zzz	日yyx	日yy		xyy	', 'a語bcbc'])
call matchadd('Conceal', '[aeiou]', -1, -1, {'conceal': '+'})
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(4, 5)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=nvic
set lcs=conceal:~
set cul
set list
set sbr=↪ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha		gamma	delta delta	', 'delta	beta		gamma	gamma delta beta	beta	gamma		', 'cccbfcfchebaibebfgbcjfbfc', 'caibcgcjjdhchgbgiechfgdjgehiehgbgcjjihbdgfcbg'])
vsplit
vertical resize 20
call matchaddpos('Conceal', [[1, 6, 1]], 5, -1, {'conceal': '+'})
call matchaddpos('Conceal', [[2, 3, 2]], 0, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(3, 30)
call add(g:r, Where())
call cursor(2, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=nvic
set cul
set ts=3
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta zeta lambda delta m'])
vsplit
vertical resize 20
call matchadd('Conceal', '[ \t][ \t]', 5, -1, {'conceal': 'X'})
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=
set sbr=↪ 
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
call setline(1, ['日	日日zzz', 'iaahiijjdghjdgabccjbdhjjfjfbcddfgjfjbdihiacbb', 'bcé日😀語日語éa本😀bca😀aa語😀é😀😀é日'])
call matchadd('Conceal', '日', 10, -1, {'conceal': 'X'})
call matchadd('Conceal', 'xx', 0, -1, {'conceal': ''})
call matchadd('Conceal', '.', -1, -1, {'conceal': ''})
call matchadd('Search', '.', 20)
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=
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
call setline(1, ['ibbaebigfdfjjaaejacfcdabg', 'xzzzyy日yyyyyyzzzxxx	xzzzyy', 'theta eta iota theta zeta kappa delta gamma a'])
call matchadd('Conceal', '\d\d', 5, -1, {'conceal': 'ab'})
call matchadd('Search', '[ \t]', 20)
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=nv
set ts=4
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma'])
vsplit
vertical resize 20
call matchadd('Conceal', '\t', 10, -1, {'conceal': 'X'})
call matchaddpos('Conceal', [[1, 2, 4]], 10, -1, {'conceal': '+'})
call matchadd('Conceal', 'alpha', 5, -1, {'conceal': '日'})
call matchadd('Search', 'a[a-z]', 20)
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=
set cul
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
call setline(1, ['gamma	delta	gamma	alpha	beta ', 'ffbegiicjfjbcdefgijbbgfdh'])
vsplit
vertical resize 40
call matchadd('Conceal', 'gamma [a-z]', -1, -1, {'conceal': '日'})
call matchadd('Conceal', 'bb*', 10, -1, {'conceal': ''})
call matchaddpos('Conceal', [[1, 7, 4]], 10, -1, {'conceal': 'ab'})
call matchadd('Search', 'alpha', 5)
let g:r = []
normal! gg0
call cursor(1, 44)
call add(g:r, Where())
call cursor(2, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=nvic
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
call setline(1, ['theta lambda alpha lambda', '日語a語bc本本日éa😀', '日日zzz'])
vsplit
vertical resize 20
call matchadd('Conceal', 'a[a-z]', 10, -1, {'conceal': '+'})
let g:r = []
normal! gg0
call cursor(3, 30)
call add(g:r, Where())
call cursor(2, 30)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call cursor(2, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=n
set lcs=conceal:#
set ts=4
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aaejjdciifee', 'gamma	delta	beta alpha	delta	delta	beta	beta ', '	xxx yyxyyxx', 'fbdab'])
call matchadd('Conceal', 'alpha', 10, -1, {'conceal': 'ab'})
call matchadd('Conceal', 'e[a-z]', 10, -1, {'conceal': '日'})
let g:r = []
normal! gg0
call cursor(2, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=
set lcs=conceal:·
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
call setline(1, ['ejbgiejaicih', 'bhcbjabegfegbgejhehgbcgge', 'feeeg', 'delta	alpha beta	delta		gamma		'])
vsplit
vertical resize 20
call matchadd('Conceal', 'ab', 10, -1, {'conceal': '日'})
call matchadd('Conceal', 'bb*', 5, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
call cursor(4, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=nvic
set bri
set sbr=↪ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['a日語bc😀😀本日bc語éé日bc本本bc語日a語'])
vsplit
vertical resize 20
call matchadd('Conceal', '[ \t]', -1, -1, {'conceal': 'X'})
call matchadd('Conceal', 'a[a-z]', 10, -1, {'conceal': ''})
call matchadd('Search', '[a-d]*e', 5)
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=n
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
call setline(1, ['bihac', 'alpha beta alpha		beta	beta ', 'xx日日yy'])
vsplit
vertical resize 12
call matchadd('Conceal', '日', 5, -1, {'conceal': ''})
call matchadd('Search', 'a[a-z]', 5)
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['igfadgdacbbh', 'gffjeaaccgideciaejfdbafid', 'é本bc日😀日日本日bc'])
vsplit
vertical resize 12
call matchadd('Conceal', '.', 0, -1, {'conceal': '+'})
call matchadd('Conceal', 'e[a-z]', 0, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call cursor(3, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=n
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
call setline(1, ['delta gamma	delta	gamma	beta		', ' 	 yy', 'aehfagcgjahjfdcjfdahhbceg', 'a😀語😀bc本日😀aa語'])
vsplit
vertical resize 12
call matchadd('Conceal', 'e[a-z]', 10, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(4, 1)
call add(g:r, Where())
call cursor(4, 30)
call add(g:r, Where())
call cursor(3, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=nvic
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
call setline(1, ['日日zzz	日xx日	yyyy	日zzzxx日xx'])
vsplit
vertical resize 40
call matchadd('Conceal', '[a-d]*e', 5, -1, {'conceal': ''})
call matchaddpos('Conceal', [[1, 1, 3]], 5, -1, {'conceal': 'X'})
call matchadd('Conceal', '[a-d]*e', 10, -1, {'conceal': '+'})
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=n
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
call setline(1, ['giabb'])
vsplit
vertical resize 40
call matchadd('Conceal', '.', 10, -1, {'conceal': 'X'})
call matchadd('Conceal', 'ab', -1, -1, {'conceal': 'ab'})
call matchaddpos('Conceal', [[1, 4, 2]], 0, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=nv
set nowrap
set cul
set list
set ts=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cjfefffgbihgdedbacaejhfchcffhcbijgdjabbfdgdgb', '日zzzx日yyyyzzzxx	yyyy日zzz	', ' 日日	日yyx   xx	日xzzz日  yy zzz x日yy日日yyyy  xxyy'])
call matchaddpos('Conceal', [[3, 13, 1]], 0, -1, {'conceal': '+'})
call matchadd('Conceal', 'ab', 5, -1, {'conceal': 'X'})
let g:r = []
normal! gg0
call cursor(3, 5)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=nvic
set nowrap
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
call setline(1, ['日zzz日'])
call matchadd('Conceal', '[aeiou]', 10, -1, {'conceal': ''})
call matchadd('Search', '[aeiou]', 20)
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=n
set nowrap
set list
set sbr=↪ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['icdfe', 'aefjcbiejfbhdabcjjfagbadafbdhgfddjfgdbabfaehd', '語本é本語ébc😀本😀語bc語本bcé日日aaéé'])
vsplit
vertical resize 40
call matchadd('Conceal', '[aeiou]', 10, -1, {'conceal': '+'})
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(2, 12)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call cursor(3, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=n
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
call setline(1, ['éé😀本a', 'mu eta kappa'])
vsplit
vertical resize 40
call matchadd('Conceal', '[aeiou]', 10, -1, {'conceal': ''})
call matchadd('Conceal', 'bb*', 10, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(2, 30)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=n
set cul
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
call setline(1, ['yy 日	', '	zzz x	 日yy日'])
vsplit
vertical resize 12
call matchadd('Conceal', 'gamma [a-z]', -1, -1, {'conceal': '+'})
call matchadd('Search', '[ \t]', 5)
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(2, 30)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=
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
call setline(1, [' 日  xyy	yy x', 'hejde'])
vsplit
vertical resize 40
call matchadd('Conceal', 'gamma [a-z]', -1, -1, {'conceal': '+'})
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=nvic
set nowrap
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
call setline(1, ['alpha	beta		', 'epsilon eta alpha iota theta lambda theta kap', 'alpha	'])
vsplit
vertical resize 12
call matchadd('Conceal', 'e[a-z]', 10, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=n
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
call setline(1, ['higcahhaejeehdjgebbdcijgb', 'gamma'])
vsplit
vertical resize 20
call matchadd('Conceal', 'gamma [a-z]', 10, -1, {'conceal': '日'})
let g:r = []
normal! gg0
call cursor(2, 30)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=n
set lcs=conceal:~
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
call setline(1, ['alpha	delta delta		beta		', 'yyyyx', 'zzz	x xyyyy 	 zzz	x	xx	zzzyy	zzzyyyyxx 	yy 	yy'])
call matchadd('Conceal', '[ \t][ \t]', 0, -1, {'conceal': '日'})
call matchadd('Conceal', '\d\d', 5, -1, {'conceal': 'ab'})
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call cursor(3, 30)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=nv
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
call setline(1, ['yyyyxx日zzzx	zzz	日	 xx  日zzz 	zzz	日yyzzz	日zzz日', 'zzz zzz yy日		日日	zzz日xzzzzzzzzzyyxx日zzz日	日 日 yy', 'gdcgghihcibhfcdidaejhaijcfhggacedecbiegejddca', 'beta	alpha gamma	delta delta		beta		delta delta '])
vsplit
vertical resize 12
call matchadd('Conceal', '\d\d', 10, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=nvic
set lcs=conceal:#
set nowrap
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
call setline(1, ['theta'])
call matchadd('Conceal', 'gamma [a-z]', -1, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=nv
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
call setline(1, ['theta iota theta iota bet', 'epsilon eta ', 'ddjajffigjijbdaehajbgjjbbbjafeiajdhfcghbejajg'])
vsplit
vertical resize 12
call matchaddpos('Conceal', [[1, 2, 4]], 0, -1, {'conceal': 'X'})
let g:r = []
normal! gg0
call cursor(1, 44)
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=n
set lcs=conceal:#
set bri
set ts=4
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['xxxzzzzzzxyyxyyyyxxx xyyxx 	yyyy xzzz 	yyxyyx', '	yy x'])
vsplit
vertical resize 20
call matchadd('Conceal', '\t', 10, -1, {'conceal': '日'})
call matchadd('Conceal', '[ \t]', -1, -1, {'conceal': '+'})
call matchadd('Conceal', 'bb*', 10, -1, {'conceal': 'ab'})
let g:r = []
normal! gg0
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=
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
call setline(1, ['jhcaf', 'dhgacbgjdiihichiebdfghiggcgffaddbjcieifdefaga', 'gcbgchfgehieeeefdfeddhfgd'])
vsplit
vertical resize 12
call matchadd('Conceal', '日', 0, -1, {'conceal': '+'})
let g:r = []
normal! gg0
call cursor(1, 44)
call add(g:r, Where())
call cursor(3, 30)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=
set lcs=conceal:·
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
call setline(1, ['gamma	alpha	alpha	beta delta ', 'ecgbd', ' x	yyx		yyzzz日 zzzyyyy zzzyyyyzzzx日x日	x日日日yy日'])
call matchadd('Conceal', '[aeiou]', 5, -1, {'conceal': ''})
call matchaddpos('Conceal', [[3, 6, 3]], 10, -1, {'conceal': 'ab'})
call matchadd('Conceal', '.', 5, -1, {'conceal': ''})
call matchadd('Search', 'ab', 5)
let g:r = []
normal! gg0
call cursor(3, 2)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=
set nowrap
set sbr=+
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['		日yy	yy 日日 日xzzzyyzzzx日zzz	日yyxyy yyyy日日yy		', '本é日本語😀bca日日本日本abc😀😀語😀é😀本a本日😀😀😀日bcabcbcbc😀bc本日'])
vsplit
vertical resize 12
call matchaddpos('Conceal', [[2, 21, 1]], 5, -1, {'conceal': 'ab'})
call matchadd('Conceal', '\d\d', 5, -1, {'conceal': ''})
call matchaddpos('Conceal', [[2, 15, 7]], -1, -1, {'conceal': 'ab'})
call matchadd('Search', '[aeiou]', 5)
let g:r = []
normal! gg0
call cursor(2, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=nvic
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zzzyy', 'theta', 'xxéxbcxbcéxbc'])
vsplit
vertical resize 20
call matchaddpos('Conceal', [[2, 4, 2]], 10, -1, {'conceal': '·'})
call matchadd('Conceal', 'bb*', 10, -1, {'conceal': 'ab'})
call matchadd('Conceal', '\t', 10, -1, {'conceal': '日'})
let g:r = []
normal! gg0
call cursor(2, 30)
call add(g:r, Where())
call cursor(2, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=n
set lcs=conceal:~
set ts=2
set sbr=+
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
call setline(1, ['gamma	delta delta		beta		', 'dbijdchdjghj'])
call matchadd('Conceal', '[ \t]', -1, -1, {'conceal': '日'})
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
call cursor(2, 30)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta	', 'gamma delta ', 'dfdbagabbegc', 'delta	beta	alpha	delta		alpha	'])
vsplit
vertical resize 12
call matchadd('Conceal', '[ \t][ \t]', 5, -1, {'conceal': 'X'})
call matchadd('Conceal', 'alpha', 10, -1, {'conceal': '日'})
call matchadd('Conceal', 'gamma [a-z]', 5, -1, {'conceal': '日'})
call matchadd('Search', '\t', 5)
let g:r = []
normal! gg0
call cursor(3, 2)
call add(g:r, Where())
call cursor(3, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=n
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
call setline(1, ['beta		'])
call matchadd('Conceal', 'ab', 5, -1, {'conceal': '·'})
call matchadd('Conceal', '.', 0, -1, {'conceal': '+'})
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=nv
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma mu beta lambda alph', 'alpha	', 'hcgcihbhfceeicdigedgjjbda'])
call matchadd('Conceal', '[a-d]*e', -1, -1, {'conceal': 'ab'})
let g:r = []
normal! gg0
call cursor(2, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=n
set lcs=conceal:#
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
call setline(1, [' 日日x   	yyzzz日日zzzzzzzzzzzz', 'zzz日x', 'delta alpha	alpha delta		gamma beta beta	gamma ', 'xyy  '])
vsplit
vertical resize 40
call matchadd('Conceal', '[a-d]*e', 0, -1, {'conceal': 'X'})
call matchadd('Search', 'xx', 5)
let g:r = []
normal! gg0
call cursor(3, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=n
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
call setline(1, ['delta	'])
vsplit
vertical resize 12
call matchadd('Conceal', '日', 0, -1, {'conceal': 'ab'})
call matchadd('Conceal', 'xx', 10, -1, {'conceal': 'X'})
call matchadd('Conceal', '.', 10, -1, {'conceal': '+'})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['fegfb', 'zzz 日yyzzz zzz', 'dcacbhejghdj', 'a本本a😀😀語本😀語bcé語a😀éaaébcbcbc'])
call matchadd('Conceal', '\d\d', 0, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
call cursor(3, 30)
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=nvic
set lcs=conceal:#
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
call setline(1, ['delta ', 'hehgfeiddedi', ' 		zzzyy		yy 日	 	zzz  	yy'])
call matchadd('Conceal', '[a-d]*e', 10, -1, {'conceal': 'X'})
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(3, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=nvic
set nowrap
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
call setline(1, ['mu lambda delta theta eps'])
vsplit
vertical resize 20
call matchaddpos('Conceal', [[1, 6, 4]], 5, -1, {'conceal': 'ab'})
call matchadd('Conceal', '\t', 0, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=n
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
call setline(1, ['theta mu iota kappa epsilon zeta gamma lambda', 'ébcbcébcxxxaxxbcxbcéaxxxbc'])
vsplit
vertical resize 12
call matchadd('Conceal', '[ \t]', -1, -1, {'conceal': '日'})
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=nvic
set lcs=conceal:~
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
call setline(1, ['日é語abcé日a日語bc語😀語a😀😀日ébcbc', '語語é語é語日a日日😀本é本日bc語本語語é日😀語', 'delta '])
call matchadd('Conceal', '[a-d]*e', -1, -1, {'conceal': 'X'})
call matchadd('Conceal', '\t', -1, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=nvic
set nu
set cul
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
call setline(1, ['alpha mu delta mu theta z', 'jadbf', 'eta lambda epsilon epsilon beta theta mu epsi'])
vsplit
vertical resize 12
call matchadd('Conceal', 'xx', 10, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=n
set lcs=conceal:#
set cul
set ts=4
set sbr=+
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bjagjbafdhfibdcbfifgeeaii'])
call matchadd('Conceal', 'gamma [a-z]', 5, -1, {'conceal': '+'})
call matchadd('Conceal', '[ \t]', 5, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=n
set cul
set ts=4
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['egddejjbdehhajbidijhcdgjbdedbfjccghhebjfjebjb'])
vsplit
vertical resize 12
call matchadd('Conceal', 'alpha', -1, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=
set lcs=conceal:·
set ts=4
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['éabcé日aaé日a日', 'gamma eta la', 'jbjjh'])
vsplit
vertical resize 12
call matchadd('Conceal', 'bb*', 5, -1, {'conceal': 'X'})
call matchadd('Conceal', '\d\d', 10, -1, {'conceal': '·'})
call matchadd('Search', '.', 5)
let g:r = []
normal! gg0
call cursor(1, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=
set lcs=conceal:·
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['yyzzz日日yy zzz  yyyy	日yyzzz', 'ciafejedafcc', 'gamma	delta	beta	delta	alpha	'])
call matchadd('Conceal', 'e[a-z]', 10, -1, {'conceal': ''})
call matchadd('Conceal', 'alpha', 0, -1, {'conceal': '·'})
call matchaddpos('Conceal', [[1, 12, 1]], 0, -1, {'conceal': 'X'})
let g:r = []
normal! gg0
call cursor(1, 44)
call add(g:r, Where())
call cursor(3, 12)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=nv
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['jehgifeajdegfgfejbgfigecd', 'gamma	gamma	beta		beta		alpha ', 'bcbc語日bc日語é😀'])
vsplit
vertical resize 12
call matchadd('Conceal', 'ab', 10, -1, {'conceal': 'ab'})
call matchadd('Conceal', '\t', 10, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma		beta		delta		gamma		gamma	alpha	gamma	'])
vsplit
vertical resize 20
call matchadd('Conceal', '[a-d]*e', -1, -1, {'conceal': '日'})
call matchadd('Conceal', 'ab', 10, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['egfhfcfhhbhjibcfcafghgejbhgfaihahchfadiaaaijg', 'xaxéxbcaaaébc', 'eta epsilon '])
vsplit
vertical resize 12
call matchadd('Conceal', 'alpha', 10, -1, {'conceal': 'ab'})
call matchadd('Conceal', '日', 10, -1, {'conceal': '日'})
call matchaddpos('Conceal', [[1, 9, 2]], 5, -1, {'conceal': 'ab'})
call matchadd('Search', '[ \t]', 5)
let g:r = []
normal! gg0
call cursor(2, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=n
set lcs=conceal:#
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
call setline(1, ['zzzxxzzz		zzz zzzxx	 zzz	xzzz日 日x	  zzz x 	 	', 'fggdjgjaeahdjhheabdfadfge', 'delta ', 'iota delta a'])
call matchadd('Conceal', 'alpha', 10, -1, {'conceal': 'X'})
let g:r = []
normal! gg0
call cursor(2, 12)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(2, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=nv
set lcs=conceal:~
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['efaechbhbdjbdigiidbchdcci', 'gamma eta beta kappa zeta beta kappa eta lamb', 'ibfgh', 'iiihegjdihgg'])
vsplit
vertical resize 12
call matchadd('Conceal', '[ \t]', 10, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(4, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=nvic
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
call setline(1, ['gamma '])
call matchadd('Conceal', 'alpha', 0, -1, {'conceal': '+'})
call matchadd('Conceal', 'alpha', -1, -1, {'conceal': 'ab'})
call matchadd('Conceal', '[ \t][ \t]', 5, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=nvic
set nowrap
set ts=3
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta	gamma beta	beta	gamma	gamma	alpha	delta		', 'djdbcbhcgccg', 'jacjddaifaajaachfffgdcjdhjjjbbfchgijdfaaeaabf', 'aabc日本😀bc本abc語aa日語é😀本語語語bc'])
vsplit
vertical resize 40
call matchadd('Conceal', '[ \t]', 5, -1, {'conceal': '·'})
call matchadd('Conceal', '\t', 5, -1, {'conceal': 'ab'})
let g:r = []
normal! gg0
call cursor(4, 44)
call add(g:r, Where())
call cursor(3, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=nvic
set lcs=conceal:~
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ifhdbcfjjhedjgedgaaeagaeeeahfbfhdegifeecdgbjg', 'é語本本é', 'delta beta delta	delta	delta	'])
call matchadd('Conceal', '[ \t][ \t]', 10, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(3, 30)
call add(g:r, Where())
call cursor(2, 12)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=nvic
set lcs=conceal:·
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
call setline(1, ['dbbeh', 'yy	zzzyy	 x	'])
vsplit
vertical resize 40
call matchadd('Conceal', 'xx', 5, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
call cursor(2, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=n
set lcs=conceal:~
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x日yyyy日xyy日	日	x		x	日zzzzzzyyxxxyy	zzzyy日 	zzz', 'delta kappa eta theta zeta iota iota zeta zet'])
call matchaddpos('Conceal', [[1, 2, 5]], 10, -1, {'conceal': ''})
call matchadd('Conceal', '日', 10, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=
set lcs=conceal:~
set ts=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['biaibajihbab'])
call matchaddpos('Conceal', [[1, 2, 3]], 10, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日 x 	yyzzz 		yyzzz日日日 zzz', 'mu zeta alph', 'gamma		beta		'])
call matchadd('Conceal', '\t', 5, -1, {'conceal': 'ab'})
call matchadd('Conceal', 'gamma [a-z]', -1, -1, {'conceal': '+'})
call matchadd('Conceal', '[ \t][ \t]', 5, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(2, 5)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(3, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta		beta	gamma	gamma		'])
call matchadd('Conceal', '[aeiou]', -1, -1, {'conceal': 'X'})
call matchadd('Conceal', '.', 0, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=nvic
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x   xxx		zzz'])
vsplit
vertical resize 20
call matchadd('Conceal', '.', 10, -1, {'conceal': '+'})
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=nvic
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x日zzz日yy日zzzyyx	zzz yyzzz		 日xyyxyy		yyyyzzz日', 'idchjhdiccbdbeiagghjihbjheecjfeciahhijijejigd'])
vsplit
vertical resize 12
call matchadd('Conceal', 'alpha', 0, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(2, 12)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=nvic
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
call setline(1, ['éaxbcéaééaax', 'alpha	gamma		delta delta	', 'delta beta alpha		gamma	alpha ', 'fehjj'])
call matchadd('Conceal', '\t', 0, -1, {'conceal': '日'})
call matchadd('Conceal', 'xx', 5, -1, {'conceal': 'ab'})
call matchadd('Conceal', '[ \t]', 0, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call cursor(4, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=
set nowrap
set ts=8
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['hjffeahigddj', 'zzzx	 x	zzz日 	yyzzzyy日 yy', '本bc語語😀本bc本bc本語é語bcabca本本bc', '日 x zzz'])
vsplit
vertical resize 20
call matchadd('Conceal', '\d\d', 10, -1, {'conceal': '·'})
call matchadd('Conceal', 'alpha', 0, -1, {'conceal': 'ab'})
call matchaddpos('Conceal', [[2, 1, 2]], 10, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(3, 2)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=n
set list
set ts=3
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['jbcfcjahheae', 'iiigejiagdjajfdcdaacdjjceaejdjdbgidccdagfhege', 'éxbcxaxaxxxaxbcaxaxxxxxéx', 'edcjjggejfga'])
vsplit
vertical resize 40
call matchaddpos('Conceal', [[2, 1, 2]], 10, -1, {'conceal': ''})
call matchaddpos('Conceal', [[4, 6, 3]], 10, -1, {'conceal': '日'})
call matchadd('Conceal', '[ \t][ \t]', -1, -1, {'conceal': 'ab'})
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=nvic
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
call setline(1, ['beta	delta gamma	alpha		beta		', 'gamma	', 'bbbie', 'egegjjeghdfdeigehcfjbeaghccecabceehhfegegfjeg'])
vsplit
vertical resize 12
call matchadd('Conceal', '[ \t][ \t]', 0, -1, {'conceal': '日'})
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(3, 44)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=n
set lcs=conceal:~
set ts=8
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ghccifdfgffedggcfjhbbdbcj'])
vsplit
vertical resize 12
call matchadd('Conceal', '[ \t]', 5, -1, {'conceal': ''})
call matchadd('Conceal', 'bb*', 10, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=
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
call setline(1, ['😀語本本日日日😀a語bc😀本本本本本é日ééabc'])
vsplit
vertical resize 40
call matchadd('Conceal', '[ \t][ \t]', 10, -1, {'conceal': '+'})
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=n
set lcs=conceal:~
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['é日é語語é本語😀a日bcé日😀語é本日é日bc😀'])
call matchadd('Conceal', '\d\d', 5, -1, {'conceal': '+'})
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=
set nowrap
set ts=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['jaiejcbdjjbdijjchjgahbbbj', 'cbdfgaaghgjh', 'delta gamma	beta alpha gamma		gamma	delta	alpha		'])
call matchadd('Conceal', 'e[a-z]', 0, -1, {'conceal': ''})
call matchaddpos('Conceal', [[1, 2, 1]], 10, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(3, 2)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
call cursor(2, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=n
set lcs=conceal:~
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
call setline(1, ['fadec', '本a本aaa😀é😀bc本', 'xyyxyy 日zzz日x 	 	yyzzzzzz', 'jgdjbhjcabacjafjeicebecbc'])
call matchadd('Conceal', 'ab', 5, -1, {'conceal': '+'})
let g:r = []
normal! gg0
call cursor(2, 30)
call add(g:r, Where())
call cursor(3, 44)
call add(g:r, Where())
call cursor(3, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=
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
call setline(1, ['delta theta kappa iota iota delta alpha delta', 'aa日日a語日ébc😀bc😀bc😀😀a語日語é😀本', 'mu beta theta beta mu epsilon lambda alpha la'])
vsplit
vertical resize 20
call matchadd('Conceal', '.', 10, -1, {'conceal': '+'})
call matchadd('Conceal', 'gamma [a-z]', -1, -1, {'conceal': '·'})
call matchadd('Conceal', '\d\d', 5, -1, {'conceal': '·'})
call matchadd('Search', 'ab', 20)
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=nvic
set nu
set sbr=↪ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['jcfchjijejah', 'bc😀語😀語日éé本a日', 'heegcjehdbai'])
vsplit
vertical resize 12
call matchadd('Conceal', 'bb*', 10, -1, {'conceal': 'X'})
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=n
set cul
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
call setline(1, ['beta		delta	', 'zeta gamma delta kappa lambda mu beta gamma e'])
vsplit
vertical resize 40
call matchadd('Conceal', '[ \t]', -1, -1, {'conceal': 'ab'})
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
call cursor(2, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=n
set nowrap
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
call setline(1, ['mu be', 'ecgji', 'alpha	beta	alpha delta	alpha	delta	gamma gamma	'])
vsplit
vertical resize 12
call matchaddpos('Conceal', [[1, 2, 3]], 5, -1, {'conceal': '+'})
call matchaddpos('Conceal', [[2, 1, 4]], 10, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=nvic
set lcs=conceal:#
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
call setline(1, ['beta alpha		', 'ddgdh'])
call matchadd('Conceal', '.', 10, -1, {'conceal': 'ab'})
call matchadd('Conceal', '[aeiou]', 10, -1, {'conceal': '+'})
call matchaddpos('Conceal', [[2, 5, 1]], 0, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=
set lcs=conceal:~
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aé日😀😀😀日日a語語éé語😀abc本日語本é本a', 'fahcffiaaedeafjgdabeeijjb'])
vsplit
vertical resize 40
call matchadd('Conceal', 'xx', 5, -1, {'conceal': 'X'})
call matchadd('Search', '[ \t]', 20)
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=
set lcs=conceal:·
set ts=8
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['egjdiibbahji', 'alpha		', 'zzz zzz'])
vsplit
vertical resize 40
call matchadd('Conceal', 'e[a-z]', -1, -1, {'conceal': 'X'})
call matchadd('Conceal', 'ab', -1, -1, {'conceal': 'X'})
call matchadd('Conceal', '\t', -1, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=n
set nowrap
set ts=8
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cjjcejejiehfbhaidhhehabha', 'yy	yy', 'gamma epsilon beta gamma iota delta theta mu ', 'baaca'])
call matchadd('Conceal', '日', 0, -1, {'conceal': ''})
call matchadd('Conceal', '日', 10, -1, {'conceal': '·'})
call matchadd('Conceal', 'alpha', 5, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(3, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=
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
call setline(1, ['éxaaéxxxxbcx'])
call matchadd('Conceal', '日', 0, -1, {'conceal': '日'})
call matchaddpos('Conceal', [[1, 10, 2]], 0, -1, {'conceal': 'ab'})
call matchadd('Conceal', '\t', -1, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=nvic
set lcs=conceal:~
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
call setline(1, ['beta		delta	beta	beta	delta	', 'alpha gamma delta alpha zeta epsilon zeta del'])
call matchaddpos('Conceal', [[1, 5, 2]], 0, -1, {'conceal': '+'})
call matchadd('Conceal', 'ab', 0, -1, {'conceal': ''})
call matchadd('Conceal', '[ \t]', 0, -1, {'conceal': 'X'})
call matchadd('Search', '\d\d', 20)
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['yy日xyy	yyxzzz', '本ébcbc😀bc日é本😀a語😀語bcé日😀日éé'])
vsplit
vertical resize 40
call matchaddpos('Conceal', [[2, 15, 6]], 0, -1, {'conceal': ''})
call matchadd('Search', 'ab', 5)
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
call cursor(2, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=n
set lcs=conceal:~
set nowrap
set list
set sbr=↪ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bcbca本日語abc日', 'cbhegfcfddigghcdbhjafeedf', '語é日a語é本ébc日é語語語bcé本bc😀本bc'])
call matchadd('Conceal', '[ \t]', 0, -1, {'conceal': 'ab'})
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(3, 2)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(3, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=n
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
call setline(1, ['😀日a本語本a本本日日😀語本語語a本bc😀本é😀bc', '語😀本語a語語bcbc日'])
vsplit
vertical resize 12
call matchadd('Conceal', 'gamma [a-z]', 10, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['xéaéxxbcxbcxxéxaxxxéxxaxxbcxxxxbcbcxxxbcbcxxx', 'xaaxbcxabcxxxbcbcéxxxxaxx'])
call matchadd('Conceal', 'ab', 10, -1, {'conceal': 'X'})
call matchaddpos('Conceal', [[1, 5, 2]], 5, -1, {'conceal': '+'})
call matchaddpos('Conceal', [[2, 8, 2]], 10, -1, {'conceal': '日'})
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['jhbjfgefcifj', 'beta gamma beta lambda th', 'eta kappa mu alpha alpha ', 'zzzx日'])
vsplit
vertical resize 20
call matchaddpos('Conceal', [[4, 4, 4]], 5, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(4, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=n
set nu
set list
set ts=2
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
call setline(1, ['alpha	delta	alpha	gamma		', 'bicjfehadjaggacdddbffdgbjadfhjdfdbigbhefiajdc'])
vsplit
vertical resize 40
call matchadd('Conceal', 'a[a-z]', -1, -1, {'conceal': '·'})
call matchadd('Conceal', 'bb*', 0, -1, {'conceal': '·'})
call matchadd('Conceal', '\t', 0, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call cursor(2, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cifbdjdidhdfejcichehgacacbegbfbbjahedfjiiiafc', 'zzzyy日yyyy日		xx  x 日zzzyy'])
vsplit
vertical resize 12
call matchaddpos('Conceal', [[2, 9, 4]], 0, -1, {'conceal': ''})
call matchadd('Conceal', '[ \t]', 0, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(2, 12)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=
set lcs=conceal:#
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['xxxbcxbcéxxxxxxxxxxxéaéxx'])
call matchaddpos('Conceal', [[1, 4, 1]], 5, -1, {'conceal': '+'})
call matchadd('Conceal', '[ \t][ \t]', 0, -1, {'conceal': '日'})
call matchaddpos('Conceal', [[1, 8, 4]], 10, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=nvic
set nowrap
set nu
set list
set ts=3
set sbr=↪ 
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
call setline(1, ['é語abc日語bc本本語', 'theta iota b', 'jejgbbcfbbeeegiaecfiidijehhhigafhageiifbbjebh'])
vsplit
vertical resize 40
call matchadd('Conceal', 'a[a-z]', 10, -1, {'conceal': ''})
call matchadd('Conceal', 'gamma [a-z]', -1, -1, {'conceal': '+'})
call matchaddpos('Conceal', [[3, 5, 2]], 5, -1, {'conceal': '·'})
call matchadd('Search', 'ab', 5)
let g:r = []
normal! gg0
call cursor(2, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日yy		 zzz  zzz'])
vsplit
vertical resize 12
call matchadd('Conceal', '\d\d', 10, -1, {'conceal': '·'})
call matchadd('Conceal', '[a-d]*e', 5, -1, {'conceal': ''})
call matchadd('Search', 'alpha', 20)
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=n
set lcs=conceal:~
set cul
set list
set ts=8
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	zzz	zzzyy yyyyyyx yyzzz日 x 日yy日x   日		yy	日	x', '日xyy	zzz yy	', 'yy日 日 x 	 日	', 'lambd'])
vsplit
vertical resize 20
call matchadd('Conceal', 'gamma [a-z]', 5, -1, {'conceal': 'X'})
call matchadd('Conceal', '\t', 0, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(4, 30)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=nvic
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
call setline(1, ['ebiaficdhiafehahfbjgdgcchegdeeafhbficadjbjhci', 'gbgfd', 'xbcxbcxbcbcxéxxxxxxxébcxxxxaéébcxxxxxxbcxbcbc', 'xéxaaxxxxxxbcxxaxaxaabcxa'])
call matchaddpos('Conceal', [[4, 7, 2]], 0, -1, {'conceal': '日'})
let g:r = []
normal! gg0
call cursor(2, 44)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
call cursor(4, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=nvic
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dfjgbcfdicdf'])
vsplit
vertical resize 20
call matchadd('Conceal', 'a[a-z]', -1, -1, {'conceal': 'ab'})
call matchadd('Conceal', '[a-d]*e', 0, -1, {'conceal': '·'})
call matchaddpos('Conceal', [[1, 4, 3]], -1, -1, {'conceal': '日'})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=nvic
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['egddg'])
vsplit
vertical resize 40
call matchadd('Conceal', 'gamma [a-z]', -1, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=nv
set lcs=conceal:~
set nu
set bri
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
call setline(1, ['dabbdbdiedhc', 'zzzxyy', 'zzz	x', 'delta lambda zeta beta ka'])
vsplit
vertical resize 12
call matchadd('Conceal', '[ \t][ \t]', 0, -1, {'conceal': '+'})
call matchadd('Search', '[a-d]*e', 5)
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(4, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=nv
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
call setline(1, ['alpha delta	'])
call matchadd('Conceal', 'alpha', 0, -1, {'conceal': ''})
call matchadd('Conceal', 'xx', -1, -1, {'conceal': 'X'})
call matchadd('Conceal', 'a[a-z]', -1, -1, {'conceal': 'ab'})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=n
set ts=3
set sbr=↪ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ccigeheicbig', 'abc本語', 'cbadiaghcijjgeeacafjbgfgj'])
vsplit
vertical resize 40
call matchadd('Conceal', 'ab', -1, -1, {'conceal': 'X'})
call matchadd('Conceal', '[ \t]', 10, -1, {'conceal': 'ab'})
call matchadd('Conceal', 'ab', -1, -1, {'conceal': ''})
call matchadd('Search', '[ \t]', 5)
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(3, 5)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=n
set cul
set list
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
call setline(1, ['bcxxxxxbcxaa'])
vsplit
vertical resize 12
call matchadd('Conceal', 'e[a-z]', 5, -1, {'conceal': '·'})
call matchadd('Conceal', 'gamma [a-z]', 10, -1, {'conceal': '日'})
call matchadd('Conceal', '\t', 10, -1, {'conceal': '日'})
call matchadd('Search', '[a-d]*e', 5)
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=n
set cul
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
call setline(1, ['delta	gamma	alpha	gamma	beta		', 'xzzzxxyyxx	yyzzzzzz xzzz xxxyyx 		yyzzzxxx x	', 'bcxaxxxéaxxxxbcxébcabcbcbc'])
vsplit
vertical resize 20
call matchadd('Conceal', 'e[a-z]', 5, -1, {'conceal': '日'})
call matchadd('Conceal', 'ab', 10, -1, {'conceal': 'ab'})
call matchadd('Conceal', '.', 10, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(3, 2)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=n
set lcs=conceal:#
set cul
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
call setline(1, ['hifbdfejbfdehejifdbijjaej', 'dhbjf'])
call matchaddpos('Conceal', [[1, 5, 3]], -1, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(2, 12)
call add(g:r, Where())
call cursor(2, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=n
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
call setline(1, ['theta zeta lambda beta la'])
vsplit
vertical resize 20
call matchadd('Conceal', '\t', -1, -1, {'conceal': '·'})
call matchaddpos('Conceal', [[1, 3, 1]], 10, -1, {'conceal': ''})
call matchadd('Conceal', 'ab', -1, -1, {'conceal': 'ab'})
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=n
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
call setline(1, ['acgajbhehgjggchahjffibcjjaebjcfajifcbejjibgfg'])
call matchadd('Conceal', 'bb*', 10, -1, {'conceal': '+'})
call matchadd('Conceal', '[ \t][ \t]', 10, -1, {'conceal': '+'})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=n
set ts=4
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
call setline(1, ['alpha	delta	alpha	beta delta ', 'bc本本😀', 'lambd', 'mu theta del'])
vsplit
vertical resize 40
call matchadd('Conceal', 'bb*', 5, -1, {'conceal': 'ab'})
call matchadd('Conceal', '日', -1, -1, {'conceal': '·'})
call matchadd('Search', '\d\d', 20)
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(4, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=nvic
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
call setline(1, [' xyyzzzzzz日 yy日yyyy日zzz zzzyy	日 yyyy yyyy 	yy'])
vsplit
vertical resize 40
call matchadd('Conceal', '\t', 0, -1, {'conceal': ''})
call matchadd('Conceal', '[ \t][ \t]', 10, -1, {'conceal': '·'})
call matchaddpos('Conceal', [[1, 6, 1]], 10, -1, {'conceal': 'X'})
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=n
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
call setline(1, ['xxbcx', 'zzz	yyzzzzzzxyy xxzzz	 x zzzxyyzzz	 	zzzxx xzzz'])
call matchaddpos('Conceal', [[1, 5, 1]], 10, -1, {'conceal': '+'})
call matchaddpos('Conceal', [[2, 7, 4]], -1, -1, {'conceal': '日'})
call matchadd('Conceal', '日', 0, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(2, 5)
call add(g:r, Where())
call cursor(2, 5)
call add(g:r, Where())
call cursor(2, 12)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=
set cul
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
call setline(1, ['zzzx 日日x日yyyy', 'delta', '日😀日語語本本本bc本bc', '日zzz	x			zzzx	xx 	日zzz 日 '])
call matchadd('Conceal', 'xx', 0, -1, {'conceal': ''})
call matchaddpos('Conceal', [[3, 11, 6]], 0, -1, {'conceal': '·'})
call matchaddpos('Conceal', [[2, 5, 1]], 5, -1, {'conceal': '+'})
let g:r = []
normal! gg0
call cursor(1, 44)
call add(g:r, Where())
call cursor(4, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=nvic
set lcs=conceal:~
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
call setline(1, ['x日xzzz	zzz日zzzzzzyy		yyyy		zzz日yyx  日 	xzzz yy', ' zzzx	xx yyyy	日	yyyy	 yyxzzz	yyyy yyzzz	  日zzz'])
vsplit
vertical resize 40
call matchadd('Conceal', '\t', 10, -1, {'conceal': 'ab'})
call matchadd('Conceal', '\t', -1, -1, {'conceal': '+'})
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
call cursor(2, 5)
call add(g:r, Where())
call cursor(2, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=
set lcs=conceal:~
set cul
set sbr=+
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['hbeab'])
vsplit
vertical resize 12
call matchaddpos('Conceal', [[1, 5, 1]], 10, -1, {'conceal': 'X'})
call matchadd('Search', 'a[a-z]', 5)
let g:r = []
normal! gg0
call cursor(1, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=nvic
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
call setline(1, ['dfbbdefhcgaidcefibjdbjdffbbfcfhgcdhjiagecbjaa', 'ghidh', 'bc本語a本本語本語bc本日語aabcbcabcébcéa日😀é😀a語日語a😀語éabc日'])
vsplit
vertical resize 20
call matchadd('Conceal', '\d\d', 10, -1, {'conceal': '+'})
call matchadd('Conceal', 'xx', 5, -1, {'conceal': ''})
call matchadd('Conceal', 'a[a-z]', 5, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(3, 30)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['xyyxzzzyyx	x', 'acajcaeihadg', 'éxaéxbcxxxaabcxbcxéaxxxaé'])
vsplit
vertical resize 12
call matchadd('Conceal', 'xx', 10, -1, {'conceal': '日'})
call matchadd('Conceal', '[ \t]', 10, -1, {'conceal': 'X'})
call matchaddpos('Conceal', [[2, 8, 2]], 5, -1, {'conceal': 'ab'})
let g:r = []
normal! gg0
call cursor(2, 12)
call add(g:r, Where())
call cursor(2, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=nvic
set sbr=+
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['lambd', 'fiieahcbafjheedcadhjadefjgechijfdgjdiefbgcicc', 'hgdhb', 'edjga'])
vsplit
vertical resize 12
call matchadd('Conceal', '[ \t][ \t]', 0, -1, {'conceal': ''})
call matchaddpos('Conceal', [[2, 5, 4]], -1, -1, {'conceal': ''})
call matchadd('Conceal', '[ \t][ \t]', 5, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(2, 44)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=nvic
set nowrap
set bri
set sbr=↪ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta	', 'fdhedbifcehh'])
vsplit
vertical resize 20
call matchadd('Conceal', '[ \t]', -1, -1, {'conceal': 'X'})
call matchadd('Conceal', 'ab', 10, -1, {'conceal': 'X'})
let g:r = []
normal! gg0
call cursor(2, 12)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=nv
set sbr=↪ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['eeaaebggchdb'])
call matchadd('Conceal', 'a[a-z]', 5, -1, {'conceal': ''})
call matchadd('Conceal', '[aeiou]', 0, -1, {'conceal': 'X'})
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=
set cul
set sbr=+
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['語😀é😀a', 'acbdehjdgaah'])
call matchaddpos('Conceal', [[2, 9, 4]], 0, -1, {'conceal': '·'})
call matchadd('Conceal', 'ab', -1, -1, {'conceal': ''})
call matchadd('Conceal', 'e[a-z]', -1, -1, {'conceal': ''})
call matchadd('Search', 'xx', 20)
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(2, 30)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=n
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
call setline(1, ['ebgedjhbaiaggbefibfebcihhehgcjdeehghedeedcbeh'])
call matchadd('Conceal', '\d\d', 0, -1, {'conceal': '日'})
call matchadd('Conceal', '[a-d]*e', -1, -1, {'conceal': '+'})
call matchadd('Conceal', '\d\d', -1, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['jabifijjdbcjbbffdcfifdifibcbehdececjhiddeaahh'])
call matchadd('Conceal', 'xx', -1, -1, {'conceal': 'X'})
call matchadd('Conceal', '.', 10, -1, {'conceal': ''})
call matchadd('Conceal', 'ab', 10, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=nvic
set lcs=conceal:#
set cul
set sbr=↪ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['hdbjfgadjfdbgaeichihcahgh', 'fadce', 'aahficbdbchfgegihijgbfcbd', 'xxbcx'])
call matchadd('Conceal', '[a-d]*e', -1, -1, {'conceal': '日'})
let g:r = []
normal! gg0
call cursor(2, 30)
call add(g:r, Where())
call cursor(2, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=n
set lcs=conceal:~
set ts=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['eta kappa al', 'ejhdejejheiiicadffaciddadfjcabjbgiefhifeeaaid'])
call matchadd('Conceal', 'xx', 5, -1, {'conceal': ''})
call matchadd('Search', '[ \t][ \t]', 20)
let g:r = []
normal! gg0
call cursor(2, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['xabcbcxabcxéxaxxaébcaéxabcaxxbcaaaxéxbcaaxéxa', 'beta mu delt', 'idfbfchjiaahidichefdhejdh'])
vsplit
vertical resize 12
call matchadd('Conceal', 'e[a-z]', 10, -1, {'conceal': '日'})
call matchadd('Conceal', '[ \t]', 10, -1, {'conceal': 'X'})
call matchadd('Conceal', 'xx', -1, -1, {'conceal': '日'})
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=
set list
set ts=8
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' 	yyyy 日yy yyyyzzz		xxyy ', 'beta		gamma beta beta	alpha	delta gamma	gamma		', 'epsilon theta alpha lambda epsilon gamma eta '])
vsplit
vertical resize 20
call matchaddpos('Conceal', [[1, 2, 1]], 0, -1, {'conceal': '+'})
let g:r = []
normal! gg0
call cursor(3, 5)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
call cursor(2, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=
set sbr=↪ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cedfiehcdbggfefhigdifccehjagchcjeedegcihhjbhc'])
call matchadd('Conceal', '[ \t]', -1, -1, {'conceal': 'X'})
call matchadd('Conceal', '[aeiou]', -1, -1, {'conceal': ''})
call matchadd('Conceal', 'bb*', 10, -1, {'conceal': '+'})
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=nv
set lcs=conceal:·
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
call setline(1, ['bcbcx', 'epsilon kapp'])
call matchadd('Conceal', 'alpha', 5, -1, {'conceal': '+'})
call matchaddpos('Conceal', [[1, 4, 2]], -1, -1, {'conceal': ''})
call matchadd('Conceal', 'xx', 10, -1, {'conceal': '日'})
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=nvic
set lcs=conceal:·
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
call setline(1, ['yyzzz', 'yy	 x 	zzz日日yy	zzz日yy yy 日		xx日   日x日日yyyy	日 ', 'kappa'])
vsplit
vertical resize 40
call matchadd('Conceal', '.', 10, -1, {'conceal': ''})
call matchadd('Conceal', 'gamma [a-z]', 10, -1, {'conceal': ''})
call matchadd('Conceal', 'a[a-z]', -1, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(2, 44)
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
call cursor(3, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=nvic
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['xyyyyyy	日yyzzz'])
call matchadd('Conceal', '[aeiou]', 0, -1, {'conceal': '+'})
call matchadd('Conceal', '\t', 5, -1, {'conceal': '+'})
call matchadd('Conceal', '日', -1, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=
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
call setline(1, ['dfbaiffcdcdd', 'hideejihcfijhihagdfaaihaa'])
vsplit
vertical resize 40
call matchadd('Conceal', '.', 10, -1, {'conceal': ''})
call matchadd('Conceal', 'bb*', 5, -1, {'conceal': ''})
call matchadd('Search', '[aeiou]', 20)
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma epsilon theta alpha theta delta beta et'])
call matchadd('Conceal', '.', 10, -1, {'conceal': '·'})
call matchadd('Conceal', '.', 10, -1, {'conceal': '+'})
call matchadd('Conceal', 'xx', 10, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=n
set sbr=↪ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['fficfdahgeghcjhfgjdbhecac', 'zzz日xzzz日	zzzxx 	x	日	 日zzzxx	日xzzzx 日x日zzzyyzzz', 'jjjbjbgcgecgdgebijfdcafgeccdifdhfjcghfdechhih', 'lambda lambda alpha theta delta theta alpha z'])
vsplit
vertical resize 40
call matchaddpos('Conceal', [[1, 8, 4]], 10, -1, {'conceal': 'ab'})
let g:r = []
normal! gg0
call cursor(4, 44)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=nvic
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cdbdhbjddjfdedgifhbicciaj', ' x xx	yyyy日xyy	日	xx 		x	zzz', ' zzz	', '	x日xxzzz yyzzz			zzzzzzxx'])
vsplit
vertical resize 12
call matchadd('Conceal', 'alpha', 10, -1, {'conceal': ''})
call matchadd('Conceal', '\t', 10, -1, {'conceal': ''})
call matchadd('Search', '[a-d]*e', 20)
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
call cursor(4, 5)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=nv
set lcs=conceal:·
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zzz日zzz'])
vsplit
vertical resize 40
call matchadd('Conceal', '[ \t][ \t]', 5, -1, {'conceal': 'ab'})
call matchadd('Search', 'gamma [a-z]', 20)
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=nv
set ts=3
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['xxyyx 	yyyy zzz	xx	yy 	yy'])
vsplit
vertical resize 40
call matchadd('Conceal', 'bb*', 10, -1, {'conceal': ''})
call matchadd('Conceal', '[ \t]', -1, -1, {'conceal': '日'})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=nvic
set lcs=conceal:#
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['efdicichhiec', 'zzz	 x x zzzzzzzzzzzzxyy  zzzyyzzzzzz 日yyzzzyy', '	x	日xzzz日zzzxx	 	zzz	zzzzzz', '		yyyyyyx yy'])
call matchadd('Conceal', '日', 10, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(3, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=
set lcs=conceal:#
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['eafgibdcbfcdadgjabeebdcecfhfbfejhahggidcaefea', '日bc本日😀bcéé日😀', 'gijjd'])
call matchadd('Conceal', '日', 0, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(3, 2)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=
set lcs=conceal:#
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
call setline(1, ['gamma		gamma	alpha		delta	'])
vsplit
vertical resize 12
call matchadd('Conceal', '.', -1, -1, {'conceal': 'X'})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=
set lcs=conceal:#
set ts=2
set sbr=+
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
call setline(1, ['é日語bc語語日a語aaa語😀語😀本a本é本ébc', 'gamma eta ze', 'alpha	', 'cgaicbajcagaedjjgajcfjeehaechjheiddjjhfbgjace'])
call matchadd('Conceal', 'gamma [a-z]', 5, -1, {'conceal': '·'})
call matchadd('Search', 'gamma [a-z]', 20)
let g:r = []
normal! gg0
call cursor(2, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['jdjbcdjceafjieidgghaidhifbciajhdbdheegdfjgajg'])
vsplit
vertical resize 40
call matchadd('Conceal', '[a-d]*e', 0, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=nv
set lcs=conceal:~
set nu
set sbr=+
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['hghfbecehiijhicdhbcbiebdfigfacjjiihacdhffigie', 'gamma lambda', 'ébcaa語éa日bc😀'])
vsplit
vertical resize 20
call matchadd('Conceal', 'e[a-z]', 0, -1, {'conceal': 'X'})
call matchadd('Conceal', 'gamma [a-z]', 5, -1, {'conceal': '+'})
call matchadd('Conceal', 'xx', 10, -1, {'conceal': '+'})
let g:r = []
normal! gg0
call cursor(3, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=nv
set lcs=conceal:~
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta		delta gamma		alpha		alpha gamma	beta	beta	', 'ggagdibbcjcghjdbafjhadgbj', 'giiehbaijejcjebiahjgeehce'])
vsplit
vertical resize 12
call matchaddpos('Conceal', [[2, 7, 4]], 10, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(2, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=nv
set lcs=conceal:·
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['diece', 'alpha		alpha	delta	gamma	', 'cghiecbjhfci', 'dhgeegeidicihdccfhgbijbeibbhgaadahdfgajibgbjc'])
vsplit
vertical resize 40
call matchadd('Conceal', 'bb*', -1, -1, {'conceal': '+'})
call matchadd('Conceal', 'a[a-z]', 5, -1, {'conceal': '日'})
let g:r = []
normal! gg0
call cursor(4, 5)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(2, 30)
call add(g:r, Where())
call cursor(4, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=nvic
set nowrap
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
call setline(1, [' 	xyyxxyyyy	yyx日 x 日yyx 日', 'kappa kappa alpha beta eta eta iota kappa iot', 'xzzz日zzzx日 yyzzzzzzx 	yy zzzyy		x zzzzzzzzz x'])
vsplit
vertical resize 40
call matchaddpos('Conceal', [[3, 8, 3]], 0, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(3, 30)
call add(g:r, Where())
call cursor(3, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=n
set ts=4
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['eta gamma gamma eta eta zeta theta eta zeta d', 'xéxbcxxéxéabcbcxaééxxxaééxbcxéxxabcxbcxxéaxxx'])
call matchaddpos('Conceal', [[2, 11, 4]], -1, -1, {'conceal': '+'})
call matchadd('Conceal', 'bb*', 0, -1, {'conceal': '日'})
call matchadd('Conceal', '\d\d', -1, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=
set lcs=conceal:#
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	zzzyy'])
call matchadd('Conceal', 'a[a-z]', -1, -1, {'conceal': 'X'})
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=nv
set lcs=conceal:#
set nowrap
set list
set sbr=↪ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['chbdfabdhfjd'])
call matchadd('Conceal', 'ab', 5, -1, {'conceal': 'X'})
call matchadd('Conceal', 'a[a-z]', -1, -1, {'conceal': 'ab'})
call matchadd('Conceal', 'e[a-z]', -1, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=n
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
call setline(1, ['fbdfaebgbjbgcgefcadjcfahbijdjfcfibdhjdbicdijg'])
call matchadd('Conceal', 'ab', 5, -1, {'conceal': 'ab'})
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=nvic
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['hdhej', 'delta beta z', 'kappa eta de', 'cagbcghbbbabajgecffeeiafj'])
call matchadd('Conceal', 'a[a-z]', -1, -1, {'conceal': 'ab'})
call matchaddpos('Conceal', [[3, 9, 3]], 10, -1, {'conceal': '日'})
call matchadd('Search', '[aeiou]', 5)
let g:r = []
normal! gg0
call cursor(3, 12)
call add(g:r, Where())
call cursor(3, 12)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=nv
set ts=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha delta '])
call matchadd('Conceal', '\t', 0, -1, {'conceal': 'ab'})
call matchadd('Conceal', 'ab', 5, -1, {'conceal': 'X'})
call matchadd('Search', 'a[a-z]', 5)
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=n
set lcs=conceal:~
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
call setline(1, ['delta	', 'gamma	alpha		alpha	beta	beta		', 'bjegaciabhjbebafhjejiifhi'])
vsplit
vertical resize 12
call matchadd('Conceal', 'gamma [a-z]', 5, -1, {'conceal': ''})
call matchadd('Conceal', '[ \t]', -1, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['fiiijeiddhchaeffdggebccjcbaahaaachheaefihjdjc', 'ehjbfdadafggfgheaeefacdaadecigbdjfejjahfibhcf', 'lambd'])
vsplit
vertical resize 12
call matchadd('Conceal', '[ \t][ \t]', 0, -1, {'conceal': ''})
call matchadd('Conceal', '\d\d', 10, -1, {'conceal': ''})
call matchaddpos('Conceal', [[3, 2, 2]], 0, -1, {'conceal': 'X'})
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
call cursor(2, 30)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma	'])
vsplit
vertical resize 20
call matchaddpos('Conceal', [[1, 3, 1]], 5, -1, {'conceal': '+'})
call matchadd('Conceal', 'xx', 0, -1, {'conceal': 'ab'})
call matchaddpos('Conceal', [[1, 4, 3]], 0, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=n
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
call setline(1, ['é😀日語日語é😀日a語bc語日語a本本aéé😀a日😀日😀😀語本bcbc本bcéaébc語bc'])
vsplit
vertical resize 12
call matchadd('Conceal', 'bb*', 5, -1, {'conceal': 'X'})
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=nv
set nowrap
set ts=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['mu kappa zet'])
call matchaddpos('Conceal', [[1, 8, 2]], 5, -1, {'conceal': '+'})
call matchadd('Conceal', 'xx', -1, -1, {'conceal': '·'})
call matchadd('Conceal', 'e[a-z]', -1, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma		', 'alpha lambda kappa gamma iota mu theta mu zet', 'djfjhihhciji'])
call matchaddpos('Conceal', [[1, 6, 2]], 10, -1, {'conceal': 'ab'})
call matchadd('Search', '.', 20)
let g:r = []
normal! gg0
call cursor(3, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=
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
call setline(1, ['gdfaihiajahbjjjciafjdgjcc', 'epsilon kappa delta delta', '日😀本éé日bc語日é日'])
vsplit
vertical resize 20
call matchadd('Conceal', '日', 10, -1, {'conceal': '·'})
call matchadd('Conceal', 'xx', 10, -1, {'conceal': ''})
call matchadd('Conceal', '\d\d', 0, -1, {'conceal': '+'})
let g:r = []
normal! gg0
call cursor(3, 30)
call add(g:r, Where())
call cursor(3, 44)
call add(g:r, Where())
call cursor(3, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['hdcgf'])
vsplit
vertical resize 20
call matchadd('Conceal', 'a[a-z]', -1, -1, {'conceal': ''})
call matchaddpos('Conceal', [[1, 5, 1]], 5, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=n
set cul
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
call setline(1, ['eheeabchbhdhgaajacheadjhb', 'alpha		', 'gamma	alpha		alpha		gamma		', 'kappa iota kappa theta iota iota mu theta gam'])
vsplit
vertical resize 20
call matchadd('Conceal', '[ \t][ \t]', 10, -1, {'conceal': '+'})
call matchaddpos('Conceal', [[1, 1, 4]], 10, -1, {'conceal': '日'})
call matchadd('Conceal', '[aeiou]', 5, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(4, 44)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=nv
set lcs=conceal:~
set cul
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
call setline(1, ['eedbjcficcbiaggbhehceicie', ' 	yyyy'])
call matchadd('Conceal', 'xx', 10, -1, {'conceal': ''})
call matchadd('Conceal', '[aeiou]', 10, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=n
set nowrap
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
call setline(1, ['theta epsilon lambda delt', 'alpha lambda zeta iota alpha lambda iota iota', 'alpha		', '日	zzzyyx yy	zzz zzz日xyy日	'])
call matchadd('Conceal', 'e[a-z]', 10, -1, {'conceal': ''})
call matchaddpos('Conceal', [[4, 1, 4]], 10, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(4, 2)
call add(g:r, Where())
call cursor(4, 44)
call add(g:r, Where())
call cursor(4, 44)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=n
set list
set ts=4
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
call setline(1, ['jfdgdbhcciaaiiagjegcacffgjjgddcaifgjgajchadef', 'xyyzzz', 'acafbahbhhcejghdfdedffjabffbaijaegjaghjagjgfh'])
call matchadd('Conceal', '\t', 10, -1, {'conceal': ''})
call matchadd('Conceal', 'ab', 10, -1, {'conceal': '日'})
let g:r = []
normal! gg0
call cursor(2, 5)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call cursor(3, 5)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=
set lcs=conceal:~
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
call setline(1, ['iebcadhcdcejdggicfigbibgfbgfjhibbjedagaebcjdb', 'delta gamma		alpha		gamma		beta		gamma	gamma	'])
call matchadd('Conceal', '[a-d]*e', 5, -1, {'conceal': '日'})
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=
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
call setline(1, ['xzzzzzz	yy日yy', ' zzz日xx  日				日x 日zzz	  yy', 'iota zeta delta epsilon kappa alpha beta gamm', 'bcéaébc😀😀😀bc'])
vsplit
vertical resize 40
call matchaddpos('Conceal', [[2, 4, 5]], 10, -1, {'conceal': '+'})
call matchadd('Conceal', '[aeiou]', 0, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(2, 30)
call add(g:r, Where())
call cursor(4, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=nv
set lcs=conceal:#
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
call setline(1, ['faehejabeghh', 'fjjhccbchaae', 'lambda epsilon alpha iota'])
vsplit
vertical resize 12
call matchadd('Conceal', '\t', 0, -1, {'conceal': 'X'})
call matchadd('Conceal', '[a-d]*e', 10, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(3, 2)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=
set nowrap
set ts=4
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta ', '  xzzz日yyzzz', 'hajeggiefjic'])
call matchaddpos('Conceal', [[1, 1, 2]], -1, -1, {'conceal': '+'})
call matchadd('Conceal', '[ \t]', 5, -1, {'conceal': 'X'})
call matchadd('Conceal', 'a[a-z]', 0, -1, {'conceal': ''})
call matchadd('Search', '[ \t]', 20)
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where())
call cursor(3, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=n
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
call setline(1, ['zzz yyx	 	yyx xx	  yyyyyy', '	xxyyxxyyxx xxx		zzz x	 yyxyyx	xx	 yyzzz	yyx	', 'yyxzzzyy	zzz'])
call matchadd('Conceal', '\d\d', 0, -1, {'conceal': ''})
call matchadd('Conceal', 'a[a-z]', 10, -1, {'conceal': '日'})
call matchaddpos('Conceal', [[1, 3, 3]], 0, -1, {'conceal': '日'})
call matchadd('Search', '\t', 20)
let g:r = []
normal! gg0
call cursor(3, 44)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['jdaagdfhffaabbgfhbjddhcfafeieecigjcfcjacedecj', 'aajhdbcdejfh', 'jciadaabbcidjdbccgdcccjdb', 'beta '])
vsplit
vertical resize 12
call matchadd('Conceal', 'bb*', 0, -1, {'conceal': ''})
call matchadd('Conceal', '\d\d', 10, -1, {'conceal': ''})
call matchadd('Conceal', '.', 5, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(4, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=n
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
call setline(1, ['delta	'])
call matchadd('Conceal', '[a-d]*e', 10, -1, {'conceal': ''})
call matchadd('Conceal', 'a[a-z]', 5, -1, {'conceal': '·'})
call matchadd('Conceal', '.', 0, -1, {'conceal': '+'})
call matchadd('Search', 'ab', 20)
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['xxaaéxxxxéxx', 'xx	 xxyyyyx		x yy xxzzzzzz', 'xxxéxabcxaéx'])
call matchadd('Conceal', 'gamma [a-z]', 0, -1, {'conceal': 'X'})
call matchadd('Conceal', '[ \t]', 10, -1, {'conceal': '日'})
let g:r = []
normal! gg0
call cursor(2, 44)
call add(g:r, Where())
call cursor(2, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=nvic
set ts=8
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ahadjebfjeii', 'jegbcgfihiic', 'fiijjhiffbgdchaedcjaihcdedhebejddijfdeihheeed'])
vsplit
vertical resize 40
call matchadd('Conceal', 'gamma [a-z]', 5, -1, {'conceal': ''})
call matchadd('Conceal', 'ab', 10, -1, {'conceal': '日'})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(3, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=nv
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
call setline(1, ['xxzzz', 'cidgh', 'dfbjbefjbfjh'])
call matchaddpos('Conceal', [[1, 3, 1]], 0, -1, {'conceal': 'ab'})
call matchadd('Conceal', 'gamma [a-z]', 0, -1, {'conceal': '·'})
call matchadd('Conceal', 'alpha', 10, -1, {'conceal': ''})
call matchadd('Search', 'a[a-z]', 5)
let g:r = []
normal! gg0
call cursor(3, 12)
call add(g:r, Where())
call cursor(3, 2)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=nv
set lcs=conceal:~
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
call setline(1, ['delta'])
call matchadd('Conceal', 'a[a-z]', -1, -1, {'conceal': '日'})
call matchaddpos('Conceal', [[1, 2, 1]], -1, -1, {'conceal': '+'})
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['😀日éé日bcbcé日bc', '	xx zzzyyzzzzzz日xyy		yy日	 yy日	yy	日x	xzzz  日		', 'bc😀éa語éa日ébc本語bc😀abc😀é日ébc日éa😀😀aébc本日abca日語abc', '日xx	日'])
call matchaddpos('Conceal', [[2, 8, 2]], -1, -1, {'conceal': '·'})
call matchaddpos('Conceal', [[2, 9, 4]], 10, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
call cursor(4, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=
set sbr=↪ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['jbgceebdfjhbhaeccejicdeieeaifeijhbajicbbhbjda', 'aéxxa'])
vsplit
vertical resize 12
call matchadd('Conceal', 'xx', 5, -1, {'conceal': '+'})
call matchadd('Conceal', 'bb*', 10, -1, {'conceal': '日'})
call matchadd('Conceal', 'ab', 0, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=n
set lcs=conceal:~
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
call setline(1, ['a語aabc日é日語éa😀bc日😀a日語bc語é語', '語本😀本😀😀本bc😀é日bc本日語本😀a😀😀éa日', 'fbdgigfbfiabjfcegdeegbjci', '本😀😀bc😀語日a本語bc語日😀本abcbc😀bc'])
call matchaddpos('Conceal', [[4, 1, 12]], 0, -1, {'conceal': '+'})
let g:r = []
normal! gg0
call cursor(2, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=nvic
set bri
set sbr=↪ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta kappa iota kappa ze'])
call matchadd('Conceal', '[ \t][ \t]', -1, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=n
set lcs=conceal:·
set nowrap
set cul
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
call setline(1, ['yyyyxxzzzzzz	x日日x  	xzzz	', 'ccfiibccccbjdhfiddhfjedbh'])
vsplit
vertical resize 12
call matchadd('Conceal', 'e[a-z]', 10, -1, {'conceal': 'X'})
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=nv
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['yy	zzzzzz	日x日yy	yyyy yyyy', 'biiaadhfibhg', 'beta	'])
vsplit
vertical resize 20
call matchaddpos('Conceal', [[3, 1, 3]], 10, -1, {'conceal': '·'})
call matchaddpos('Conceal', [[2, 2, 1]], -1, -1, {'conceal': 'ab'})
let g:r = []
normal! gg0
call cursor(3, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=nvic
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' x	zzzyyzzzx  yy	yyxxx yy', 'axxaxxxxxxxxbcxaxxxxaxxxxxxééééxaéxaxxbcxébcx', 'éxxbcbcbcxabcaééxbcxxéxbcxbcxxxxxxébcxxébcxxx'])
call matchaddpos('Conceal', [[2, 4, 3]], 0, -1, {'conceal': 'ab'})
call matchadd('Conceal', '.', 10, -1, {'conceal': '日'})
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(2, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dhhbgjfidhhcfdfgegeijbggcgefgacggajaedfabhgea', '語a語a本本é日éa日😀', 'dgbijbdjgdaafacdbhgihjgjhfaehiaibfjjejbgfjeci'])
call matchadd('Conceal', 'gamma [a-z]', 5, -1, {'conceal': ''})
call matchaddpos('Conceal', [[1, 2, 3]], 5, -1, {'conceal': ''})
call matchaddpos('Conceal', [[2, 8, 9]], 5, -1, {'conceal': 'ab'})
call matchadd('Search', '[aeiou]', 20)
let g:r = []
normal! gg0
call cursor(2, 5)
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
call cursor(3, 12)
call add(g:r, Where())
call cursor(3, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=nvic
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
call setline(1, ['😀bca語本abcé😀本bcbc本bc日ébcabc日語abcéé😀aéaé😀aéé日bc', 'dbbeg', 'gbcfhbacdgehbjahidbjfjgce'])
vsplit
vertical resize 40
call matchadd('Conceal', '[ \t][ \t]', -1, -1, {'conceal': '+'})
call matchadd('Search', 'ab', 20)
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=nvic
set lcs=conceal:~
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['jdbdjcabcbeh', 'fcbci', 'bcbcéxxbcxxééaxxxxxbcéxxééxxxxxxxébcxabcxxbcx'])
vsplit
vertical resize 20
call matchaddpos('Conceal', [[3, 4, 3]], 10, -1, {'conceal': '日'})
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=
set lcs=conceal:~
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
call setline(1, ['éxééxxxxéxxbcxxxbcxbcxbcxxaxxxxéxbcxbcaxbcxéx', 'bcxbcaxaxbcx'])
call matchadd('Conceal', '\t', -1, -1, {'conceal': '日'})
call matchadd('Conceal', '\d\d', 10, -1, {'conceal': '+'})
call matchadd('Conceal', '日', 10, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(2, 5)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=n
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
call setline(1, ['agjbafgefdaf', 'yy zzzzzz yyzzzxyy	x日zzzx', 'bc日語😀本😀éa日é語'])
vsplit
vertical resize 20
call matchadd('Conceal', 'e[a-z]', 10, -1, {'conceal': 'X'})
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日yyx yy日x	zzz日x	zzz yy 日 '])
vsplit
vertical resize 12
call matchadd('Conceal', 'bb*', -1, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=nv
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma	', 'jbddijehdhddifacfdgihjdahdfcijbcgbadagidadcjg', 'iefei', 'zzz	日x	 x日日	'])
vsplit
vertical resize 12
call matchadd('Conceal', 'gamma [a-z]', 0, -1, {'conceal': '+'})
call matchadd('Conceal', '.', 5, -1, {'conceal': '·'})
call matchadd('Conceal', 'a[a-z]', 0, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
call cursor(4, 1)
call add(g:r, Where())
call cursor(4, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ébc語語語bc語日a日', 'afcfcaehchig', '日日	zzz		xyy 	zzz 		yy	yy日日xxyyzzz	yyxzzzx	x	 '])
call matchadd('Conceal', '[aeiou]', 10, -1, {'conceal': 'X'})
call matchaddpos('Conceal', [[2, 6, 1]], 0, -1, {'conceal': '+'})
let g:r = []
normal! gg0
call cursor(3, 12)
call add(g:r, Where())
call cursor(3, 30)
call add(g:r, Where())
call cursor(2, 12)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=
set nowrap
set bri
set sbr=↪ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['é😀😀日aa語😀日本bc'])
vsplit
vertical resize 20
call matchadd('Conceal', 'ab', 10, -1, {'conceal': 'X'})
call matchadd('Conceal', '[a-d]*e', 10, -1, {'conceal': ''})
call matchadd('Search', 'gamma [a-z]', 5)
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=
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
call setline(1, ['delta		alpha ', '	zzzx', ' yy  x x	  yy', 'ébcxxxxaxxaxéaéxxxxxxxxxxéxbcbcxxxbcbcabcxbcx'])
call matchadd('Conceal', 'xx', 10, -1, {'conceal': '日'})
call matchadd('Conceal', '[ \t][ \t]', -1, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(4, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=nvic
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
call setline(1, ['acgbhjjccecf'])
vsplit
vertical resize 40
call matchadd('Conceal', '日', 5, -1, {'conceal': 'X'})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=n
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
call setline(1, ['aheighghhjhciffeejfabgiadfajecbffgjehbgeihici'])
vsplit
vertical resize 20
call matchaddpos('Conceal', [[1, 9, 3]], -1, -1, {'conceal': ''})
call matchadd('Conceal', 'gamma [a-z]', 10, -1, {'conceal': 'ab'})
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=n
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
call setline(1, ['ggbjcechgcaeiadcggbdhihibjieidhagcigeffaaigcg', 'iiiib', 'haebdbbdijibhjchhacjeecef', 'ahejdjheddjdhggabfeggfbdg'])
call matchadd('Conceal', '[a-d]*e', 0, -1, {'conceal': '日'})
call matchadd('Conceal', '[aeiou]', 10, -1, {'conceal': 'X'})
call matchaddpos('Conceal', [[4, 4, 3]], -1, -1, {'conceal': '日'})
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=nv
set list
set ts=8
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['xbcxbcxaéxéxxxbcxxbcaxxxx', 'dccehgcehccghjcgjgjacjdacjieigaejadagjihibfdj'])
vsplit
vertical resize 40
call matchadd('Conceal', '\t', 0, -1, {'conceal': 'ab'})
call matchadd('Conceal', '[aeiou]', 10, -1, {'conceal': ''})
call matchadd('Conceal', 'bb*', -1, -1, {'conceal': '日'})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(2, 5)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=nv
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
call setline(1, ['feedj'])
vsplit
vertical resize 20
call matchadd('Conceal', 'e[a-z]', 0, -1, {'conceal': ''})
call matchadd('Conceal', 'e[a-z]', 10, -1, {'conceal': 'X'})
call matchadd('Conceal', 'gamma [a-z]', 5, -1, {'conceal': 'X'})
let g:r = []
normal! gg0
call cursor(1, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=n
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
call setline(1, ['xxbcbcaxxxbcxxxxxxxxbcxxxxxxaxxaxbcéxxéxxxabc'])
call matchaddpos('Conceal', [[1, 5, 2]], 5, -1, {'conceal': '+'})
call matchadd('Conceal', '[aeiou]', 10, -1, {'conceal': ''})
call matchadd('Conceal', '[aeiou]', 5, -1, {'conceal': '日'})
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=nv
set lcs=conceal:#
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['abiahabcaieb', 'afiifacdeigieceigcibcjahacjjficbbegdfhbbbiedb', 'beta delta		alpha gamma	delta alpha gamma		delta	', 'iifhhcjijfaf'])
vsplit
vertical resize 20
call matchaddpos('Conceal', [[2, 8, 1]], -1, -1, {'conceal': '+'})
call matchadd('Conceal', '\t', 10, -1, {'conceal': '日'})
let g:r = []
normal! gg0
call cursor(2, 12)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
call cursor(3, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=
set lcs=conceal:#
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日日日yy', 'yy 日zzzzzz	x 日x	日日zzz	 	zzz'])
vsplit
vertical resize 12
call matchaddpos('Conceal', [[1, 1, 6]], 5, -1, {'conceal': 'ab'})
call matchadd('Search', 'a[a-z]', 5)
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma		alpha ', 'gfhhagdijaeegifagghaigjdbdibheedcdgfijdjgicea'])
call matchadd('Conceal', 'bb*', 10, -1, {'conceal': '日'})
call matchadd('Conceal', 'ab', 10, -1, {'conceal': 'ab'})
call matchadd('Conceal', '[a-d]*e', -1, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(2, 12)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=
set lcs=conceal:·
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
call setline(1, ['zeta delta epsilon mu eta', 'xbcxx', 'gdiggejeebaf'])
vsplit
vertical resize 40
call matchaddpos('Conceal', [[3, 2, 1]], 5, -1, {'conceal': '·'})
call matchaddpos('Conceal', [[2, 2, 4]], 10, -1, {'conceal': '日'})
call matchadd('Conceal', '[a-d]*e', 10, -1, {'conceal': 'ab'})
let g:r = []
normal! gg0
call cursor(3, 44)
call add(g:r, Where())
call cursor(2, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=nvic
set lcs=conceal:#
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
call setline(1, ['gamma	alpha ', 'xyy日日zzzx	日zzzx	zzzyyyyyyx yyxxxyyx zzzx	yyxyy', 'bfhhabcjhcfd', 'jfhjdeeggdai'])
call matchadd('Conceal', '[aeiou]', 10, -1, {'conceal': ''})
call matchaddpos('Conceal', [[3, 1, 4]], -1, -1, {'conceal': '+'})
let g:r = []
normal! gg0
call cursor(3, 30)
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=nvic
set lcs=conceal:#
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
call setline(1, ['cdbejiacjaeb'])
call matchadd('Conceal', 'alpha', 0, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=n
set nowrap
set list
set ts=8
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['eta beta del', 'ihfgjdaagefhjiijaecgcahcbbiaicjecdeafaijajgad'])
vsplit
vertical resize 12
call matchaddpos('Conceal', [[1, 4, 2]], 10, -1, {'conceal': 'X'})
call matchadd('Conceal', 'e[a-z]', -1, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(2, 5)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=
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
call setline(1, [' yyx	日yyyy xxyyzzzyy xxxxyy 日日 yy	zzzyy日xx	xyy'])
vsplit
vertical resize 20
call matchadd('Conceal', 'e[a-z]', -1, -1, {'conceal': 'X'})
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=nv
set lcs=conceal:~
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['é語aé日', 'hehhd', 'cbcdfjhagcbc'])
vsplit
vertical resize 20
call matchadd('Conceal', 'gamma [a-z]', 10, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['xxxax'])
vsplit
vertical resize 20
call matchadd('Conceal', '\d\d', -1, -1, {'conceal': '日'})
call matchadd('Conceal', 'e[a-z]', -1, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=n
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
call setline(1, ['gamma ', '😀😀語éé本bc語😀a語'])
call matchadd('Conceal', '\d\d', -1, -1, {'conceal': 'X'})
call matchaddpos('Conceal', [[1, 5, 2]], 10, -1, {'conceal': ''})
call matchadd('Conceal', '[a-d]*e', 0, -1, {'conceal': 'ab'})
let g:r = []
normal! gg0
call cursor(2, 5)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=n
set lcs=conceal:·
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
call setline(1, ['gamma	', 'hjdabjhgigdahcgchajacefjg', 'cbade'])
call matchadd('Conceal', 'bb*', 10, -1, {'conceal': '日'})
call matchadd('Conceal', 'alpha', -1, -1, {'conceal': '日'})
call matchadd('Conceal', '[ \t]', -1, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=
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
call setline(1, ['xxabcxxxbcxbc', 'chafc'])
vsplit
vertical resize 40
call matchadd('Conceal', '[ \t]', 0, -1, {'conceal': '日'})
call matchadd('Conceal', 'xx', 10, -1, {'conceal': '日'})
call matchadd('Conceal', '日', 5, -1, {'conceal': '日'})
call matchadd('Search', '[a-d]*e', 5)
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=nvic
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
call setline(1, ['	yy	 ', 'iafei', 'jhhcjicafddh', 'xaéxbcéxxxxx'])
call matchadd('Conceal', '[aeiou]', -1, -1, {'conceal': '日'})
call matchadd('Conceal', 'e[a-z]', 10, -1, {'conceal': 'ab'})
let g:r = []
normal! gg0
call cursor(4, 44)
call add(g:r, Where())
call cursor(3, 5)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=n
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
call setline(1, ['beta		delta	beta beta		alpha	gamma		delta	delta	', 'delta	beta		delta		beta	alpha	gamma delta	beta	', 'epsil', '	zzzzzzyy	yyzzz	yy	x	yyzzz yy  	zzz	zzz	zzzxyy'])
call matchadd('Conceal', '[aeiou]', 0, -1, {'conceal': 'ab'})
call matchadd('Conceal', '\d\d', 0, -1, {'conceal': '日'})
let g:r = []
normal! gg0
call cursor(2, 5)
call add(g:r, Where())
call cursor(2, 12)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=
set lcs=conceal:·
set ts=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zzzx	 zzz	 zzz xx	yyx	yy yy 日zzz日 xx	 日	 	 xx', 'dfeadghffcbiaifcdgijhdjji', 'beta	'])
vsplit
vertical resize 20
call matchadd('Conceal', '\t', 10, -1, {'conceal': 'ab'})
call matchadd('Conceal', 'gamma [a-z]', 10, -1, {'conceal': ''})
call matchadd('Conceal', '[ \t]', 10, -1, {'conceal': '+'})
let g:r = []
normal! gg0
call cursor(2, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=nvic
set ts=3
set sbr=↪ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日	zzz	xzzzx日日   x日yyyy日日zzz', 'yy	 zzz   日日yy zzzzzzxyy yyxyy	 zzz日	yy日日日yy日', '語語a本aabcbc😀日'])
vsplit
vertical resize 40
call matchadd('Conceal', 'bb*', 0, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(1, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=
set lcs=conceal:#
set ts=3
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['faabg', '本éé本本語😀é本本日😀bc本aéébc語日abc', 'ahded'])
vsplit
vertical resize 20
call matchadd('Conceal', 'bb*', 5, -1, {'conceal': ''})
call matchadd('Conceal', '\d\d', 10, -1, {'conceal': ''})
call matchadd('Conceal', 'e[a-z]', 10, -1, {'conceal': '+'})
call matchadd('Search', '[ \t][ \t]', 20)
let g:r = []
normal! gg0
call cursor(2, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=n
set nu
set cul
set sbr=+
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zzz zzzx	zzz', 'xbcaééxabcxbcxaxéaaxxxxxx', 'x 	 yyxxxxx			  x  zzzzzz'])
vsplit
vertical resize 12
call matchadd('Conceal', '[ \t]', 10, -1, {'conceal': '日'})
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
call cursor(3, 2)
call add(g:r, Where())
call cursor(3, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=nv
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['hiefj', 'iota iota zeta alpha gamm', 'dhfgaidgagidfdeccaciijabhjibjccahhfeihhcjdgcc'])
call matchadd('Conceal', 'alpha', 10, -1, {'conceal': '+'})
call matchadd('Conceal', 'alpha', 0, -1, {'conceal': 'ab'})
call matchadd('Search', '[ \t]', 20)
let g:r = []
normal! gg0
call cursor(2, 12)
call add(g:r, Where())
call cursor(3, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=nv
set nowrap
set cul
set sbr=+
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
call setline(1, ['jdfibhjddcbhgfdjcehiheajj', 'delta	alpha		'])
call matchaddpos('Conceal', [[2, 7, 4]], -1, -1, {'conceal': 'X'})
call matchaddpos('Conceal', [[2, 3, 1]], -1, -1, {'conceal': ''})
call matchadd('Conceal', '[ \t][ \t]', 5, -1, {'conceal': '+'})
call matchadd('Search', 'xx', 20)
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=
set ts=4
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta	delta	delta gamma	beta		delta		gamma	gamma	', '日	zzzzzz	日yy日zzzx日x zzz  	xxzzzx日yyx		日zzzzzz', 'bcbc語a😀本語😀語bcébc本a😀é😀a語bc', '本日bc😀'])
call matchadd('Conceal', '[ \t]', 0, -1, {'conceal': ''})
call matchadd('Conceal', 'alpha', -1, -1, {'conceal': '+'})
call matchadd('Conceal', 'ab', 10, -1, {'conceal': 'X'})
call matchadd('Search', '\d\d', 5)
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
call cursor(4, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ejcjhehagbha', 'beta	beta	alpha alpha	gamma	', 'dchfb', 'é本é😀語'])
vsplit
vertical resize 12
call matchadd('Conceal', '[a-d]*e', 10, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
call cursor(2, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=nv
set lcs=conceal:#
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
call setline(1, ['theta lambda beta mu beta', 'hjbiejgdchicabfiedjegacae'])
call matchadd('Conceal', '\t', 5, -1, {'conceal': ''})
call matchadd('Search', 'bb*', 20)
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=n
set ts=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['語本😀本語', 'cfhbcehdjghibiadijeebabcdagedbfghiaaihecidhje', 'jhdfjdhgfhbeieccfgeccabceeidcdbibccieeahhedhi', 'ibgjc'])
call matchaddpos('Conceal', [[3, 3, 3]], 10, -1, {'conceal': ''})
call matchadd('Conceal', '[ \t]', 10, -1, {'conceal': 'X'})
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
call cursor(3, 5)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=n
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
call setline(1, ['	 zzz日	日yy日zzz	xx 日日日	yyzzz yyx日 zzz x 日 	xyy', 'yy日zzz', 'dggci'])
call matchaddpos('Conceal', [[3, 1, 3]], -1, -1, {'conceal': ''})
call matchadd('Conceal', 'e[a-z]', 10, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=n
set lcs=conceal:~
set nowrap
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
call setline(1, ['alpha	beta	alpha beta		gamma	'])
vsplit
vertical resize 20
call matchadd('Conceal', '[aeiou]', -1, -1, {'conceal': '·'})
call matchadd('Conceal', '[ \t][ \t]', 10, -1, {'conceal': 'ab'})
call matchadd('Search', 'xx', 5)
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=nvic
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ccdcjbebcfhdacdhggjgcjehj'])
call matchaddpos('Conceal', [[1, 7, 4]], 10, -1, {'conceal': '+'})
call matchaddpos('Conceal', [[1, 7, 3]], -1, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=n
set lcs=conceal:~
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
call setline(1, ['alpha	alpha	beta	delta	gamma	', 'gamma beta alpha eta epsi', 'xzzzyyzzzx x'])
vsplit
vertical resize 40
call matchaddpos('Conceal', [[2, 9, 2]], 10, -1, {'conceal': '日'})
call matchadd('Conceal', 'alpha', 10, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
call cursor(3, 44)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=nv
set sbr=+
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['語語é😀語é日é語本bc😀a日é日a本bc本本語éa本😀bc😀ébcé😀éé日日本a😀a語', 'alpha zeta theta gamma mu kappa epsilon kappa', 'gamma gamma	', '日日 x日日zzzzzzyyzzzxxzzzzzz x		x	日zzz	日 yy日xx	zzz'])
call matchadd('Conceal', '.', 0, -1, {'conceal': 'X'})
call matchaddpos('Conceal', [[4, 12, 3]], 0, -1, {'conceal': 'X'})
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=nv
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' xzzzxx yyxzzzxxzzzzzzzzz yy yy	   x  zzzx		x'])
vsplit
vertical resize 20
call matchadd('Conceal', '[aeiou]', -1, -1, {'conceal': '日'})
call matchadd('Conceal', '[a-d]*e', 10, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=n
set lcs=conceal:~
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x yy日', 'bhfbaecghebjicijdifaffdaa', ' xzzz	zzz	zzz', 'gamma'])
call matchadd('Conceal', 'alpha', 10, -1, {'conceal': ''})
call matchadd('Conceal', '[ \t][ \t]', 10, -1, {'conceal': 'ab'})
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gheaicgicfbf'])
vsplit
vertical resize 20
call matchadd('Conceal', 'gamma [a-z]', 10, -1, {'conceal': '日'})
call matchadd('Conceal', '\t', 10, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=
set lcs=conceal:#
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma		', 'lambda delta iota delta gamma delta iota beta', '本日本é😀語語日日é語😀本日本日本ééa日éé語a😀a語本日é本é語語😀abc本本日bc日'])
vsplit
vertical resize 40
call matchadd('Conceal', 'bb*', 10, -1, {'conceal': '+'})
call matchadd('Conceal', 'a[a-z]', 5, -1, {'conceal': 'X'})
let g:r = []
normal! gg0
call cursor(2, 12)
call add(g:r, Where())
call cursor(2, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=nvic
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta mu mu epsilon delta lambda beta alpha de'])
call matchadd('Conceal', '[ \t]', 0, -1, {'conceal': '日'})
call matchadd('Conceal', 'e[a-z]', -1, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=nvic
set lcs=conceal:~
set nowrap
set nu
set list
set ts=8
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['éa日語a日a本bc語語bc本😀日é本😀é😀本語😀ébcbc語本日😀語é😀語語bc本😀aé', 'beta lambda beta lambda g', 'dgceaebdefhecjfgaaehdejbcaebfbibeaifficcgbdej', ' x日zzz'])
call matchadd('Conceal', 'ab', 10, -1, {'conceal': '·'})
call matchadd('Conceal', 'ab', 0, -1, {'conceal': ''})
call matchadd('Conceal', 'xx', -1, -1, {'conceal': 'X'})
call matchadd('Search', 'xx', 5)
let g:r = []
normal! gg0
call cursor(3, 12)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=nvic
set lcs=conceal:#
set ts=4
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['é本語本語本bcé😀é😀', 'dbieg', 'gamma delta	gamma		delta	gamma gamma alpha delta	'])
vsplit
vertical resize 40
call matchadd('Conceal', '.', -1, -1, {'conceal': 'X'})
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=nv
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
call setline(1, ['caiie', 'gamma	', 'zzz zzz	zzzxzzzx日 xx日	 	 ', 'hhhdahajcjbebfdaaefiajfcc'])
call matchadd('Conceal', 'e[a-z]', -1, -1, {'conceal': 'ab'})
call matchadd('Conceal', 'e[a-z]', -1, -1, {'conceal': 'X'})
call matchaddpos('Conceal', [[1, 1, 4]], 5, -1, {'conceal': '+'})
let g:r = []
normal! gg0
call cursor(2, 44)
call add(g:r, Where())
call cursor(4, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['adjccfcfjjgb', 'fhbhcadddbbjidfdbfjeihajfbjiiehccfijfhhidagbd', 'x	日 yyzzzzzz'])
call matchadd('Conceal', 'gamma [a-z]', 10, -1, {'conceal': 'ab'})
let g:r = []
normal! gg0
call cursor(3, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=
set nowrap
set cul
set ts=4
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cgaifhgaehhjididdcfdgcdbj'])
vsplit
vertical resize 12
call matchadd('Conceal', '\d\d', 0, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=nvic
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha'])
vsplit
vertical resize 20
call matchaddpos('Conceal', [[1, 4, 2]], 10, -1, {'conceal': '+'})
call matchadd('Conceal', 'alpha', 10, -1, {'conceal': '·'})
call matchadd('Conceal', 'alpha', 5, -1, {'conceal': 'ab'})
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=nvic
set list
set sbr=+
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
call setline(1, ['bcxbcxxxéxax', 'delta		gamma	'])
vsplit
vertical resize 12
call matchadd('Conceal', '[a-d]*e', 10, -1, {'conceal': '日'})
call matchadd('Conceal', 'a[a-z]', 10, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(2, 44)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=n
set lcs=conceal:~
set cul
set ts=3
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['theta'])
vsplit
vertical resize 20
call matchadd('Conceal', '日', 5, -1, {'conceal': '日'})
call matchadd('Conceal', '.', 10, -1, {'conceal': '+'})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=nvic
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
call setline(1, ['gfcaadhihjjb', 'theta alpha iota kappa iota epsilon beta thet', 'delta		alpha		gamma	delta delta alpha		gamma	', 'hjbja'])
call matchadd('Conceal', 'a[a-z]', -1, -1, {'conceal': '·'})
call matchadd('Conceal', 'gamma [a-z]', 10, -1, {'conceal': 'X'})
call matchadd('Conceal', '[ \t]', 0, -1, {'conceal': '日'})
call matchadd('Search', 'a[a-z]', 20)
let g:r = []
normal! gg0
call cursor(3, 30)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=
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
call setline(1, ['alpha '])
call matchadd('Conceal', 'xx', 5, -1, {'conceal': '·'})
call matchadd('Conceal', '\d\d', -1, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=n
set lcs=conceal:·
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['edjicbifahcc', 'jagjgjbaggajjgdbebhhfegaf', ' 日 xx xx 	xzzzzzz  zzzxxyy日日xyy日yy		yyzzzyyx日'])
call matchadd('Conceal', '.', 0, -1, {'conceal': '+'})
let g:r = []
normal! gg0
call cursor(2, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=n
set nowrap
set sbr=+
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['fhgedcjegcih', '語本😀abc語😀bca😀', 'beta	'])
call matchaddpos('Conceal', [[1, 8, 4]], 5, -1, {'conceal': 'X'})
call matchaddpos('Conceal', [[3, 2, 2]], 10, -1, {'conceal': 'X'})
call matchadd('Search', 'e[a-z]', 5)
let g:r = []
normal! gg0
call cursor(3, 5)
call add(g:r, Where())
call cursor(3, 5)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=nvic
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
call setline(1, ['theta mu eta', 'abca語'])
call matchadd('Conceal', 'ab', 10, -1, {'conceal': ''})
call matchadd('Conceal', '[ \t][ \t]', 0, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(2, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=n
set lcs=conceal:·
set cul
set ts=2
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
call setline(1, ['日😀éaébc本éé語本', 'delta delta		'])
call matchadd('Conceal', 'xx', 0, -1, {'conceal': 'ab'})
call matchadd('Conceal', 'e[a-z]', -1, -1, {'conceal': '+'})
let g:r = []
normal! gg0
call cursor(2, 5)
call add(g:r, Where())
call cursor(2, 12)
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
call cursor(2, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=n
set ts=4
set sbr=↪ 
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
call setline(1, ['gcebcbhgebegghachheafghbeigedaabfidaciheaaiea', 'dgbjiejdbegajcaddgghaciagagefgadfbdcffefehghg', 'delta	delta	delta		gamma gamma gamma	gamma	alpha		', 'dgaifbajeiad'])
vsplit
vertical resize 20
call matchadd('Conceal', 'ab', 5, -1, {'conceal': ''})
call matchadd('Conceal', 'gamma [a-z]', 0, -1, {'conceal': ''})
call matchadd('Search', 'e[a-z]', 20)
let g:r = []
normal! gg0
call cursor(3, 30)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
call cursor(3, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=
set lcs=conceal:#
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['epsilon alpha alpha epsil'])
vsplit
vertical resize 40
call matchaddpos('Conceal', [[1, 6, 4]], 5, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=nv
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
call setline(1, ['hefbfgggaaidigaehhjghgagacgbdbgfgaabgbjbhfejc', 'jcgijhcafbce', 'yyyyzzzzzzxx'])
call matchadd('Conceal', '[a-d]*e', 5, -1, {'conceal': '日'})
call matchaddpos('Conceal', [[3, 2, 2]], 5, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(3, 30)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
call cursor(2, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=
set lcs=conceal:#
set ts=4
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['theta', '日x 	yyx 日日zzz 日  zzzx yyzzz', 'diajheeafdeg'])
call matchadd('Conceal', 'alpha', -1, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(3, 30)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(3, 44)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=nv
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
call setline(1, [' 	yy 日 日zzz	日yy	日xxyy yy日zzzx日 		   	日yyx x	zzz', '	zzzyyyy日x日x 日日yyyy	yyyy ', 'bjgjfjahgfjb'])
vsplit
vertical resize 20
call matchadd('Conceal', 'xx', -1, -1, {'conceal': 'ab'})
call matchadd('Conceal', 'bb*', 5, -1, {'conceal': 'ab'})
call matchaddpos('Conceal', [[3, 3, 1]], -1, -1, {'conceal': ''})
call matchadd('Search', '[aeiou]', 5)
let g:r = []
normal! gg0
call cursor(2, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=n
set lcs=conceal:#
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
call setline(1, ['mu alpha mu kappa kappa l', '😀a日bc語日😀é日😀本😀a😀é日bc日😀bc😀é'])
vsplit
vertical resize 40
call matchaddpos('Conceal', [[1, 8, 4]], 0, -1, {'conceal': 'ab'})
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(2, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['本aé日a本語日a😀éa', 'xx	zzz', 'zzzyyzzzzzzyy日日 	x xyy	yy日	日日 zzzyyyy	zzz zzz', 'bggeebiicebg'])
vsplit
vertical resize 40
call matchadd('Conceal', '日', 10, -1, {'conceal': 'ab'})
let g:r = []
normal! gg0
call cursor(2, 44)
call add(g:r, Where())
call cursor(3, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=n
set cul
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
call setline(1, ['delta		delta	delta	alpha	gamma	gamma	delta	gamma	', 'jgdca'])
call matchadd('Conceal', '\t', 0, -1, {'conceal': 'X'})
let g:r = []
normal! gg0
call cursor(1, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=n
set nowrap
set nu
set cul
set bri
set ts=8
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta	beta beta		delta	alpha	', 'mu zeta mu iota iota eta zeta delta iota epsi', '日xzzz日xzzz	zzz', 'fjhbbaedgiajhhacdjideaeefgachdaffccbffbidjged'])
vsplit
vertical resize 20
call matchadd('Conceal', 'ab', 0, -1, {'conceal': ''})
call matchadd('Conceal', '.', 5, -1, {'conceal': 'X'})
call matchadd('Search', 'a[a-z]', 5)
let g:r = []
normal! gg0
call cursor(4, 12)
call add(g:r, Where())
call cursor(3, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=
set ts=8
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['a日😀日日😀本日é😀a日aaa本a本😀語abc日本a😀a語😀語a日日本é😀語😀日本語aébc', 'é日abca本日😀bc日😀bc日語bcbc日語語語abc日本bc語日😀bc日😀日bc本語a', 'ahegfagdebfigifbecfbbgdfcbbedceadgfebjahhdbjb', '本é日語é'])
vsplit
vertical resize 40
call matchadd('Conceal', 'a[a-z]', 10, -1, {'conceal': 'X'})
call matchadd('Search', '\d\d', 5)
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=nv
set lcs=conceal:·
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
call setline(1, ['jcjbijfbebfaejcfffeiceifi'])
vsplit
vertical resize 40
call matchadd('Conceal', '[aeiou]', 10, -1, {'conceal': 'X'})
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=n
set nu
set ts=8
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['fbghbfjgahdajaahdjajcaeja'])
call matchadd('Conceal', 'gamma [a-z]', 0, -1, {'conceal': 'X'})
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=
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
call setline(1, ['zeta iota la', 'xxxéa', 'mu zeta epsi', 'jiejegeebiicdhgbejbdjdefd'])
vsplit
vertical resize 12
call matchaddpos('Conceal', [[1, 9, 2]], 10, -1, {'conceal': '日'})
let g:r = []
normal! gg0
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=nvic
set lcs=conceal:~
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
call setline(1, ['éa😀é日a日aéa😀😀語語a本éabc本日ébc', 'epsilon alph', 'a語語bc日😀é本aéé', 'zzzzzzzzz		日		日日	zzzzzzyy'])
vsplit
vertical resize 40
call matchadd('Conceal', '[ \t][ \t]', 5, -1, {'conceal': ''})
call matchadd('Conceal', '\d\d', 5, -1, {'conceal': 'ab'})
call matchadd('Conceal', '\d\d', -1, -1, {'conceal': '+'})
call matchadd('Search', '[a-d]*e', 5)
let g:r = []
normal! gg0
call cursor(1, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=nv
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha theta eta lambda io', 'alpha		beta ', 'yy	zzz 日 zzz', 'zzz zzz'])
call matchaddpos('Conceal', [[1, 2, 4]], 10, -1, {'conceal': '+'})
call matchaddpos('Conceal', [[1, 7, 1]], 0, -1, {'conceal': ''})
call matchaddpos('Conceal', [[1, 7, 3]], 5, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(2, 44)
call add(g:r, Where())
call cursor(3, 12)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=
set ts=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日x yyyyx 	 日', 'delta', 'kappa beta eta beta alpha', 'gejcbiffafjaadbgfcbgfabjbhdfbejfjjhdcfcaebgfi'])
call matchadd('Conceal', '[ \t]', 10, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(3, 2)
call add(g:r, Where())
call cursor(3, 30)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['jehdh', 'ceghgjjbcbhceibhfffbhhfcd', 'alpha lambda', 'hjjicjebbghjjbibgbhjcafhfahhjjjcahfbeghdhbiih'])
vsplit
vertical resize 20
call matchadd('Conceal', '[aeiou]', 0, -1, {'conceal': 'ab'})
call matchadd('Conceal', 'alpha', 0, -1, {'conceal': 'ab'})
let g:r = []
normal! gg0
call cursor(4, 1)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['jjafjiajabec', 'ajddfichadgdgchegjgahegbaebefchhfihbaiffgeihb', 'xxxxaéxxxxéxxxxxxxxxxxxxxééxbcxxxéaxbcéxxxbcx'])
vsplit
vertical resize 12
call matchadd('Conceal', '\d\d', 5, -1, {'conceal': '日'})
call matchadd('Conceal', '[ \t][ \t]', 10, -1, {'conceal': '日'})
call matchadd('Conceal', '[ \t][ \t]', 10, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(3, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=
set lcs=conceal:#
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['iota theta t'])
vsplit
vertical resize 12
call matchadd('Conceal', 'e[a-z]', 5, -1, {'conceal': 'ab'})
call matchadd('Conceal', '[a-d]*e', -1, -1, {'conceal': '日'})
call matchadd('Conceal', 'bb*', 0, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=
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
call setline(1, ['dhiejcdjhbbfdbjhbhjfjcigc'])
vsplit
vertical resize 40
call matchadd('Conceal', '日', 10, -1, {'conceal': '日'})
call matchadd('Conceal', '[ \t][ \t]', -1, -1, {'conceal': '日'})
call matchadd('Search', '[a-d]*e', 5)
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=n
set nowrap
set list
set bri
set ts=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日	zzzzzz		x 		yyyy		x日x日zzz', 'febebaaaieai'])
vsplit
vertical resize 40
call matchadd('Conceal', 'e[a-z]', 10, -1, {'conceal': 'ab'})
call matchadd('Conceal', 'ab', 0, -1, {'conceal': '+'})
let g:r = []
normal! gg0
call cursor(2, 44)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
call cursor(2, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=
set ts=3
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	 yyyy日日日	xx日yy zzzzzz	yy', 'fdjcgdgdchbhebiaegdeeafcfcchiffddechjjeigcjge', 'ahibf', 'epsilon iota theta iota t'])
call matchadd('Conceal', 'gamma [a-z]', 5, -1, {'conceal': 'X'})
let g:r = []
normal! gg0
call cursor(4, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=n
set lcs=conceal:~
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
call setline(1, ['gamma ', 'eieabaeeggidggfiehddadggihjaegdbjeffgbabfefac', 'lambda alpha zeta theta e', '	x	 xyyyyxyy日日  日zzz  日		'])
vsplit
vertical resize 20
call matchadd('Conceal', '\t', 10, -1, {'conceal': '+'})
call matchaddpos('Conceal', [[1, 5, 1]], -1, -1, {'conceal': ''})
call matchadd('Conceal', 'e[a-z]', 5, -1, {'conceal': '+'})
let g:r = []
normal! gg0
call cursor(2, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=nv
set lcs=conceal:~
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
call setline(1, ['yyzzzyyx	日日yyzzz 	yyx日日x ', '本a語bc', '	xzzz		日xxzzzxx 	zzzzzzzzz'])
vsplit
vertical resize 20
call matchadd('Conceal', '[ \t]', -1, -1, {'conceal': ''})
call matchadd('Search', 'gamma [a-z]', 20)
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(3, 30)
call add(g:r, Where())
call cursor(2, 12)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=
set lcs=conceal:·
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['yyyyzzzyyyy	 zzzzzzzzz		zzz日zzzzzzyyx			zzz x', 'iihbaccfadii', 'xxyy	日x x  日	zzzzzz	日zzz ', 'gamma delta '])
call matchadd('Conceal', '\t', 10, -1, {'conceal': 'X'})
call matchadd('Search', 'ab', 20)
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=nv
set nu
set list
set sbr=↪ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bjccgfdediah', 'ijecjejheahd'])
vsplit
vertical resize 12
call matchadd('Conceal', 'alpha', -1, -1, {'conceal': '+'})
call matchadd('Conceal', '[aeiou]', 10, -1, {'conceal': ''})
call matchadd('Search', '.', 20)
let g:r = []
normal! gg0
call cursor(2, 5)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=n
set lcs=conceal:#
set cul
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
call setline(1, ['zeta zeta la', 'gamma	delta	delta beta	gamma	beta alpha	alpha	'])
vsplit
vertical resize 40
call matchaddpos('Conceal', [[1, 7, 3]], 10, -1, {'conceal': '日'})
call matchadd('Conceal', '\d\d', 10, -1, {'conceal': '+'})
call matchadd('Conceal', '日', -1, -1, {'conceal': '+'})
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=n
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
call setline(1, ['日a😀a本', 'ijdabbhhbggciieageaficghggjabagfjcecbcfabejcj', 'hgdbihjabjaicddjcfeedhigg'])
call matchadd('Conceal', 'a[a-z]', 10, -1, {'conceal': 'ab'})
call matchadd('Conceal', 'gamma [a-z]', -1, -1, {'conceal': ''})
call matchadd('Conceal', 'bb*', 0, -1, {'conceal': 'ab'})
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(3, 2)
call add(g:r, Where())
call cursor(3, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=nv
set nu
set cul
set sbr=↪ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['mu zeta mu eta lambda del'])
call matchadd('Conceal', '日', 5, -1, {'conceal': ''})
call matchaddpos('Conceal', [[1, 6, 3]], 5, -1, {'conceal': '·'})
call matchadd('Conceal', 'e[a-z]', 10, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=n
set ts=3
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
call setline(1, ['axxxxxxbcxbcbcxaxxxxxxxxxxxxxxxxxxxbcébcxxabc'])
call matchadd('Conceal', '[a-d]*e', 10, -1, {'conceal': '日'})
call matchadd('Conceal', '[a-d]*e', 0, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=nvic
set lcs=conceal:·
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta	'])
call matchadd('Conceal', '.', 0, -1, {'conceal': '日'})
call matchadd('Conceal', '[a-d]*e', 5, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(1, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x		yy'])
vsplit
vertical resize 20
call matchadd('Conceal', '[ \t]', 10, -1, {'conceal': '日'})
call matchadd('Conceal', '[a-d]*e', 10, -1, {'conceal': '+'})
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=nv
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ijichdejeihjgjagaffeefgibehbebfibafgcdfjdebah', ' 	yyyyx日	x	日		日  yy日	日yy '])
call matchadd('Conceal', 'ab', 10, -1, {'conceal': 'ab'})
call matchadd('Search', '[aeiou]', 5)
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=nv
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
call setline(1, ['kappa', '語bc本a語日本😀語語本', 'beta	beta	delta	delta delta delta delta		beta	', 'gamma	delta		'])
call matchaddpos('Conceal', [[2, 10, 3]], 10, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(4, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=n
set lcs=conceal:·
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
call setline(1, ['a語bc本é本本語aaa', 'delta delta iota kappa epsilon zeta kappa kap', '語本aé本é日aaa日本日日abc本é日本😀語日本', 'deafd'])
call matchadd('Conceal', 'ab', -1, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(3, 44)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=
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
call setline(1, ['alpha zeta epsilon eta beta kappa delta alpha'])
vsplit
vertical resize 40
call matchadd('Conceal', 'alpha', 10, -1, {'conceal': 'ab'})
call matchadd('Conceal', '\d\d', -1, -1, {'conceal': 'ab'})
let g:r = []
normal! gg0
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=
set lcs=conceal:~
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
call setline(1, ['zeta beta theta delta lambda lambda delta mu ', 'lambda beta zeta kappa ep', 'epsil'])
vsplit
vertical resize 40
call matchaddpos('Conceal', [[3, 3, 3]], 5, -1, {'conceal': '+'})
call matchadd('Conceal', '[ \t]', 10, -1, {'conceal': ''})
call matchadd('Search', 'gamma [a-z]', 5)
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=
set lcs=conceal:~
set nowrap
set nu
set sbr=↪ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['lambda lambda gamma alpha iota kappa lambda e', 'mu mu zeta theta eta alph', 'ceacg'])
vsplit
vertical resize 40
call matchadd('Conceal', '.', -1, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(3, 30)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=
set ts=4
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma		'])
vsplit
vertical resize 40
call matchadd('Conceal', '日', 5, -1, {'conceal': ''})
call matchadd('Conceal', '日', 5, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=nvic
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
call setline(1, ['gamma	'])
call matchadd('Conceal', 'xx', -1, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=
set ts=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['xbcxé', 'dihadecjbhfhajibiagdejgbibabbdaiiahdcififbfcd', 'xbcxxbcbcébc', '	yyzzzx x	 x zzzyy	zzzx	 xxzzzx zzz xx	yyyyx	'])
vsplit
vertical resize 12
call matchadd('Conceal', 'e[a-z]', -1, -1, {'conceal': '·'})
call matchadd('Conceal', '[ \t]', -1, -1, {'conceal': '日'})
call matchadd('Search', '日', 20)
let g:r = []
normal! gg0
call cursor(3, 5)
call add(g:r, Where())
call cursor(3, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=
set lcs=conceal:~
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
call setline(1, ['delta		'])
call matchaddpos('Conceal', [[1, 3, 4]], 5, -1, {'conceal': ''})
call matchadd('Conceal', '\t', -1, -1, {'conceal': ''})
call matchaddpos('Conceal', [[1, 7, 1]], 5, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=nvic
set ts=3
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['語日本本語本bc本語bc😀😀語a日aé日bc日語a', 'x日x日xzzz	    yy zzz日x	xzzz日zzzxxyyyyyy日日xzzz '])
vsplit
vertical resize 12
call matchaddpos('Conceal', [[2, 13, 3]], 0, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['éxééxbcxéaxaxxxxbcxaééxxxxxxxxxxxxxxaxxxxbcaa'])
vsplit
vertical resize 12
call matchadd('Conceal', 'bb*', 10, -1, {'conceal': '日'})
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=nvic
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['jbdjg', 'gamma gamma eta mu iota iota delta eta delta '])
call matchadd('Conceal', '\t', 10, -1, {'conceal': ''})
call matchadd('Search', '[a-d]*e', 20)
let g:r = []
normal! gg0
call cursor(2, 5)
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=n
set lcs=conceal:·
set ts=3
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['hdadhegfbfgh', 'é本語é語日😀語é😀a語', 'ihjcdjichcdd', 'bfefefeahfce'])
vsplit
vertical resize 40
call matchadd('Conceal', '[a-d]*e', 5, -1, {'conceal': 'ab'})
call matchadd('Conceal', '[aeiou]', 10, -1, {'conceal': 'X'})
let g:r = []
normal! gg0
call cursor(2, 44)
call add(g:r, Where())
call cursor(2, 12)
call add(g:r, Where())
call cursor(3, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=n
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
call setline(1, ['beta		', '😀bc😀語é語語a本語a'])
call matchadd('Conceal', '[a-d]*e', 10, -1, {'conceal': 'ab'})
call matchadd('Conceal', '[ \t]', 10, -1, {'conceal': '+'})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=
set nowrap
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
call setline(1, ['本bc😀é'])
call matchadd('Conceal', '.', 5, -1, {'conceal': '+'})
call matchadd('Conceal', '[a-d]*e', 0, -1, {'conceal': 'X'})
call matchaddpos('Conceal', [[1, 1, 3]], -1, -1, {'conceal': 'ab'})
call matchadd('Search', 'xx', 5)
let g:r = []
normal! gg0
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=nvic
set nowrap
set sbr=↪ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zzzx  	yyxyy', 'gcjgfhicbgjdijdghjacbafda'])
vsplit
vertical resize 20
call matchadd('Conceal', 'gamma [a-z]', 5, -1, {'conceal': 'ab'})
let g:r = []
normal! gg0
call cursor(1, 44)
call add(g:r, Where())
call cursor(2, 5)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=n
set lcs=conceal:~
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
call setline(1, ['delta		gamma	', '日yy日xx  zzzxxxyy	zzzzzz日zzz'])
call matchaddpos('Conceal', [[2, 1, 8]], 5, -1, {'conceal': 'X'})
call matchadd('Conceal', 'alpha', 10, -1, {'conceal': ''})
call matchadd('Search', 'xx', 20)
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=nv
set nowrap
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
call setline(1, ['delta ', 'iota kappa g', 'gjcbb', 'kappa lambda alpha beta kappa eta kappa eta l'])
vsplit
vertical resize 12
call matchadd('Conceal', 'bb*', 0, -1, {'conceal': '·'})
call matchadd('Conceal', 'bb*', 10, -1, {'conceal': 'ab'})
call matchadd('Conceal', '[aeiou]', 0, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where())
call cursor(4, 2)
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=n
set lcs=conceal:~
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta alpha lambda beta alpha epsilon lambda i'])
vsplit
vertical resize 12
call matchadd('Conceal', 'alpha', 5, -1, {'conceal': ''})
call matchadd('Search', 'ab', 20)
let g:r = []
normal! gg0
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=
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
call setline(1, ['hdbgdaiebdjh', '😀語語bc語a本aé語é本語é日本日a本😀😀日本a', 'jaaedhhddgfacfhhdccgfigdj', 'lambda delta eta zeta alp'])
call matchaddpos('Conceal', [[1, 7, 4]], 10, -1, {'conceal': ''})
call matchadd('Conceal', '[ \t]', 0, -1, {'conceal': '+'})
call matchadd('Conceal', 'ab', 0, -1, {'conceal': '·'})
call matchadd('Search', '\d\d', 20)
let g:r = []
normal! gg0
call cursor(4, 1)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
call cursor(3, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=
set ts=2
set sbr=+
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bhebf'])
call matchaddpos('Conceal', [[1, 2, 2]], 10, -1, {'conceal': '·'})
call matchadd('Conceal', 'ab', -1, -1, {'conceal': ''})
call matchadd('Conceal', '[ \t]', 10, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=
set ts=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['xxx	x', 'gamma	gamma	', 'xxxéx', 'iota lambda beta beta delta kappa epsilon eps'])
call matchadd('Conceal', 'e[a-z]', 0, -1, {'conceal': '日'})
let g:r = []
normal! gg0
call cursor(2, 5)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call cursor(2, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=nvic
set list
set ts=8
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ddgbecdbbfgeadifjbhehhchc', 'a日aabcbcéa日é', 'lambda iota '])
call matchadd('Conceal', 'alpha', 10, -1, {'conceal': 'X'})
call matchadd('Conceal', '[a-d]*e', -1, -1, {'conceal': ''})
call matchadd('Conceal', '[a-d]*e', 10, -1, {'conceal': 'X'})
let g:r = []
normal! gg0
call cursor(3, 2)
call add(g:r, Where())
call cursor(2, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=nvic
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
call setline(1, ['ifjdc', 'éxxxééxxaxaxxééaaxbcxxéxxxééxéxaxxxaxéxxébcxé', 'agbijbbbaeajbgigeihffghdf'])
vsplit
vertical resize 40
call matchadd('Conceal', 'e[a-z]', 5, -1, {'conceal': '日'})
call matchaddpos('Conceal', [[2, 3, 3]], -1, -1, {'conceal': '+'})
call matchaddpos('Conceal', [[3, 5, 2]], 10, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(3, 44)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=n
set lcs=conceal:·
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
call setline(1, ['xzzzyyyyzzzx', 'delta		'])
vsplit
vertical resize 12
call matchadd('Conceal', '.', 10, -1, {'conceal': '日'})
call matchadd('Conceal', '\d\d', 10, -1, {'conceal': 'X'})
call matchadd('Conceal', '[ \t][ \t]', -1, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(2, 30)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(2, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=nvic
set lcs=conceal:~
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
call setline(1, ['cifcbbiafggh', 'dhfdd', '日語本a日😀é本日本本bca本😀日日a日bc語日本'])
call matchadd('Conceal', '[ \t]', 0, -1, {'conceal': ''})
call matchadd('Search', '[ \t]', 5)
let g:r = []
normal! gg0
call cursor(2, 12)
call add(g:r, Where())
call cursor(2, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=nv
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cjadd', 'theta'])
call matchaddpos('Conceal', [[1, 5, 1]], -1, -1, {'conceal': '+'})
call matchadd('Search', '[ \t]', 20)
let g:r = []
normal! gg0
call cursor(2, 5)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(2, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=nvic
set cul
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
call setline(1, ['zzz  xyyyy	x zzz 	yyxyyyy'])
vsplit
vertical resize 20
call matchadd('Conceal', 'xx', 0, -1, {'conceal': ''})
call matchadd('Conceal', '[ \t][ \t]', -1, -1, {'conceal': ''})
call matchadd('Conceal', 'xx', 0, -1, {'conceal': 'ab'})
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=nv
set sbr=↪ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['abgjd', 'fhhcfabcgjibeiifiahjedcgc'])
call matchadd('Conceal', 'ab', 10, -1, {'conceal': '·'})
call matchadd('Conceal', 'a[a-z]', 10, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(2, 5)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=n
set ts=4
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['本本語a語bc😀日aé語', 'beta	beta	beta	delta	delta		', 'bc😀a日日本日ébcbc日本語a😀éé😀bc😀語', '😀éébc日語本😀a😀😀日bca😀😀語éé語bc日'])
call matchadd('Conceal', 'gamma [a-z]', 5, -1, {'conceal': '·'})
call matchadd('Conceal', '[aeiou]', 0, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=nv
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
call setline(1, ['ghjja', 'eta iota bet', 'ggdgbcjcacdeiaiijaddbihbafebbdcjhbbijfhcihdjb', 'djcebjbgdaaddfbahggfffifacejjajhfgeejfeebggcd'])
call matchadd('Conceal', '[aeiou]', 10, -1, {'conceal': ''})
call matchadd('Conceal', 'a[a-z]', 10, -1, {'conceal': 'ab'})
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=nvic
set nowrap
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
call setline(1, ['日本語éé', 'delta beta		gamma	delta	gamma		alpha alpha	beta		'])
call matchadd('Conceal', '\t', 10, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
call cursor(2, 12)
call add(g:r, Where())
call cursor(2, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=
set lcs=conceal:#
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
call setline(1, ['eta b', 'gamma	delta	', 'jdggiijjhgbb'])
call matchadd('Conceal', '[ \t][ \t]', 5, -1, {'conceal': ''})
call matchaddpos('Conceal', [[2, 5, 1]], 10, -1, {'conceal': 'X'})
call matchaddpos('Conceal', [[1, 4, 2]], 0, -1, {'conceal': 'X'})
call matchadd('Search', '日', 20)
let g:r = []
normal! gg0
call cursor(3, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=nv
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
call setline(1, ['ieefgdhcdfbbabjebicdheaiebceghddfbaigcdfgjhej', 'hiebi'])
call matchadd('Conceal', '\t', 0, -1, {'conceal': '+'})
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=nv
set ts=3
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ihhhjfeciife', 'hfbaffceeggg', ' zzz日日yy xzzz'])
vsplit
vertical resize 20
call matchaddpos('Conceal', [[3, 3, 2]], 5, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(3, 2)
call add(g:r, Where())
call cursor(2, 12)
call add(g:r, Where())
call cursor(3, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=
set lcs=conceal:~
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['epsil', 'beta '])
call matchadd('Conceal', 'alpha', 0, -1, {'conceal': 'X'})
call matchadd('Conceal', 'xx', -1, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(2, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=nv
set lcs=conceal:#
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha', 'x zzz', 'alpha	beta beta ', 'icbihecciejbbicacdbhaaach'])
vsplit
vertical resize 20
call matchadd('Conceal', '.', 10, -1, {'conceal': 'ab'})
call matchadd('Conceal', '.', 10, -1, {'conceal': '+'})
let g:r = []
normal! gg0
call cursor(2, 5)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=nvic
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
call setline(1, [' zzzx日xxyyyy日zzz	xyy xyyx', 'hceec'])
vsplit
vertical resize 40
call matchadd('Conceal', '\d\d', 10, -1, {'conceal': '+'})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bcxxxxxéxxaxaxxbcxxéaxxaa', '		x	xyyzzzyyzzz		zzzxzzz	', 'xzzz	xyy 	xxyy	xyyzzz		xxx	x  yy	zzzxzzzzzz yy'])
call matchadd('Conceal', 'gamma [a-z]', 10, -1, {'conceal': '日'})
call matchaddpos('Conceal', [[1, 7, 1]], 10, -1, {'conceal': '日'})
call matchadd('Search', 'e[a-z]', 20)
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=n
set lcs=conceal:#
set nu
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
call setline(1, ['yyyyyyzzzxyyyy zzz日zzzx yy', 'beta		alpha gamma beta		alpha		delta		gamma	beta	'])
vsplit
vertical resize 40
call matchaddpos('Conceal', [[2, 7, 3]], 5, -1, {'conceal': '·'})
call matchadd('Conceal', 'e[a-z]', -1, -1, {'conceal': '+'})
call matchadd('Search', 'gamma [a-z]', 20)
let g:r = []
normal! gg0
call cursor(2, 12)
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=
set lcs=conceal:·
set ts=4
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本é語😀é語本本😀😀😀a日本語éa本bc語a本😀', 'eaifhghgjjidjcgagahafcggb', 'xyyzzzyy		 zzz	日 zzz日	 yyx日xzzzyyzzz日zzz	x	yy'])
call matchadd('Conceal', 'bb*', 10, -1, {'conceal': ''})
call matchadd('Conceal', 'alpha', 10, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=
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
call setline(1, ['		zzz日 yy日 日 日yyx				yy zzz	 zzzyy  	日 zzzxyy', 'delta	beta		delta		beta		alpha	gamma	gamma delta		', '日 日	日', 'bacejdcahibidhfegacigdefc'])
vsplit
vertical resize 12
call matchadd('Conceal', 'ab', 10, -1, {'conceal': 'X'})
call matchadd('Conceal', 'ab', -1, -1, {'conceal': '·'})
call matchadd('Conceal', 'bb*', 10, -1, {'conceal': 'ab'})
call matchadd('Search', 'ab', 5)
let g:r = []
normal! gg0
call cursor(3, 2)
call add(g:r, Where())
call cursor(3, 12)
call add(g:r, Where())
call cursor(4, 30)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=n
set lcs=conceal:#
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
call setline(1, ['gjhfdaageecd', 'alpha	gamma		delta	alpha ', 'ejfbcbcfhbddeeiggcgeddcee', 'hijccjjeghchgacdgjehdiebjejijiebdhajedbehhjef'])
vsplit
vertical resize 40
call matchaddpos('Conceal', [[2, 9, 2]], 10, -1, {'conceal': '·'})
call matchaddpos('Conceal', [[3, 6, 1]], 0, -1, {'conceal': ''})
call matchadd('Conceal', 'e[a-z]', 5, -1, {'conceal': '+'})
let g:r = []
normal! gg0
call cursor(3, 30)
call add(g:r, Where())
call cursor(3, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=n
set lcs=conceal:~
set nowrap
set ts=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta		beta		beta		alpha delta		delta	alpha	alpha		', 'ggfahdbefcgbifgdafggjdbgi'])
vsplit
vertical resize 20
call matchadd('Conceal', '[aeiou]', 10, -1, {'conceal': 'ab'})
call matchadd('Conceal', 'ab', 5, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=
set lcs=conceal:·
set cul
set list
set bri
set ts=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['iccgd', '語語語bc本😀日😀日日é😀é日😀日é😀bcbc😀a日é😀日é本日bca本語a日本😀abca', 'bgadddaieihedjifhejjhdjfjefgdjfaejeeebhbfejag', 'zeta kappa mu gamma eta z'])
vsplit
vertical resize 12
call matchadd('Conceal', 'alpha', 0, -1, {'conceal': ''})
call matchadd('Conceal', '日', 0, -1, {'conceal': 'X'})
call matchadd('Conceal', '[ \t]', 10, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
call cursor(3, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=nvic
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
call setline(1, ['fdbfffeibjajjhbhgejgccchc'])
vsplit
vertical resize 12
call matchadd('Conceal', 'e[a-z]', 10, -1, {'conceal': 'X'})
call matchaddpos('Conceal', [[1, 5, 2]], -1, -1, {'conceal': '日'})
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=
set nu
set ts=8
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta		delta	delta	alpha	', 'xxxxbcxéxabc'])
vsplit
vertical resize 20
call matchadd('Conceal', '[aeiou]', 10, -1, {'conceal': '日'})
call matchadd('Conceal', 'xx', 5, -1, {'conceal': '+'})
let g:r = []
normal! gg0
call cursor(2, 30)
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=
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
call setline(1, ['gamma alpha	'])
vsplit
vertical resize 12
call matchadd('Conceal', 'bb*', 0, -1, {'conceal': 'X'})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=nvic
set lcs=conceal:#
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['jfcdbegecdbejggbjbageeade', 'yyzzz', 'yy			xyyx	yyxxyy  x	yy x ', 'addeg'])
vsplit
vertical resize 20
call matchadd('Conceal', '[aeiou]', 0, -1, {'conceal': '日'})
let g:r = []
normal! gg0
call cursor(4, 5)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
call cursor(3, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=nvic
set lcs=conceal:#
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
call setline(1, ['cegdh', ' yy	zzz'])
vsplit
vertical resize 40
call matchadd('Conceal', 'bb*', 0, -1, {'conceal': 'ab'})
call matchadd('Conceal', 'gamma [a-z]', 10, -1, {'conceal': '+'})
call matchadd('Conceal', 'ab', 5, -1, {'conceal': '·'})
call matchadd('Search', 'bb*', 5)
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(2, 5)
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=nvic
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gadeg', 'delta ', 'jeeeddffejeb'])
vsplit
vertical resize 40
call matchadd('Conceal', 'e[a-z]', 10, -1, {'conceal': 'ab'})
call matchadd('Conceal', '\t', 5, -1, {'conceal': '日'})
call matchadd('Conceal', 'gamma [a-z]', -1, -1, {'conceal': 'ab'})
call matchadd('Search', '\t', 5)
let g:r = []
normal! gg0
call cursor(3, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=
set list
set ts=8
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
call setline(1, ['iota eta the', 'yy 日 zzzyyxzzz'])
vsplit
vertical resize 40
call matchadd('Conceal', 'xx', 0, -1, {'conceal': ''})
call matchadd('Conceal', '[ \t][ \t]', 5, -1, {'conceal': '+'})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(2, 30)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=
set lcs=conceal:·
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
call setline(1, ['icegiejhdfdh'])
vsplit
vertical resize 20
call matchadd('Conceal', '[a-d]*e', 10, -1, {'conceal': 'X'})
call matchadd('Conceal', '.', 0, -1, {'conceal': 'ab'})
call matchaddpos('Conceal', [[1, 3, 3]], -1, -1, {'conceal': ''})
call matchadd('Search', 'ab', 5)
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha	', 'delta ', 'mu gamma mu '])
vsplit
vertical resize 20
call matchadd('Conceal', 'gamma [a-z]', 10, -1, {'conceal': '+'})
call matchadd('Conceal', '[a-d]*e', 10, -1, {'conceal': 'X'})
call matchadd('Conceal', '日', 10, -1, {'conceal': '+'})
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(2, 30)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=nvic
set lcs=conceal:~
set nowrap
set ts=3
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
call setline(1, ['bjidcggcddif', 'x	xyy', 'ccdcjgififcc', '日zzzx'])
vsplit
vertical resize 40
call matchadd('Conceal', '[ \t][ \t]', -1, -1, {'conceal': ''})
call matchadd('Conceal', '[ \t][ \t]', 5, -1, {'conceal': '+'})
call matchaddpos('Conceal', [[4, 7, 1]], -1, -1, {'conceal': 'ab'})
let g:r = []
normal! gg0
call cursor(3, 12)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=n
set list
set ts=4
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta		delta '])
call matchaddpos('Conceal', [[1, 1, 2]], 10, -1, {'conceal': '+'})
call matchadd('Conceal', '[aeiou]', 10, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=nvic
set cul
set ts=4
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['iajjehfibfjjdaefjdibifjgj', 'gamma		beta delta beta alpha	'])
vsplit
vertical resize 12
call matchadd('Conceal', 'e[a-z]', 10, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(2, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=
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
call setline(1, ['jficf', 'bc日é本本😀本ébc本語é語abc語本語語éaa', 'alpha	delta delta		beta gamma alpha delta delta	', 'lambd'])
call matchadd('Conceal', '.', 5, -1, {'conceal': '·'})
call matchadd('Conceal', 'gamma [a-z]', 0, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(4, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=
set lcs=conceal:~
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
call setline(1, ['beta	delta	gamma		', 'abcxaééééxbcxxéxéaaéxbcbcxxxxxbcxéxxéxbcxxxxx', 'hjhicijaghhaehbheejfiheeb', 'beta alpha beta		'])
vsplit
vertical resize 20
call matchadd('Conceal', 'gamma [a-z]', 0, -1, {'conceal': '日'})
call matchadd('Conceal', '.', -1, -1, {'conceal': '+'})
call matchadd('Conceal', '[a-d]*e', 5, -1, {'conceal': ''})
call matchadd('Search', '[a-d]*e', 5)
let g:r = []
normal! gg0
call cursor(4, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=nvic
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
call setline(1, ['ahfbijcfbjcgebicbehjaiijc', '日a😀bcbcbc本本語'])
call matchadd('Conceal', 'gamma [a-z]', -1, -1, {'conceal': 'ab'})
call matchadd('Conceal', 'xx', 5, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=n
set lcs=conceal:·
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cbegdiifehgcibjdajiejbhhh', '	xzzz xyyzzz'])
call matchadd('Conceal', '日', 10, -1, {'conceal': '+'})
call matchadd('Conceal', '[a-d]*e', 5, -1, {'conceal': '·'})
call matchaddpos('Conceal', [[2, 4, 3]], 10, -1, {'conceal': '日'})
let g:r = []
normal! gg0
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=
set sbr=+
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma	delta	', 'aabc😀😀本語語😀語日'])
call matchadd('Conceal', 'a[a-z]', 0, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(2, 12)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=
set sbr=+
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta delta	gamma		gamma	alpha '])
call matchadd('Conceal', '[ \t][ \t]', 5, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zeta alpha eta gamma alph', 'alpha	alpha '])
vsplit
vertical resize 40
call matchadd('Conceal', '.', -1, -1, {'conceal': '日'})
call matchadd('Conceal', 'ab', 10, -1, {'conceal': '日'})
call matchadd('Conceal', 'a[a-z]', 10, -1, {'conceal': '日'})
call matchadd('Search', '[ \t][ \t]', 20)
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=
set lcs=conceal:#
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
call setline(1, ['acbifjbhhiebejjjahhjdehiebbghjjggejfidgcjaeda', '  zzz日 日	zzzyyx 日日yy	yy	日', 'bc本😀é'])
call matchadd('Conceal', '.', 10, -1, {'conceal': '·'})
call matchadd('Conceal', 'gamma [a-z]', 5, -1, {'conceal': 'ab'})
let g:r = []
normal! gg0
call cursor(1, 44)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call cursor(3, 2)
call add(g:r, Where())
call cursor(3, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=n
set nowrap
set cul
set ts=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['theta beta mu lambda lambda kappa epsilon mu ', 'zzzxx 	 日 yyxzzzyyzzzxx x日  zzzzzzzzzx日xzzzx	', '本bca日é本éa日語bca😀😀本é日日😀語日本a日本a😀日本😀日本a語語bcbca語語😀'])
vsplit
vertical resize 12
call matchadd('Conceal', '\t', 0, -1, {'conceal': ''})
call matchadd('Conceal', '.', 10, -1, {'conceal': 'ab'})
call matchadd('Conceal', 'gamma [a-z]', 0, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(3, 44)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dedjegfdehjdebejjdbbhhjdi', 'befcbgfgibcfdgegcbffhdcgh'])
vsplit
vertical resize 12
call matchadd('Conceal', 'gamma [a-z]', -1, -1, {'conceal': 'X'})
call matchadd('Conceal', '\d\d', 5, -1, {'conceal': '+'})
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=
set lcs=conceal:#
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ahbdagbjjjcbjgfhdggegcegcdbiibjejaehgbadcjaie', 'yy	日yyxzzzyyyyzzz日x	日日yyyy zzz日 yy	xyyx	日yyyy'])
call matchadd('Conceal', 'bb*', 0, -1, {'conceal': 'ab'})
call matchadd('Conceal', 'xx', 10, -1, {'conceal': '·'})
call matchadd('Conceal', '\t', 5, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=nv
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
call setline(1, ['jafedbfagcafegigieefgefba', '語日ébc語日aé😀bc本éa😀é語本本abc語日語語本本日日語abc語日本語bc語é😀é'])
vsplit
vertical resize 20
call matchadd('Conceal', '\d\d', -1, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=
set bri
set ts=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta	beta delta		beta	gamma	alpha	gamma		delta ', 'beta	delta	beta ', 'é本😀bcbcé😀語本本日本😀語本bcéé本aé語本é😀é😀😀ébcbca語本bcé語😀a'])
call matchadd('Conceal', '[ \t]', 5, -1, {'conceal': 'ab'})
call matchadd('Conceal', 'a[a-z]', 0, -1, {'conceal': '+'})
let g:r = []
normal! gg0
call cursor(2, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=nv
set lcs=conceal:·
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
call setline(1, ['beta		', '語a語本é'])
vsplit
vertical resize 40
call matchadd('Conceal', 'gamma [a-z]', 10, -1, {'conceal': ''})
call matchadd('Conceal', '[aeiou]', 0, -1, {'conceal': '+'})
call matchaddpos('Conceal', [[2, 8, 5]], 10, -1, {'conceal': '+'})
call matchadd('Search', 'a[a-z]', 5)
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
call cursor(2, 5)
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=n
set nu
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
call setline(1, ['fbciejeijjccdebbficecigeecehcifffgeaabjfagfhf', ' zzzx日日日	日	 	xx 日yyyyyyxzzz', 'alpha beta alpha	alpha	alpha	delta	alpha	gamma		'])
vsplit
vertical resize 12
call matchadd('Conceal', '日', 10, -1, {'conceal': ''})
call matchadd('Conceal', '\d\d', 0, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=nvic
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cddfgeciacddcifccccjjagad', 'yyx xyy日	yyyy日zzzzzzyy日xyyx x yy yy zzz日 x日日x', '語😀語aabc本😀a日語aé日本a😀éa日a😀本bc', 'giaejagadeif'])
vsplit
vertical resize 12
call matchadd('Conceal', '\d\d', 10, -1, {'conceal': 'X'})
call matchaddpos('Conceal', [[2, 11, 2]], -1, -1, {'conceal': '+'})
let g:r = []
normal! gg0
call cursor(2, 30)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
call cursor(3, 30)
call add(g:r, Where())
call cursor(3, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=nvic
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
call setline(1, ['😀aa本😀é日語aé日日a本😀😀😀😀語abc語a語abc本日日😀語語é本語éé日語bcaé', 'lambda lambda theta delta beta mu zeta gamma ', 'yyyyyy	  xyy'])
call matchadd('Conceal', 'gamma [a-z]', 10, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(3, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['a日é😀bcéabc日語', 'yy	zzzzzz x	yy日  x yy	yyyy', 'febegdgeadgi', '日é😀語bc本ébc本本'])
vsplit
vertical resize 20
call matchadd('Conceal', '[ \t]', 5, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(2, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=
set lcs=conceal:#
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['xxyy ', 'iota mu alpha alpha delta beta mu alpha mu al'])
call matchadd('Conceal', 'alpha', 10, -1, {'conceal': 'ab'})
call matchaddpos('Conceal', [[1, 2, 4]], 5, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call cursor(2, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=
set nu
set cul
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
call setline(1, ['iijgeaeafahjddcjajdjaaceajaaifaibgjgcddfhfcbi', 'beta gamma	beta	gamma gamma	'])
vsplit
vertical resize 12
call matchadd('Conceal', 'xx', 5, -1, {'conceal': '日'})
call matchadd('Conceal', 'bb*', 0, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(2, 12)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=nv
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	zzz	zzzzzzyy', ' xzzz 日	xyyzzz', 'theta'])
vsplit
vertical resize 40
call matchaddpos('Conceal', [[2, 7, 3]], 0, -1, {'conceal': '+'})
let g:r = []
normal! gg0
call cursor(3, 5)
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
call cursor(3, 2)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=
set lcs=conceal:~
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
call setline(1, ['gdhdhhiijdeegfgfhcbajagcdjiffajidiijifggicccd', 'ehicffhjbighccabgffiajgbifbijgbciecddgdhfiheb', 'hbebe'])
call matchadd('Conceal', 'alpha', 10, -1, {'conceal': 'ab'})
call matchadd('Conceal', 'a[a-z]', 0, -1, {'conceal': ''})
call matchadd('Search', 'ab', 20)
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
call cursor(3, 5)
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=n
set lcs=conceal:·
set cul
set ts=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zeta ', 'xxx zzz		zzz'])
vsplit
vertical resize 40
call matchadd('Conceal', 'xx', 0, -1, {'conceal': ''})
call matchadd('Conceal', 'e[a-z]', -1, -1, {'conceal': 'ab'})
call matchadd('Conceal', '[a-d]*e', 5, -1, {'conceal': '日'})
call matchadd('Search', '[aeiou]', 5)
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=n
set nu
set ts=4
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
call setline(1, ['edaechejhhfaabhaajeifadjj', 'deajfacheijc'])
vsplit
vertical resize 12
call matchadd('Conceal', '日', 10, -1, {'conceal': 'ab'})
call matchadd('Conceal', '\d\d', -1, -1, {'conceal': ''})
call matchadd('Conceal', '[ \t][ \t]', 0, -1, {'conceal': '日'})
call matchadd('Search', 'a[a-z]', 5)
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(2, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=n
set ts=4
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
call setline(1, ['dcege'])
vsplit
vertical resize 20
call matchadd('Conceal', '[a-d]*e', 5, -1, {'conceal': 'ab'})
call matchadd('Conceal', 'e[a-z]', 10, -1, {'conceal': 'ab'})
call matchadd('Conceal', '日', 10, -1, {'conceal': '·'})
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=n
set nu
set cul
set ts=3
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
call setline(1, ['alpha	', 'afaif', 'xxyy 		zzz	zzz', 'xzzz日日日 zzz日日 x yy 日		zzz'])
call matchadd('Conceal', 'alpha', 10, -1, {'conceal': ''})
call matchaddpos('Conceal', [[4, 5, 10]], 10, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(1, 44)
call add(g:r, Where())
call cursor(2, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=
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
call setline(1, ['xxbcaéxéxxéxbcxxéxaabcxxabcéxxaaxxxxxxxxéxéxx', 'jjaaj', 'gamma beta	delta	delta		delta		', 'xbcéxxxbcbcx'])
vsplit
vertical resize 20
call matchadd('Conceal', 'e[a-z]', 10, -1, {'conceal': '日'})
call matchadd('Conceal', 'alpha', 10, -1, {'conceal': 'X'})
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=nv
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['iafhbafcieecbgajadiibebaegfadihdhhfgehehhcfde', 'eta e'])
vsplit
vertical resize 40
call matchadd('Conceal', '\d\d', -1, -1, {'conceal': ''})
call matchadd('Conceal', '.', 10, -1, {'conceal': ''})
call matchadd('Search', 'gamma [a-z]', 5)
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
call cursor(2, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=
set lcs=conceal:~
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
call setline(1, ['agdbgddifbddhbjbifchidffgeadedidiccbdahgeghhb', 'delta beta g', 'hidbgcggiicjfhgbdiaffjaeffddcfefdeiebcaeaedci'])
vsplit
vertical resize 12
call matchaddpos('Conceal', [[2, 9, 4]], 10, -1, {'conceal': ''})
call matchadd('Conceal', 'gamma [a-z]', 5, -1, {'conceal': ''})
call matchadd('Search', '[ \t][ \t]', 5)
let g:r = []
normal! gg0
call cursor(2, 5)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call cursor(3, 30)
call add(g:r, Where())
call cursor(2, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=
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
call setline(1, ['zzzxyy'])
vsplit
vertical resize 12
call matchadd('Conceal', '\d\d', 5, -1, {'conceal': '日'})
call matchadd('Conceal', 'gamma [a-z]', 5, -1, {'conceal': '+'})
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=3
set cocu=
set ts=4
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cgeefhjgdggejiggjdgdhcghaiaehacfcbjfjgaaegach', 'gbibfeiaaaie', 'beta ', '語é😀日bc😀bcééé'])
call matchadd('Conceal', 'ab', 10, -1, {'conceal': 'ab'})
call matchaddpos('Conceal', [[2, 1, 4]], 10, -1, {'conceal': 'ab'})
let g:r = []
normal! gg0
call cursor(3, 30)
call add(g:r, Where())
call cursor(3, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=nvic
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gicbacaechgh', 'beta beta beta delta iota alpha iota theta ga'])
vsplit
vertical resize 40
call matchadd('Conceal', '[ \t]', 10, -1, {'conceal': '+'})
call matchadd('Conceal', 'gamma [a-z]', 5, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(2, 12)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=0
set cocu=nv
set list
set ts=4
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta theta ', 'beta mu theta epsilon alpha mu gamma eta mu e', 'cgiii'])
vsplit
vertical resize 40
call matchadd('Conceal', '.', 10, -1, {'conceal': '日'})
call matchadd('Conceal', 'a[a-z]', 10, -1, {'conceal': 'ab'})
call matchadd('Conceal', 'xx', 10, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(3, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=1
set cocu=n
set lcs=conceal:·
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha	alpha ', 'delta beta zeta gamma eta iota beta eta iota ', 'alpha', 'bcxbcxxxxxxbcééxxxxxaxxéa'])
vsplit
vertical resize 12
call matchadd('Conceal', 'bb*', 10, -1, {'conceal': '日'})
call matchadd('Conceal', 'alpha', -1, -1, {'conceal': '·'})
call matchadd('Conceal', 'alpha', 10, -1, {'conceal': ''})
let g:r = []
normal! gg0
call cursor(3, 12)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cole=2
set cocu=nvic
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
call setline(1, ['alpha	', '日zzz	 日 zzzxzzz	zzzx xzzz		日日 xyy	zzz yyzzzyy', 'a日abcéé本a本é本😀日bcéé😀本bc語本語é😀é日é語bc語本😀語abc本é語本a', 'hjgggcjicheceigccbgaifehb'])
vsplit
vertical resize 40
call matchadd('Conceal', '日', 5, -1, {'conceal': ''})
call matchadd('Conceal', '[ \t][ \t]', -1, -1, {'conceal': '+'})
call matchadd('Search', '\d\d', 20)
let g:r = []
normal! gg0
call cursor(3, 30)
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
try
set cole=2
echo &cole &l:cole &g:cole
setlocal cole=3
echo &cole &l:cole &g:cole
set cole&
echo &cole
catch
  echo v:exception
endtry
"---
try
silent! set cole=5
echo &cole
silent! set cole=-1
echo &cole
silent! set cole=abc
echo &cole
catch
  echo v:exception
endtry
"---
try
set cocu=nvic
echo &cocu
set cocu=nn
echo &cocu
silent! set cocu=x
echo &cocu
set cocu+=v
echo &cocu
set cocu-=n
echo &cocu
catch
  echo v:exception
endtry
"---
try
setlocal cocu=v
echo &cocu &l:cocu &g:cocu
setglobal cocu=i
echo &cocu &l:cocu &g:cocu
catch
  echo v:exception
endtry
"---
try
set cole=1 cocu=n
vsplit
echo &cole &cocu
set cole=3
wincmd w
echo &cole
wincmd w
echo &cole
catch
  echo v:exception
endtry
"---
try
echo getcompletion('set cole=', 'cmdline') getcompletion('set cocu=', 'cmdline')
catch
  echo v:exception
endtry
