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
call setline(1, ['  gamma - beta - theta;iota - gamma	x - mu.nu mu.nu kappa/lambda theta;iota alpha - delta-epsilon -', '    d-😀😀 é 😀-日本語 日本語-😀 d 😀-d-日本語-d d-😀-😀 é日本語 😀 😀-😀-😀 d😀 日本語 日本語 日本語 abc éd日本語-日本語 😀-d日本語 abc é-😀d 😀-é abc 😀abcéd日本語 日本語-日本語d d-abc日本語 😀 😀 日本語 abc-d d', '* eccebedbfadacf bbebecffbcbccadfdcefdfed!'])
let g:r = []
normal! gg0
silent! normal! gg
call add(g:r, Where())
call cursor(1, 130)
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
call cursor(2, 60)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=list:3,shift:-2
set sbr=+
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
call setline(1, ['10: edebfacaeeeecfcebcfdbbcce!', '  eafffbacfbebbafccebb aecebafedacebcfd ebabbebfdbc!bafdbfaacdeaaedd caefcafbabdfcaccaebdafdddcda db!', '1. feceefaeedeebcadedebbbf'])
let g:r = []
normal! gg0
silent! normal! gM
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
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
call setline(1, ['supercalifragilistic - theta;iota, supercalifragilistic, supercalifragilistic gamma  beta kappa/lambda - '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 60)
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=shift:-2
set brk=. 
set cpo+=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['é 日本語 abc-abcabc-d日本語 d abc é 日本語-d d😀 éé-😀-d 😀-日本語 日本語 d é-', '  é-é d 😀 😀-é d-abc-😀😀 日本語 d-d é-日本語 abc-é 😀-é é 😀 é abc abc 😀 d😀 d é 日本語 d-日本語😀-😀-😀 😀 é 日本語-abc 😀 é 日本語 😀 é-é😀 abc 😀 😀abc 日本語é-😀d 日本語abc éd 日本語-é-😀 日本語 '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! 30l
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call cursor(2, 60)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=min:30,list:-1
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['    fffcdcdeecafab!ffdcdbcfddaeccdbefebcdcbffef!ceacfefdcfedcdfcf!daedcdaacbcdbbdbebce bfabddbdccfbfafadaaffdceddeb bfdf beadbafbfbcffadbecdbfee bbbddcaafd!'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 100)
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
silent! normal! gg0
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
call setline(1, ['    delta-epsilon	x delta-epsilon delta-epsilon, ab  supercalifragilistic -', '  alpha	gamma ab mu.nu ab theta;iota	ab delta-epsilon	beta,', '* eaddecedcbcbadeecd!'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! g^
call add(g:r, Where())
call cursor(3, 20)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=shift:-2
set sbr=+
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
call setline(1, ['  2) ab gamma	theta;iota - ab  kappa/lambda, delta-epsilon  '])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! 60l
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=column:3,sbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	- gamma beta - mu.nu theta;iota '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=column:6,list:2,shift:1
set sbr=>\ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	cbdddacffadaeedefbaa aaffdcbfcbaaedbfbfcd ebafbcffbffeefcc!', '  alpha - x, gamma alpha - ab supercalifragilistic beta	delta-epsilon,', '	- supercalifragilistic  ab, ab - theta;iota gamma  zeta,eta - x delta-epsilon, theta;iota theta;iota '])
let g:r = []
normal! gg0
call cursor(2, 80)
call add(g:r, Where())
call cursor(2, 20)
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set brk=. 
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
call setline(1, ['10: dceebccbcfb dddeffacabbceabac!fafdeacfbeebfefdebceccaceaebe fee efebaabefbfdecdcbbcfd bfcacbedabbde!', '1. d 日本語-d abcéabc-😀é abc d 日本語 d d 日本語-日本語-abc d-😀é 😀-😀 😀😀'])
let g:r = []
normal! gg0
call cursor(2, 80)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
call cursor(2, 130)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=shift:4
set sbr=NONE
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['    gamma', 'supercalifragilistic'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=min:10,list:2,shift:1
set sbr=>\ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	ffafcccfbabcada!'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! g$
call add(g:r, Where())
silent! normal! 0
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=column:6,shift:1,sbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	supercalifragilistic, alpha	supercalifragilistic  delta-epsilon -', '10: ffccfebdfddfcdeeaebdbdc!aabcacfbdabade baadc!afaddcbabebdfaeafedccccfae!fbdbbcafdedb!ff fabcbbcdfdfbfeba!ebfdcddbaedcaefafdacb!f!ceadafdba abeeedaaeeffbcefdedbdfeed', '  2) zeta,eta  zeta,eta mu.nu kappa/lambda	kappa/lambda kappa/lambda - '])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(3, 40)
call add(g:r, Where())
call cursor(3, 20)
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
call cursor(3, 20)
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1,min:5
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x	theta;iota - theta;iota, kappa/lambda, x theta;iota - kappa/lambda', '1. 日本語-日本語 abc日本語-d-d d-日本語d é日本語-日本語abcabc-d d 日本語 😀-dé abc d 日本語 é😀-😀 日本語 éabc-d d😀 日本語 é éd d😀 é d é abc 😀-😀-é 😀 😀 日本語 é 😀日本語-é😀 abc😀éd-d d-😀é é-é', '	- bedbeeccdadacf efddadaeade fdbcb!adeecdceebddfbfd baefcbacaeccf'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! gM
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=shift:4
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	- supercalifragilistic - delta-epsilon  kappa/lambda  theta;iota beta supercalifragilistic theta;iota - ab mu.nu gamma	gamma - mu.nu, beta beta  gamma -', '        alpha, gamma	mu.nu beta, kappa/lambda  supercalifragilistic kappa/lambda mu.nu alpha - delta-epsilon	'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 60)
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=shift:1,sbr
set sbr=>\ 
set nu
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
call setline(1, ['        gamma beta delta-epsilon ', '        ef dfccfeecdfddcf adfdbfddf adcfeaaecd!dfadbfccabeacaddbdfecbafcf fecedffcfebec fcbbbfdbbfcff afaeadbeaafddaddfa ddbc!cbecaaccdfeeffeabbfff eadfddaebffbbeafeeaf!', 'theta;iota  theta;iota, kappa/lambda'])
let g:r = []
normal! gg0
silent! normal! b
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
call cursor(2, 130)
call add(g:r, Where())
call cursor(3, 60)
call add(g:r, Where())
silent! normal! gg0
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
call setline(1, ['        delta-epsilon - delta-epsilon  kappa/lambda gamma - '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! b
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:2,shift:1,column:3,sbr
set sbr=|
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
call setline(1, ['1. zeta,eta  beta  ab  theta;iota ', '	- é d abc-😀dé 日本語 abc 日本語-😀 日本語-abc d 😀 é d日本語 😀-é é 日本語 d-é-日本語 é d-éabcéabc 😀-😀-😀-日本語 dd éé é😀 abc', '* gamma	kappa/lambda	theta;iota kappa/lambda alpha mu.nu - delta-epsilon, ab	gamma alpha, ab	ab  kappa/lambda  theta;iota, delta-epsilon	alpha	alpha,'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 40)
call add(g:r, Where())
call cursor(2, 100)
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
silent! normal! 30l
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['* zeta,eta  zeta,eta  ab zeta,eta, ', '* f!feefdad cee!bcecffdcffedcedcebcdcfbbcaefaf!eefebfcdeeebfbbace adaddadebccfdbfecdfbecfcdbbec!eccaebef faccae bcf efeb aefbacfcaabaffdde acfbcddaa aeffbcdcdabacbeecbf', '* 日本語 😀 日本語日本語 日本語abc 😀 日本語 abc'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(2, 80)
call add(g:r, Where())
call cursor(2, 20)
call add(g:r, Where())
call cursor(2, 60)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set cpo+=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['* theta;iota supercalifragilistic  mu.nu  delta-epsilon	gamma	mu.nu, mu.nu zeta,eta zeta,eta gamma -', '10: delta-epsilon ab, ab  beta, '])
let g:r = []
normal! gg0
call cursor(2, 60)
call add(g:r, Where())
call cursor(2, 20)
call add(g:r, Where())
call cursor(2, 80)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=shift:1,sbr,list:-1
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	- gamma, ab  supercalifragilistic'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 130)
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set brk= 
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
call setline(1, ['1. adaabdff cbcbdffbfedceffdccefab', '10: theta;iota, supercalifragilistic -'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! gg
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=shift:4,min:30
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['* supercalifragilistic	supercalifragilistic supercalifragilistic theta;iota	alpha, zeta,eta	ab  ab  kappa/lambda - mu.nu, kappa/lambda - supercalifragilistic - ', 'zeta,eta ab  alpha  alpha - zeta,eta - x - kappa/lambda zeta,eta	supercalifragilistic delta-epsilon', '    theta;iota zeta,eta  supercalifragilistic delta-epsilon, kappa/lambda	mu.nu mu.nu, ab	ab ab  alpha	'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
call cursor(2, 80)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=list:2,shift:1,column:6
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
call setline(1, ['beta	beta  delta-epsilon - delta-epsilon  mu.nu  alpha - ab, zeta,eta - ab ab	gamma x, beta mu.nu - beta alpha, theta;iota, x delta-epsilon	ab  zeta,eta, '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! g^
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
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
call setline(1, ['10: abc😀 d日本語-😀-日本語-éé-dé d dé', '  ab delta-epsilon, mu.nu	x alpha, zeta,eta  zeta,eta mu.nu  mu.nu	zeta,eta	ab beta, x x	x x ab supercalifragilistic - x  supercalifragilistic, supercalifragilistic '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 80)
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call cursor(2, 20)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=min:10,list:3
set sbr=|
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['é 日本語-😀-d 😀-😀 😀abc-日本語é-d😀 d 😀 dd é 日本語-😀-é é 日本語 é日本語-日本語 日本語-abc-😀 😀 日本語 é abc日本語日本語 日本語 d 日本語 d é-日本語-abc-😀-日本語 日本語 d abc é😀 d d 日本語-日本語-é é日本語日本語-', '	ab alpha	x kappa/lambda  mu.nu kappa/lambda x supercalifragilistic gamma, mu.nu alpha  alpha	gamma  ab - delta-epsilon  alpha  zeta,eta x delta-epsilon  '])
let g:r = []
normal! gg0
call cursor(2, 60)
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
silent! normal! gg0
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
call setline(1, ['    supercalifragilistic ab - supercalifragilistic - mu.nu, mu.nu, gamma	gamma alpha	zeta,eta - alpha mu.nu kappa/lambda, x  zeta,eta - supercalifragilistic', 'zeta,eta	kappa/lambda, x	mu.nu - delta-epsilon	theta;iota - beta - theta;iota, delta-epsilon, kappa/lambda	', '* ab - delta-epsilon - theta;iota	beta zeta,eta gamma	alpha beta mu.nu kappa/lambda alpha, gamma - theta;iota	theta;iota - mu.nu theta;iota	beta - alpha'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! 10l
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
call cursor(1, 60)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=column:3,sbr,min:10
set brk=. 
set sbr=|
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbccaecfefbcf cdef ebadfcabcaeaddbaefdfaecbfff fabc cbbcfcaccbabebbdbfbabbb!', '10: zeta,eta - theta;iota	beta, ab, alpha  alpha, kappa/lambda'])
let g:r = []
normal! gg0
call cursor(2, 100)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
silent! normal! 30l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=column:6
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	fcdceebfbdbcf', '1. ebfadebbfecc cfbccbfaaaaafdd'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 40)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=list:3,min:5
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
call setline(1, ['	acbbebadbbacebeaccfcfcbcfbdfb cdbffe!fbadadddddbfeaab fceeecebfeedbbdceabaf eadadaafdeaceeaecbcf abb '])
let g:r = []
normal! gg0
call cursor(1, 60)
call add(g:r, Where())
call cursor(1, 130)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=shift:2,list:-1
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
call setline(1, ['	alpha	alpha alpha, delta-epsilon delta-epsilon - mu.nu kappa/lambda ab gamma ab, theta;iota theta;iota alpha, mu.nu	alpha	delta-epsilon	mu.nu mu.nu'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! 3gk
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
silent! normal! gg0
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
call setline(1, ['    mu.nu, mu.nu, alpha	supercalifragilistic beta  delta-epsilon -', '  2) dddbfddecbba!adfbaafaefbdaaeebdfffdeddba adbedbbbebf!cdcafa ffacceeeccbfcbaeaefcfbfacdaee fadaffbbbadeaeadcdabeafaec!bdbdabbfeeacacdfefbabfecffcb!', '1. ab x ab, beta	mu.nu mu.nu	supercalifragilistic  alpha - delta-epsilon mu.nu - kappa/lambda  x - kappa/lambda	theta;iota delta-epsilon, delta-epsilon -'])
let g:r = []
normal! gg0
silent! normal! gM
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
call cursor(3, 20)
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
call cursor(3, 2)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set cpo+=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['        dbe feaffbcdafcebace!b!cabedefd cc acfe dacabcacbbebfebebfec aafbdcfcadbdfcafd acb!fdbedbecebfcee!cfdeeabbacbbecafaccebccdfbcd!cefdccaeaffffadaceeddefdaafa ', '	- theta;iota	zeta,eta	delta-epsilon - zeta,eta, mu.nu  beta gamma - zeta,eta - mu.nu x	zeta,eta, ab  supercalifragilistic	alpha	theta;iota - x ab, alpha,'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 130)
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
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
call setline(1, ['* supercalifragilistic beta	theta;iota, delta-epsilon	delta-epsilon', '10: theta;iota  zeta,eta  theta;iota - theta;iota	theta;iota	mu.nu	theta;iota	delta-epsilon  alpha gamma  zeta,eta, gamma - theta;iota	alpha  zeta,eta '])
let g:r = []
normal! gg0
silent! normal! 3gk
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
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
call setline(1, ['aaeedeabdeebafeabaebddafd baeefdffdffedabbcaececcfb!', '  2) x, alpha zeta,eta x, supercalifragilistic gamma  supercalifragilistic mu.nu  theta;iota	delta-epsilon  ', '10: becadbfdcfbaeaeceddfaeeabfda!'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 100)
call add(g:r, Where())
call cursor(1, 130)
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set brk=,;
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
call setline(1, ['  2) delta-epsilon gamma, ab beta - zeta,eta theta;iota ab gamma alpha - gamma  gamma, x	ab alpha, delta-epsilon, beta	zeta,eta - zeta,eta beta	kappa/lambda ', '	- kappa/lambda  alpha  kappa/lambda, zeta,eta  gamma, beta gamma, zeta,eta kappa/lambda, gamma  beta zeta,eta	theta;iota gamma	gamma  kappa/lambda beta, '])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! gg
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=min:5,min:10
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['    ab delta-epsilon	', 'fbbcdeabbfeabeeabbdabeadefdafd!'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! g0
call add(g:r, Where())
call cursor(1, 130)
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:3
set sbr=↪\ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	- x alpha  kappa/lambda - beta'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! 3gk
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
silent! normal! 30l
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=list:3,shift:-2
set brk=a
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
call setline(1, ['dfbcadc!efda bdfbacabafbfeedfabfdd bbbbde deeecc af dd!debabdeddcf!daefceaffcfbdfbffddeafe bbbfeffbbadffeddcdabbaaefaddfe', 'gamma	kappa/lambda'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 100)
call add(g:r, Where())
call cursor(2, 20)
call add(g:r, Where())
call cursor(2, 130)
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=shift:-2,list:3
set sbr=>\ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['1. d é d d abc d 日本語 😀-日本語abc-', '	feeafddfbbfcefadecf c!faddedefcdbceeefeeeedfafcffeb dbecfaaccfbfeeafba!', '* é abc日本語 d日本語 日本語 d😀 d dd éabc😀abc-abc日本語 é 😀abc d abc 😀-d-éabc dé d-d d-d😀 abc abc é-日本語😀 d-d é 日本語 '])
let g:r = []
normal! gg0
silent! normal! 60l
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=sbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['* 😀 😀-😀 😀 ddabc d-😀 é abc-d 日本語 日本語 é abc-日本語-日本語 abc 😀-é-日本語', '        beta, zeta,eta - alpha	'])
let g:r = []
normal! gg0
silent! normal! b
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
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
call setline(1, ['* delta-epsilon - zeta,eta, supercalifragilistic  supercalifragilistic, zeta,eta - zeta,eta zeta,eta kappa/lambda  gamma  theta;iota - x, supercalifragilistic  ', '  zeta,eta  alpha	kappa/lambda zeta,eta  gamma  ab gamma mu.nu alpha  zeta,eta mu.nu  alpha - zeta,eta	', '1. bdbceadcffcacbfdecc cfebacbedfcbafafabbbffae fbdfceeadcafbe effddfcaeeeafbcfebdfa cfb!dbedbbefbbcbbbdceccddfb!'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! gj
call add(g:r, Where())
call cursor(2, 130)
call add(g:r, Where())
call cursor(3, 40)
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=column:3,sbr
set sbr=↪\ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['    😀 abc 😀-😀-é-d-😀 abc d 😀 é abc-d-abc 日本語-d é 日本語-d abc-é 日本語-日本語-日本語 d 😀日本語-éé-😀日本語-日本語-abc 😀-d😀éabc abc 日本語 😀 😀dé abcé 😀日本語 d-é😀 d-日本語-😀 abcé dd 😀', 'acffebedc afcdcbee!cfe daa!efaaecfbdccaeeabaedbd fafddebeddebafcfc!ebbcbbcccddc fbdeefabedec!ebbe!fdbddaafcdeaecdabfdfadbeaaba feaaaecfcb dbfeafe cdccadfa!'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! j
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set cpo+=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['1. alpha,', 'cbdafaefbbccecf ecafcfacdcebbecaebdbdbdca bdfddfdcfcedaeefebbbf!', '        supercalifragilistic kappa/lambda  supercalifragilistic	kappa/lambda mu.nu alpha - theta;iota	x supercalifragilistic, supercalifragilistic alpha'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! 30l
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
call cursor(2, 80)
call add(g:r, Where())
call cursor(2, 100)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set brk= -
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['kappa/lambda  ab	ab - delta-epsilon - theta;iota, delta-epsilon alpha	ab	delta-epsilon mu.nu	gamma theta;iota, gamma - alpha, alpha - zeta,eta - gamma  '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
call cursor(1, 130)
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
call cursor(1, 130)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=shift:4,shift:1,sbr
set brk= 
set cpo+=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  2) mu.nu x supercalifragilistic - theta;iota alpha	alpha - x supercalifragilistic gamma	alpha, mu.nu  ', '1. abc日本語 d日本語😀日本語 😀-abc d 😀é abc abcabcé-dabcé 日本語 d-é-日本語'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! 100l
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
call cursor(2, 100)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(2, 60)
call add(g:r, Where())
silent! normal! gg0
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
call setline(1, ['delta-epsilon mu.nu delta-epsilon  zeta,eta ab supercalifragilistic	mu.nu - delta-epsilon zeta,eta -', '  2) bb aefceeecdbfbccfdbe dbdccbaa edafffefcacbdcaceebec d ', '	a a fafcabcafffbedcfcdaeead defacacbefeacbbfcafcbffdbb '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 80)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=column:6,shift:4
set brk= 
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
call setline(1, ['* x delta-epsilon - ab theta;iota', 'd 😀 abc-é d-é d-abc-日本語😀-d-abc-abc abc-d 😀d 😀 é 日本語d 日本語-é 日本語abc 日本語 dabc-😀 日本語-dd 日本語-abc-d-日本語 abc '])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! gk
call add(g:r, Where())
call cursor(2, 20)
call add(g:r, Where())
call cursor(2, 80)
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set brk=,;
set sbr=|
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
call setline(1, ['10: 😀 😀 abc-dd-日本語-d é é😀-abc-日本語-d 日本語 abc-abcéabc 日本語-日本語-é é abc日本語😀d d é 日本語é é日本語 日本語日本語-é-abc 😀-abc dd-abc dd abc 😀 日本語 d😀😀-é-日本語 abcabc é-abc d', '	- abc é日本語-d abc é 😀 😀-😀 é é 😀abc 日本語 😀d-é é-dd é-d 日本語-d 😀 éd-abc-日本語 dd é 😀日本語-d é 😀 d éabc-d é-😀 😀 é😀 é😀 😀 é dabc-日本語-😀abcé d-éabc abc-é é é d 😀-日本語'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 80)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=min:10,shift:2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cfeafaaaaeaddfbbfc dadcee fafbfeedc fecdaccfeab bebbdcbbdcbcffabcdaebbaaebf!', '	😀 😀日本語 d 日本語日本語-é d😀 😀d abc dd-日本語-é é é éabc d日本語-éabc-😀-日本語', '1. zeta,eta	beta	theta;iota, ab '])
let g:r = []
normal! gg0
silent! normal! $
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=shift:2,min:5
set sbr=|
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['        alpha supercalifragilistic -', '    d-d d😀d é-日本語日本語 abc 😀-😀 abc 日本語 abc 😀 😀 d-é 😀abc é😀-d d é 😀 😀-d d d-日本語 dd日本語d 😀 😀-d abc é😀 😀😀', '10: alpha  theta;iota	zeta,eta kappa/lambda kappa/lambda mu.nu - theta;iota - ab - alpha delta-epsilon - mu.nu - x, delta-epsilon  theta;iota  mu.nu,'])
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set brk= 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['abc abc d 日本語😀-日本語 😀 d é-abc-é-'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! 60l
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set brk=,;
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
call setline(1, ['	- x, x	zeta,eta, supercalifragilistic	', '        ab	gamma, zeta,eta - supercalifragilistic  mu.nu	alpha	', '        zeta,eta, beta, x zeta,eta zeta,eta supercalifragilistic	kappa/lambda - alpha  theta;iota kappa/lambda  kappa/lambda	zeta,eta, delta-epsilon	kappa/lambda'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! gM
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1,column:6
set sbr=↪\ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  gamma	alpha supercalifragilistic  alpha theta;iota supercalifragilistic gamma - ab, kappa/lambda beta	alpha  mu.nu - x - theta;iota - supercalifragilistic	', '1. ffbd fcfdbbceeddfbedbcbbbfab'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! w
call add(g:r, Where())
silent! normal! 0
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=column:3,sbr,column:6
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['    ab - theta;iota  x kappa/lambda,', '        kappa/lambda - beta, gamma alpha kappa/lambda  mu.nu  ', 'gamma, supercalifragilistic - x  supercalifragilistic delta-epsilon	'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(3, 2)
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
call cursor(2, 130)
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=column:3,sbr,shift:4
set brk= 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	- 日本語-日本語😀日本語 d abc é é 😀 日本語 😀 😀 😀é 日本語 😀 é 日本語-abc 😀é😀é é 日本語-é😀-é-é-dabc日本語 😀 é-😀 😀-d 日本語abc-d-😀é 😀日本語é-日本語d 日本語abc-日本語-d-😀-abcabcabc日本語abc 日本語 😀', '    abc日本語', '  dé d-😀abc abc 😀-abcé abc abc 😀 😀 abc-d-d 😀é-abcd é é abc 😀日本語-éabc éabc 😀 😀 abc é 😀d-é😀-éabc é 😀 日本語'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! 4gj
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 60)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=column:3,sbr,list:-1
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
call setline(1, ['supercalifragilistic  ', '10: zeta,eta mu.nu, gamma  ab, beta kappa/lambda	theta;iota - theta;iota alpha  supercalifragilistic	zeta,eta  delta-epsilon - gamma	delta-epsilon, kappa/lambda,'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! 3gk
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
call cursor(2, 100)
call add(g:r, Where())
silent! normal! gg0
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
call setline(1, ['dbbca!dafdceecfcebfb!bdaeafffbbcabf addffdfcaebfcbfadfdcbaff', '10: zeta,eta theta;iota	gamma	'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
call cursor(1, 60)
call add(g:r, Where())
call cursor(2, 130)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=sbr,list:3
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
call setline(1, ['	delta-epsilon, ', '  2) gamma - '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! e
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=list:-1
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['* gamma beta', '        ab	x - mu.nu delta-epsilon  ', 'supercalifragilistic  beta beta'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! e
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
call cursor(2, 80)
call add(g:r, Where())
silent! normal! 0
call add(g:r, Where())
silent! normal! gg0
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
call setline(1, ['10: theta;iota supercalifragilistic supercalifragilistic	mu.nu alpha, mu.nu delta-epsilon mu.nu - mu.nu', '1. supercalifragilistic	zeta,eta supercalifragilistic - zeta,eta	theta;iota  delta-epsilon, zeta,eta ', '* abc-abc d-d日本語 abc abcabc é 😀 d 日本語 😀 日本語 abc-😀d é日本語-é-d '])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! j
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=shift:1,sbr,min:5
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	é 日本語-d-abc😀 日本語😀 éabc😀-😀😀-abc ', '1. é d édd abc é édabc-é日本語 😀 é-😀-abc 😀 日本語-é abc d😀 d abc 😀😀 😀-abc-abc 日本語 d é abcé-é-é d é abc abc'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:3
set sbr=NONE
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['        gamma  beta	gamma  beta  alpha - x	gamma x	delta-epsilon	gamma, alpha	mu.nu  beta gamma, kappa/lambda, theta;iota, alpha supercalifragilistic - ', '    alpha zeta,eta delta-epsilon, delta-epsilon  beta	gamma	', '	dcafaefbaace!baecffcdbf eeafffbcb!dababbbcbabdbafafbeed cdbc'])
let g:r = []
normal! gg0
silent! normal! g$
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=sbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['😀abc-日本語-日本語', '  2) ffbfefacfdccdceb bbdeafdabadbcfabb!', 'ab, alpha, '])
let g:r = []
normal! gg0
silent! normal! b
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=min:10
set sbr=>>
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
call setline(1, ['	- 😀😀 😀-d abc 日本語😀 é-dd abcd d d-d-😀-d日本語日本語 d 😀😀-d 日本語 abc abc-abc-d 日本語 😀é-é-abc-abc 日本語-dd 日本語 é 日本語 abc-abc日本語 abc 😀abc abc-d 😀 d 日本語-abc dd 日本語 😀'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! G
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set brk=. 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['abc 日本語 é'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 130)
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=sbr,list:2,shift:1
set cpo+=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  cbeebcaeaf!bcdafcecacefcefebbccaadde ebbcbbdfacceafdeaddbdcdee', '* abeddffbaafffbffaeebeeafdfddcf ', '  2) bfed!aadbdcfa eddbaec ded cfeafeebfecfaadceeedfe ddcaafabfafcefda eeacddcfefdbdcdabbd!eeaeefcacaaefbbecaddefdebfc!'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 80)
call add(g:r, Where())
silent! normal! gg
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set brk= -
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	delta-epsilon', '1. x x kappa/lambda, alpha beta alpha delta-epsilon	ab alpha  supercalifragilistic alpha, x	ab supercalifragilistic  zeta,eta	alpha mu.nu  mu.nu, gamma	', '	- gamma x'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! gg
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
silent! normal! gg0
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
call setline(1, ['	- beta - supercalifragilistic,', 'ab - ab alpha - theta;iota alpha, alpha - delta-epsilon alpha '])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! 60l
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
silent! normal! gg0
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
call setline(1, ['1. dfeaedfbcfaddfdbbdfcefff faccdedeccdffbabeeaab!eacbabfeeadb abdcffdedadfcecbecfaa abdeadfccdfebcbaaebffecfd bcffedaafeafddebabdfbcea eedafbada ccadacfbfbfbedbd ', 'mu.nu  mu.nu gamma - x alpha gamma -', '10: delta-epsilon - supercalifragilistic	mu.nu beta kappa/lambda kappa/lambda x gamma supercalifragilistic, alpha  mu.nu beta - kappa/lambda	ab  kappa/lambda'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! w
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set brk=,;
set sbr=|
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	- mu.nu, ', '日本語-😀 😀 日本語 é 😀-d 😀 éabc 日本語 😀日本語-😀 d-日本語日本語-d é-日本語日本語 日本語 '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 80)
call add(g:r, Where())
call cursor(2, 80)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set brk=. 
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
call setline(1, ['  2) e!caefacfae!dbeacbdeedbbebeb beabdcabec!ccccfebcabdbaccbedafffdf cdcbceec!dbdacbefceafbaeeeefffedfbd ', '    delta-epsilon x  x alpha	supercalifragilistic, delta-epsilon ab zeta,eta, delta-epsilon - zeta,eta', '        zeta,eta gamma  theta;iota - beta supercalifragilistic	theta;iota	gamma - delta-epsilon, theta;iota, '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 80)
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set sbr=|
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
call setline(1, ['10: gamma  zeta,eta  delta-epsilon beta kappa/lambda, x  beta - mu.nu zeta,eta theta;iota - ab - x alpha, ab	alpha - beta mu.nu, ab supercalifragilistic', 'beta x  theta;iota '])
let g:r = []
normal! gg0
silent! normal! gM
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
call cursor(2, 60)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=list:-1,shift:1,sbr
set brk=. 
set sbr=>\ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['10: 😀-é-😀-', '	x	gamma, zeta,eta  beta - x zeta,eta  alpha supercalifragilistic delta-epsilon	x x - delta-epsilon, x x - theta;iota beta  theta;iota x supercalifragilistic,', '        ab beta kappa/lambda x - zeta,eta - zeta,eta supercalifragilistic gamma	x zeta,eta  mu.nu, zeta,eta, '])
let g:r = []
normal! gg0
call cursor(3, 80)
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set cpo+=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['        日本語-😀 😀 日本語abc dabc d', '10: theta;iota	mu.nu, gamma ab'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! 100l
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
silent! normal! gg0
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
call setline(1, ['  zeta,eta, ', '1. ab - kappa/lambda  alpha  alpha,', '1. é 日本語 d 日本語 d-日本語 😀 abc abc-😀-é 😀-abc d d abc-é日本語 d 日本語-日本語 😀 abc-d é d-d dabc abc-é-dabc abc d-'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! gg
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:2,shift:1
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
call setline(1, ['* ab  kappa/lambda, alpha, mu.nu alpha  supercalifragilistic, mu.nu, delta-epsilon	x	gamma kappa/lambda	zeta,eta  kappa/lambda alpha delta-epsilon beta ', '* aafcfdaeafb!bdeffeafebbfa acfcfebbbfcefafabadcdefacaadc!abbcabdfaacfdcdaebeceebccdadc cbaacbea dfcaebcbbbdcedeedcbc', '	- ddbfe!bceedcdbedccdbfa aafdefda abafcbaeeffbdaeacecdedfab fbef f acfeaeedfeeccadbffedede!afbfebbcaaefffbcfdddfeafaaa '])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 100)
call add(g:r, Where())
call cursor(2, 60)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=min:5
set brk=,;
set sbr=>\ 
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
call setline(1, ['* beta zeta,eta supercalifragilistic	ab kappa/lambda  zeta,eta  beta, beta - alpha  delta-epsilon, x - kappa/lambda	ab - delta-epsilon zeta,eta, alpha  '])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 100)
call add(g:r, Where())
silent! normal! gg
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=min:5
set brk=a
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ab  supercalifragilistic', '10: kappa/lambda'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(2, 100)
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=shift:-2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['10: é é 日本語 dd 日本語d ééé abc-😀 日本語-éd-日本語-é😀 日本語😀-d-d 😀-é é-abc😀-é 😀é éé abc-日本語-abc d 日本語-é-😀-d abc-abc d abc dd d dé-é 😀 abc-abc-日本語-😀-日本語 é é-d 日本語 ', '	- beta, alpha	zeta,eta	x, x mu.nu - '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 100)
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set sbr=NONE
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['10: supercalifragilistic	theta;iota'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 80)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=list:-1,column:6
set brk=a
set sbr=↪\ 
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
call setline(1, ['efaebdcbbdfaedcccdbcccbdb bafefbfeadecfedd!', '  2) gamma - gamma - kappa/lambda - gamma kappa/lambda, mu.nu - gamma	gamma delta-epsilon	theta;iota delta-epsilon theta;iota - theta;iota theta;iota -', '  a!caefffbececafbeefcbcc bbcfebbfaafabcfecbbabceccdc!bbbbfbfccefdfeacefdaeceacd'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! 0
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
call cursor(3, 2)
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set brk= 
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
call setline(1, ['    cdefcdfbeecfdfdeaebdbcdfb abcecbecafbfbfaebddaacbf!dafcfbbfedbdbfeaebbdbdb!edfacdbffebdeecd ebafedbcdecdadfeabe daf bfafcec eeedcfeeab caccfcedcaaabdafdbcdbd ', 'delta-epsilon, delta-epsilon  delta-epsilon kappa/lambda kappa/lambda	', '  kappa/lambda'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(3, 80)
call add(g:r, Where())
call cursor(3, 80)
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(1, 60)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set brk=e
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x zeta,eta  x beta x, x  gamma  ', '    alpha alpha  x, gamma - kappa/lambda supercalifragilistic  theta;iota - supercalifragilistic alpha'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
silent! normal! 30l
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
silent! normal! gg0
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
call setline(1, ['        cfdebecbaacd efffacccfbfddaeefbefeeceba aceddccdcafffeccccdccdececc bebeadeeedddb afbaaeadddabcefdfcfcd bebbabbcdbdddfafdbbecebfbb cddcfcefddacfaceeabefadcddfaa!'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=column:6
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['é-d 日本語abc-'])
let g:r = []
normal! gg0
call cursor(1, 40)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
call cursor(1, 130)
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  2) dabc 😀-d-é abc abc é-😀 abc 😀abc-日本語-😀-é 日本語😀 日本語 d😀 😀 日本語-日本語-abcd-d 日本語 😀 d d-😀-日本語d abc 😀 d é'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set sbr=↪\ 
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
call setline(1, ['    ab  delta-epsilon	ab - mu.nu	zeta,eta mu.nu kappa/lambda', '	alpha zeta,eta, alpha	alpha - kappa/lambda alpha - theta;iota mu.nu  gamma - alpha supercalifragilistic - x - kappa/lambda beta, delta-epsilon	supercalifragilistic ', '  zeta,eta beta theta;iota	ab - zeta,eta alpha, theta;iota'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(3, 100)
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=list:-1,shift:2
set sbr=|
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
call setline(1, ['* é 日本語 😀 abc-é日本語-é 😀-é é-abc', '10: delta-epsilon, kappa/lambda'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! 60l
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set cpo+=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['    日本語 😀😀', '	ab, alpha, mu.nu	kappa/lambda delta-epsilon, x - kappa/lambda alpha - theta;iota  theta;iota, x - supercalifragilistic	', '        日本語-😀 abcd 日本語 dabc abcé-日本語日本語 😀😀 é 日本語 é éé 😀 é-d-'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(3, 20)
call add(g:r, Where())
call cursor(2, 100)
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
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
call setline(1, ['10: beta supercalifragilistic gamma zeta,eta theta;iota	theta;iota - ', 'x - supercalifragilistic, delta-epsilon alpha	x, zeta,eta - zeta,eta, delta-epsilon  theta;iota x - ab  ab, x, theta;iota - ab	alpha supercalifragilistic	'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 60)
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
silent! normal! 0
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=shift:-2,min:30
set brk=. 
set sbr=>\ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['        dccceccfdbcd caecdbcdeafbdabddddefaefdcdffd '])
let g:r = []
normal! gg0
silent! normal! k
call add(g:r, Where())
call cursor(1, 130)
call add(g:r, Where())
call cursor(1, 60)
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set brk=,;
set sbr=>>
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
call setline(1, ['beta	alpha alpha  delta-epsilon'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! gk
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:3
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
call setline(1, ['* mu.nu mu.nu  ', 'mu.nu	zeta,eta beta - delta-epsilon, '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
call cursor(2, 20)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=column:6,list:-1
set sbr=>\ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zeta,eta beta, kappa/lambda - ', '	😀é 日本語-abc😀 d-d d 日本語 abc é-d'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! 3gk
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(2, 60)
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=list:-1
set brk= 
set sbr=>>
set cpo+=n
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
call setline(1, ['	😀 日本語 日本語😀 é d-日本語 日本語é 😀日本語 abc é-é é-😀 é-日本語 😀 abc 😀 abc-', '	theta;iota', '    é d-日本語-日本語-abc-日本語 abc-日本語-'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 40)
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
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
call setline(1, ['	- alpha	gamma - ab ab ab  theta;iota, ', '  d d😀 日本語-'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 60)
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set brk=a
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  alpha, theta;iota - beta - ab, ab x, alpha  mu.nu supercalifragilistic	', '  ab	beta theta;iota delta-epsilon  supercalifragilistic  kappa/lambda  gamma, supercalifragilistic	beta, beta x - theta;iota  gamma alpha ab - gamma	', '10: zeta,eta - delta-epsilon	beta '])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 130)
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:3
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
call setline(1, ['mu.nu, delta-epsilon, mu.nu	gamma - ab  gamma beta  x - theta;iota	', 'mu.nu alpha  kappa/lambda beta -', 'ddfdafcabcfb'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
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
call setline(1, ['1. x, alpha	delta-epsilon theta;iota - kappa/lambda  alpha - zeta,eta - gamma beta ab mu.nu, alpha  ab  zeta,eta	theta;iota - theta;iota, beta delta-epsilon', '10: 😀 😀-é 日本語-abc-日本語é abc-abc déd 😀 😀abc😀-日本語abc ddd-d dé-日本語-d-abc日本語-😀-d日本語 abcd-😀 abc é é 😀é-😀 d é😀😀 é d é 😀 d 日本語 d-é 日本語 dabcd é 😀 😀日本語😀 abc 日本語-'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! w
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(1, 60)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=sbr
set cpo+=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  2) é-d d', '10: ddceacebc edbff!cbfddccaecceaefbeeacdccbdefba!daeaacdcebcdaebb bdaaccdefabfbdc dceefaf!bacabcaadccddfedceedded eedebcabaebccfad!adef ecdddbebddcfbdfccacbaacef'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! 100l
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=shift:2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	bebcbffadbdababdccacdbcafaea cadebbceeef decdaedcddefcb!caadcddcaaebababadcfdacaaabcec afdbeb!addbefaaeff dcca!cacbcecaffbadcffbddfebbef bbebcfeccfafcdbdbeaebadcdffcff '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! gk
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set brk=e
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
call setline(1, ['        beta - kappa/lambda - mu.nu, delta-epsilon beta delta-epsilon	'])
let g:r = []
normal! gg0
silent! normal! g0
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
silent! normal! 30l
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=shift:4,shift:1,sbr
set brk=,;
set sbr=>\ 
set cpo+=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['supercalifragilistic  ab, gamma'])
let g:r = []
normal! gg0
silent! normal! gg
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=column:6
set sbr=+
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
call setline(1, ['* acbaedbabddcceddbeb bcdccccfdcaedcddc bdccdfbecddbefabfba eeebfccbebbbba!fbaebaecabeffbadfbaeb!eccaddbfeaaaaeeacb!', '10: gamma, gamma theta;iota, beta, zeta,eta  mu.nu supercalifragilistic	', '  alpha - beta, ab	mu.nu, kappa/lambda	delta-epsilon theta;iota  x alpha, beta gamma	alpha kappa/lambda  alpha - theta;iota, delta-epsilon kappa/lambda	'])
let g:r = []
normal! gg0
silent! normal! gM
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
call cursor(3, 130)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=shift:-2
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
call setline(1, ['	gamma alpha mu.nu, beta mu.nu, gamma theta;iota - theta;iota, mu.nu theta;iota	theta;iota	alpha, zeta,eta'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
call cursor(1, 130)
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set brk= 
set cpo+=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	gamma, x  delta-epsilon, x  mu.nu  '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=min:30,shift:-2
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
call setline(1, ['10: bcabfbbbbdceafcafabeebdfcbce!'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! 3gk
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
silent! normal! gg0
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
call setline(1, ['* supercalifragilistic	supercalifragilistic ab zeta,eta - mu.nu, ab  ab  delta-epsilon	kappa/lambda - delta-epsilon	zeta,eta - kappa/lambda	delta-epsilon', '    cadcfbb fcbdaeb bbcffdeeddfecbbdbaccfceabe!dabbeefaedfbcecdac febeadfbbbdaadbdf!ccbfdedbeacddfdacafbeecdaca!deebfcfdbffedfadaf aeafafbeccacf ddd bdabaefcacebcddafaa'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! 10l
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
call cursor(2, 100)
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
call cursor(2, 100)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=list:-1,column:3,sbr
set brk= 
set nu
set cpo+=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha, kappa/lambda, alpha - ab, ', '        abc ', '  2) bdcbaadedfcdfcfaddedfeaabebaa!eaaadcabdaaffaabeecf!deffbbaedcbfdcceebfaddcaedcdaf b!acbbbeabafccbadfbfbcfaabafc deaacdfdeeffabbc eff!bcecebbeeaeecfbaaf '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 130)
call add(g:r, Where())
silent! normal! 30l
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=list:-1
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
call setline(1, ['  2) fdcabffaebfcaae dfcfdbeadaccdadbcae!'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
silent! normal! 0
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=list:2,shift:1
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
call setline(1, ['    fefbfffcacfa afcfdbcceabbabcceebefcdeccd dbbaabfaabfafaefcea!'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! e
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
call cursor(1, 60)
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1,column:6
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
call setline(1, ['    d 日本語', '    abc😀 😀 abc-日本語 d日本語-d 😀-日本語 abc-abc-日本語 😀-日本語-😀 日本語abc-日本語😀 d-d-😀 😀-日本語 日本語 abc 😀 é😀-日本語 é-é d-日本語 😀-😀é 😀d d dé 日本語 abc dabc-é-😀-abc-abc abc-😀-d 日本語'])
let g:r = []
normal! gg0
silent! normal! gj
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=min:10
set sbr=NONE
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['10: zeta,eta, ', '* 😀-😀-é-é-', '😀 abc-d日本語 abcabc 😀 d 😀😀 😀😀-éabcd é 😀abcabc 日本語 日本語-abc 日本語d-😀-abc日本語😀 abcd d-d 😀😀 日本語 日本語 😀é 日本語 d日本語日本語abc 日本語é abc😀-abc 日本語-😀-日本語 😀 😀 😀 😀日本語-d-d d '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! G
call add(g:r, Where())
call cursor(3, 60)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=shift:2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	😀abc abc 日本語dd abc-é-日本語 d-é-😀 abc-😀 dd 日本語 d d-😀😀 😀 😀-日本語-', 'kappa/lambda beta ab	kappa/lambda	supercalifragilistic - supercalifragilistic, alpha - ab - ab, zeta,eta	', '        mu.nu delta-epsilon, alpha'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 100)
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=min:10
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
call setline(1, ['dacdeaeadcafccecaaddbdfaafccf ', '10: éé 😀 abc 日本語😀-d 😀-é d-é abc-éd abc abcd-😀-abc 日本語abc 日本語 d-日本語-日本語 日本語 abc-é déabc d d é 😀-abcé 😀 😀-abc 日本語-日本語 é abc-日本語 éabc abcd-😀 d d😀-éé é 日本語 ', '    😀éé dabc 😀-d-日本語-é abcabc-😀 日本語 éé 日本語-d abc-d é 😀 d abc'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! g^
call add(g:r, Where())
call cursor(1, 130)
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
call cursor(2, 100)
call add(g:r, Where())
call cursor(2, 130)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=column:6,list:-1
set brk=a
set sbr=↪\ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['10: gamma	ab, zeta,eta, gamma  theta;iota gamma	gamma x - kappa/lambda', '    zeta,eta ab theta;iota - alpha - theta;iota, x theta;iota	supercalifragilistic, supercalifragilistic', '        supercalifragilistic ab - ab - mu.nu theta;iota, zeta,eta mu.nu - ab, mu.nu delta-epsilon	gamma'])
let g:r = []
normal! gg0
call cursor(3, 40)
call add(g:r, Where())
call cursor(2, 60)
call add(g:r, Where())
call cursor(3, 40)
call add(g:r, Where())
call cursor(2, 80)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
silent! normal! gg0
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
call setline(1, ['beta beta delta-epsilon - kappa/lambda ', '    日本語-d '])
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
call cursor(2, 80)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set brk=e
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	- beta - gamma	delta-epsilon theta;iota, theta;iota ab zeta,eta - kappa/lambda	zeta,eta supercalifragilistic,', '	- fbbd aafddeeaddbfcbdccabcefcbde dbbcbaaeeacaebefaec faa abbfc'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 130)
call add(g:r, Where())
call cursor(2, 60)
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=shift:2,shift:1,sbr
set brk=,;
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	- beta  alpha ', '        beta supercalifragilistic - delta-epsilon, theta;iota	supercalifragilistic	kappa/lambda, kappa/lambda '])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['10: bcafadfbfcfbbaccedff ', '    supercalifragilistic, kappa/lambda mu.nu theta;iota delta-epsilon -', '	ab  mu.nu beta	ab	mu.nu - x, theta;iota ab	x mu.nu - x - kappa/lambda - ab	ab kappa/lambda	mu.nu - beta  supercalifragilistic - zeta,eta, mu.nu alpha '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(3, 100)
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
call cursor(3, 2)
call add(g:r, Where())
silent! normal! gg
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=shift:-2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	- alpha - alpha, gamma beta theta;iota theta;iota zeta,eta x alpha kappa/lambda - ab, alpha, ab beta', '10: gamma delta-epsilon, gamma ab	kappa/lambda	supercalifragilistic  beta kappa/lambda beta supercalifragilistic	', '        alpha	delta-epsilon	alpha theta;iota kappa/lambda - '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! ge
call add(g:r, Where())
silent! normal! 0
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
call cursor(2, 60)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set brk=e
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
call setline(1, ['eacdaab aabedbffbaebaeeb ddebdfbcefcdbe', '* beta	theta;iota mu.nu kappa/lambda zeta,eta theta;iota	alpha	gamma  mu.nu	kappa/lambda theta;iota', '😀 abc 😀éé d-abc😀 é😀-d-d-é abc😀 é d日本語 abc-d abc abc abc日本語-日本語 d 😀-d 😀abc é-d d-日本語é😀abc dd😀 d-😀-日本語'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(3, 60)
call add(g:r, Where())
silent! normal! gg0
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
call setline(1, ['gamma theta;iota,', '  2) 日本語 日本語abcé-é 日本語-d d日本語 dé 日本語 日本語-😀 日本語 d 日本語-abc éabc 日本語 日本語-abc-abc 日本語😀 abc 日本語-dé abcabc ', '	- befbfacafffafabbedcbdddafc'])
let g:r = []
normal! gg0
silent! normal! gM
call add(g:r, Where())
silent! normal! 30l
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
silent! normal! gg0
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
call setline(1, ['10: 日本語-日本語', '  2) gamma	', '    gamma	'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! 0
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(2, 80)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=shift:2
set brk=. 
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
call setline(1, ['  2) delta-epsilon	delta-epsilon, alpha  zeta,eta  mu.nu	alpha mu.nu - supercalifragilistic	theta;iota, ', 'supercalifragilistic'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where())
call cursor(2, 130)
call add(g:r, Where())
call cursor(2, 60)
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=column:6,shift:2
set brk=,;
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['1. gamma supercalifragilistic kappa/lambda	kappa/lambda delta-epsilon delta-epsilon - x kappa/lambda, ', '	kappa/lambda	mu.nu - mu.nu, alpha  alpha	ab kappa/lambda - theta;iota delta-epsilon alpha	ab - supercalifragilistic	gamma	supercalifragilistic, zeta,eta -'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 60)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
call cursor(2, 20)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:3,min:10
set brk= 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bdfecacebadebb!aefffdfacccfaadfaeffeaca ba dbebebcecfaadeecbbefbedffcac'])
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=list:-1,shift:1,sbr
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
call setline(1, ['	- beta	kappa/lambda mu.nu supercalifragilistic ab  kappa/lambda mu.nu, beta ab delta-epsilon  supercalifragilistic, kappa/lambda  alpha, mu.nu	supercalifragilistic', '10: beta - supercalifragilistic, zeta,eta, kappa/lambda x theta;iota,'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(2, 130)
call add(g:r, Where())
call cursor(1, 60)
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
call cursor(2, 80)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=list:2,shift:1,sbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x - x	supercalifragilistic alpha	x - alpha	kappa/lambda	beta	', '  2) ffaabbdbcacfaaa!fefaabaecdbdecbcffeddbffaaaaeb ecddfccfccbcebe ', '10: ab, gamma beta zeta,eta x - beta - kappa/lambda  alpha	zeta,eta	'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=column:3,sbr,shift:1,sbr
set brk=. 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['    delta-epsilon  supercalifragilistic  ', 'fbcecdaebcfdabfbfcda', '1. badcfdabfebbabcbceabcccc'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! gj
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
call cursor(3, 40)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=shift:4
set sbr=↪\ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zeta,eta delta-epsilon', '  2) cacebfceaecbdfb fccdfdebbfcaceff eacdccfffffdfefadaadbeccafa!bcbcd!aaaaccfdcfefdeafbadedddfec cbbaeaabaddffbafddfabdb!', '  x delta-epsilon'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! gk
call add(g:r, Where())
call cursor(2, 130)
call add(g:r, Where())
call cursor(3, 100)
call add(g:r, Where())
silent! normal! gg
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=min:10
set brk=a
set cpo+=n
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
call setline(1, ['	- delta-epsilon  ', '  2) supercalifragilistic, theta;iota	delta-epsilon  gamma	beta	', 'aeabdcfaeaabcebbcebbeccbdb febeadcfebbefecbe!fecbbaeecefcc cdcfdebcff!'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=shift:-2
set brk= -
set sbr=>\ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['    ab - alpha supercalifragilistic ab mu.nu  kappa/lambda	ab kappa/lambda	gamma delta-epsilon ab	delta-epsilon, ab - beta  supercalifragilistic alpha', '	- cdebbaaddcfdbafc!cbdacbbfdadbc!fafefefddffbbcf bbdadbccafadfefaedcedcbcfbdbe ddbcaedddadfcceadadbefdb!acbaaedbcabfbeabe edcdecefabde ddddadbdafededdfb', '    mu.nu kappa/lambda kappa/lambda delta-epsilon  supercalifragilistic '])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(2, 130)
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
silent! normal! 0
call add(g:r, Where())
call cursor(3, 40)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set sbr=↪\ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語😀-abc-abc 日本語-日本語 é abc-éd d-dé é 日本語-abc-abcabc-d é d-d日本語 ', 'ab ab	alpha, x ab, zeta,eta beta	', '10: alpha	kappa/lambda - supercalifragilistic - ab	delta-epsilon mu.nu supercalifragilistic x - x  kappa/lambda	gamma - kappa/lambda, beta x  kappa/lambda,'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! gj
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set brk=e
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
call setline(1, ['1. delta-epsilon supercalifragilistic'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 130)
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
call cursor(1, 60)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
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
call setline(1, ['delta-epsilon - gamma - beta	theta;iota x ab	kappa/lambda  supercalifragilistic alpha, zeta,eta - kappa/lambda -'])
let g:r = []
normal! gg0
silent! normal! 3gk
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
silent! normal! gg
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set brk=a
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
call setline(1, ['theta;iota  ', '    theta;iota, alpha - ab, kappa/lambda', '1. 日本語-éabcé 日本語 日本語 😀 日本語😀 é d abcd d 😀 dé-日本語 d abc-日本語é é-abc日本語abc😀 abc日本語日本語-d 日本語日本語 😀é日本語日本語 '])
let g:r = []
normal! gg0
silent! normal! b
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(2, 100)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:3,min:30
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
call setline(1, ['10: 😀 é-😀d-', 'theta;iota - theta;iota, delta-epsilon ', '10: bdffcdedbcaccbff!ffeecbffcbedcadadacbeecdabfdcf!'])
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
call cursor(3, 80)
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set brk=. 
set sbr=|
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
call setline(1, ['é 😀 d abc 😀😀日本語😀é 日本語d 😀-abc dabc 😀é-😀 日本語 😀 日本語-日本語 日本語 abc-', '* zeta,eta '])
let g:r = []
normal! gg0
silent! normal! g0
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
call cursor(2, 130)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set brk= 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['10: x - zeta,eta', '	- kappa/lambda', '        mu.nu zeta,eta gamma, zeta,eta supercalifragilistic  '])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! 0
call add(g:r, Where())
call cursor(2, 80)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=shift:4,shift:-2
set sbr=↪\ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['* mu.nu - mu.nu - gamma  x alpha - mu.nu	beta  delta-epsilon  gamma	gamma, delta-epsilon theta;iota ', '😀 abc é éé é 😀abc😀-abc abc-d-😀 😀 日本語-😀 😀-d d 😀 abc é é日本語 😀abc-', '    zeta,eta	'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! j
call add(g:r, Where())
call cursor(1, 130)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set sbr=↪\ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	- eeffcfb', '	- b!feaaafadabdbefffb dabeddfeafeffeaecfecdaacdcbb efaabefacdabeaabdcebdbfcafded'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(2, 100)
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=list:-1
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bebdbbcadfcebaecefbd bbcbdabaeddabebfcdcfb becbdacaccfffcdddcfeafffdeeade!', '	- acfbaabfbdaacaede ddebecbafcddeefffcdbfcdba'])
let g:r = []
normal! gg0
silent! normal! $
call add(g:r, Where())
call cursor(2, 60)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=column:3,sbr,min:10
set brk=,;
set sbr=|
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['        zeta,eta	supercalifragilistic - beta, supercalifragilistic -'])
let g:r = []
normal! gg0
silent! normal! g$
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=sbr,min:5
set brk=,;
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['d-abc é 😀日本語😀-é-é d d 😀 é éabc 😀 abc abc 😀 abc-😀-😀 é-d d-abc😀日本語 é é abcd d 日本語 é-d 日本語-日本語-é abc 日本語 abc-abc abc é é-abc-😀 é 😀 d😀-é é 日本語 😀-😀abc日本語 日本語 '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! gg
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=shift:4,column:3,sbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta  zeta,eta, zeta,eta - alpha, supercalifragilistic delta-epsilon, zeta,eta	kappa/lambda - supercalifragilistic'])
let g:r = []
normal! gg0
silent! normal! 10l
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=shift:-2,list:3
set brk=a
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
call setline(1, ['* baffaebcfaafedfabbebecbbceeabb ', '  zeta,eta	theta;iota	delta-epsilon supercalifragilistic kappa/lambda', '  d abc abc-é 😀 😀 日本語 é 😀 😀-日本語 😀 😀 日本語abcd😀-abc 日本語abc é-abcdabc-日本語-d é 日本語 é 日本語 d-日本語 abc 日本語-日本語😀 😀é d-日本語 日本語 abc日本語 é日本語d 日本語abc-d日本語 😀-abc-abc'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
call cursor(1, 60)
call add(g:r, Where())
call cursor(2, 60)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=min:30
set brk=e
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['1. x - beta ', '  2) x - zeta,eta -'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! 4gj
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set sbr=|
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
call setline(1, ['  2) beta'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! k
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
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
call setline(1, ['    alpha ', '1. abc 日本語'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! gg
call add(g:r, Where())
call cursor(2, 20)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=sbr,min:10
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	gamma	supercalifragilistic, x, ab	beta  theta;iota - gamma beta	kappa/lambda	mu.nu  delta-epsilon mu.nu, ', '        delta-epsilon beta - theta;iota supercalifragilistic - gamma beta  zeta,eta  ab  mu.nu  beta	', '  supercalifragilistic delta-epsilon alpha	beta  kappa/lambda	kappa/lambda theta;iota kappa/lambda delta-epsilon, '])
let g:r = []
normal! gg0
silent! normal! j
call add(g:r, Where())
call cursor(1, 60)
call add(g:r, Where())
call cursor(2, 80)
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set brk=e
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['becbbceafceeadbadeacdefddfdfa!', '        éd dabc-é😀-é-😀d 日本語 😀-dd abc d-日本語abc-d d-d-abc-é-abc '])
let g:r = []
normal! gg0
silent! normal! 0
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
call cursor(2, 100)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set sbr=|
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
call setline(1, ['* delta-epsilon delta-epsilon ab	beta supercalifragilistic zeta,eta '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 130)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set sbr=|
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	supercalifragilistic -', '	- beta alpha theta;iota beta, beta - kappa/lambda	supercalifragilistic, theta;iota  alpha beta - beta', '  aeffbbb defebeefecadeeafbbeeba dbdcccfadccaebbccbcdceaad bdbddabeedebeebeacddabb '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(3, 80)
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
call cursor(1, 130)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set sbr=NONE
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
call setline(1, ['        日本語', '    debccbceafcf ca!fdecccbeefdeb bf ef bdbdbbbeaadcbbffffbadaacaca!dacbaad!aebecdecad d cbfcbafccfbbeccaccb!fbbbefcabddcaccaaacad feffacdfcebcbadefaebcbcddabc '])
let g:r = []
normal! gg0
silent! normal! gM
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=column:6,min:30
set brk=,;
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['fbeadedfacaecadbeafceafbbe!edfaceeeebeedeeab cffebdcbcaefeefefadebe acbee!fbfbbfecfbfcfaafdafdbaecd ccbefcfeea!cbcfcaebeecdaebfbf fbbcdacdcccbdbbfadddd!', '	dacbbaaeaddb', '* kappa/lambda	kappa/lambda	alpha theta;iota zeta,eta zeta,eta beta	mu.nu x kappa/lambda mu.nu	gamma supercalifragilistic zeta,eta	x	ab	supercalifragilistic - '])
let g:r = []
normal! gg0
call cursor(3, 40)
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=shift:4
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha, alpha', '* fcfaaecfeeaebcfcfbabd ddfdfadeecdbfebeabee!cfbdeecceefacbadcaaee', '10: x - alpha - x x, mu.nu, x	theta;iota, kappa/lambda	gamma -'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
call cursor(2, 20)
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
call cursor(3, 60)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=shift:2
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
call setline(1, ['	- alpha, delta-epsilon, gamma	gamma, beta kappa/lambda ab  ab, delta-epsilon mu.nu, supercalifragilistic delta-epsilon - mu.nu - ab	supercalifragilistic', '1. delta-epsilon - mu.nu x theta;iota - delta-epsilon  gamma, '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 40)
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:2,shift:1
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
call setline(1, ['  2) zeta,eta beta - alpha  ab  gamma  theta;iota - x mu.nu	zeta,eta  theta;iota, alpha alpha	theta;iota kappa/lambda - gamma mu.nu	supercalifragilistic - '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 100)
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
silent! normal! gg
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=column:3,sbr,min:10
set sbr=↪\ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['    kappa/lambda, supercalifragilistic ab - beta, x  zeta,eta, beta theta;iota	mu.nu	kappa/lambda - beta  x, mu.nu x ab alpha	alpha mu.nu, theta;iota -', '1. mu.nu, gamma x - kappa/lambda, gamma	x, x, ab - zeta,eta zeta,eta	x  x - delta-epsilon supercalifragilistic - '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set sbr=+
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
call setline(1, ['	beta	ab, mu.nu  gamma  delta-epsilon	kappa/lambda	supercalifragilistic	ab - alpha  kappa/lambda	supercalifragilistic  supercalifragilistic	zeta,eta	beta - ', '1. acb!acaaaeabafbcaabfccddbdefc ebbcbddefdaceabff ceadadeedfbbdeedacefcfefeaaae!dfefdceeafdecbceafbfbd '])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 130)
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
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
call setline(1, ['1. faadfdac!debedfdcb cfcebbeebdecfdcbafb', '    abc-é-😀é-日本語-é-😀-abc 日本語 d-é d😀-abc dabcd-😀é-d d 😀-d abc ', '  2) mu.nu alpha x - gamma  zeta,eta - ab ab alpha, mu.nu, supercalifragilistic'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! gm
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=shift:2,list:2,shift:1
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
call setline(1, ['* fbdcebfdbcdeaccdacaeacdefdac'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
silent! normal! gg
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set brk=a
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	- alpha, zeta,eta, kappa/lambda'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=min:5,list:2,shift:1
set brk=. 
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
call setline(1, ['  mu.nu, theta;iota	delta-epsilon - mu.nu gamma gamma, x x  ', '        d', '    gamma	theta;iota, mu.nu alpha, ab  x  theta;iota zeta,eta - x alpha, gamma  gamma - beta x, zeta,eta, ab  kappa/lambda alpha, alpha	beta gamma ab, '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! gj
call add(g:r, Where())
call cursor(3, 60)
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=sbr
set brk=a
set sbr=>\ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['* mu.nu	kappa/lambda, beta - kappa/lambda  beta - ab - x - mu.nu - delta-epsilon  theta;iota - beta -', '  2) gamma alpha - gamma  x	kappa/lambda alpha beta mu.nu  gamma beta  supercalifragilistic  alpha,', '	- adbcaeebadcefabafbabbdbc ebffcbfafecbd '])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 100)
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=min:10,list:2,shift:1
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
call setline(1, ['	- é dd-éd 😀 😀dd d日本語-😀 é😀abc 😀😀 éé-abc 😀 abc-éabcabc-😀abc 😀'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 80)
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=shift:1,sbr,shift:2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	- supercalifragilistic, beta	x x  gamma theta;iota - theta;iota	theta;iota supercalifragilistic, mu.nu	theta;iota	mu.nu  alpha supercalifragilistic, ', '    zeta,eta, zeta,eta	zeta,eta	beta  gamma  gamma, supercalifragilistic, theta;iota  delta-epsilon	x  zeta,eta  alpha, supercalifragilistic, x ab	alpha	'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
call cursor(2, 100)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=list:2,shift:1,list:-1
set sbr=|
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  f fddfbcceca fdbcbbcaecfecdcfc becbecfbfdeadbbaadefcfaadac!ccfefdebeeafaccdeeecedbefba af!ecbdfceddcdbacfcaadaa'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=min:5,sbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	- x	kappa/lambda	alpha - zeta,eta zeta,eta  mu.nu - theta;iota, x	alpha - delta-epsilon	mu.nu gamma zeta,eta  beta - kappa/lambda	theta;iota	ab, x	zeta,eta,', '  mu.nu - gamma	beta - theta;iota supercalifragilistic, mu.nu beta mu.nu - ab x theta;iota, alpha - kappa/lambda  x alpha - zeta,eta alpha	alpha x  ab, ', '	supercalifragilistic'])
let g:r = []
normal! gg0
call cursor(3, 80)
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
call cursor(2, 20)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:2,shift:1,column:3,sbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['* alpha  supercalifragilistic  kappa/lambda theta;iota, delta-epsilon	ab mu.nu x beta zeta,eta kappa/lambda,', '	- mu.nu, '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 100)
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
call cursor(1, 60)
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set brk=. 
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
call setline(1, ['gamma beta x beta, supercalifragilistic, mu.nu zeta,eta	mu.nu delta-epsilon, supercalifragilistic, kappa/lambda,'])
let g:r = []
normal! gg0
silent! normal! w
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=shift:2
set brk= 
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
call setline(1, ['        acaacbffbdaba!e!dabebdbbbc!aaebcbdaafebfbbdfebecf!aabbdacacfaec cbacbec bfcdceacddcce aaedacabeafbdfdbfdcffee!'])
let g:r = []
normal! gg0
silent! normal! gj
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set sbr=↪\ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  x x beta', '	gamma zeta,eta - gamma ab  delta-epsilon', '	- theta;iota '])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(2, 100)
call add(g:r, Where())
silent! normal! gg
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set sbr=NONE
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  2) defddaedadfaabddfcdaebe aaeadbbafcfdeebbffabdccddfa!bfbae ', 'gamma x - zeta,eta - ab  zeta,eta x, kappa/lambda alpha	gamma - gamma  x - theta;iota	alpha - mu.nu, ', 'gamma - zeta,eta x  kappa/lambda  theta;iota  supercalifragilistic,'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 130)
call add(g:r, Where())
call cursor(3, 100)
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=shift:2,shift:1,sbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['1. beta  ab delta-epsilon	zeta,eta - delta-epsilon - x	delta-epsilon zeta,eta, zeta,eta	zeta,eta - ab ', '  beta kappa/lambda ', '	gamma, mu.nu -'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! 3gk
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=min:30,shift:-2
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
call setline(1, ['ab x, alpha - theta;iota, beta delta-epsilon beta - delta-epsilon	x, supercalifragilistic	theta;iota theta;iota  mu.nu, theta;iota  zeta,eta, beta	beta,', '1. dacb cbfcebbaefdc abcddedcdbcbabbdacacffe!baeefdfeddfdbddedcfaaabcbba beaddacfcdaefcfccfec eafdcaeab!eaceae cfccbfccecaeaccddcbbaccdfc cefec fabfc '])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! g^
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
silent! normal! 30l
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=shift:2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	cadddbcbdfccaaeb adffeafddd cbbcadddeffafaddfeaaeb badecdbebbcddaaadedbcc caaaeff bccafcafbafdeabeecdd eceacfcaaecaacfea!cdefabfdaf eefeebefefafaaedbfebfbcce!'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 100)
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=min:5,list:2,shift:1
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['1. 日本語 é日本語 é-abc日本語 日本語é-abc日本語-é 😀abc 😀 日本語 é-d-é 日本語abc abc'])
let g:r = []
normal! gg0
call cursor(1, 130)
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
call cursor(1, 60)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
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
call setline(1, ['  2) alpha x	supercalifragilistic, zeta,eta  supercalifragilistic  supercalifragilistic	delta-epsilon'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
silent! normal! 0
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=min:30,shift:-2
set brk=,;
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  2) delta-epsilon  ab ab mu.nu - kappa/lambda  ab gamma x beta  ', '日本語 abc 😀-é é日本語-éé😀-d-é 日本語 😀 '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 40)
call add(g:r, Where())
call cursor(2, 130)
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=shift:2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	- abc-d abc-éabcé abc😀-😀abc é 日本語 abc-abc-é abc😀 😀-日本語 😀-日本語'])
let g:r = []
normal! gg0
call cursor(1, 130)
call add(g:r, Where())
call cursor(1, 130)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set brk= -
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['        cfcefaaefebbebcfdafbfbefcf ebaadccefffeeaaaeaaeebabefaecf db beabadcbdd adcfcccfddcafaebbabceda!', '10: aadaefedddecbaffacfd!cdfcfbaadddcfafaadab!accaaeb!bfffbfaec ccaaeafaddeea!fbebffefcebc cbacabcedacfe!beebebceafaaddcccecdddcaaafa dddbdafdfeeadbbabdbdbbceddd!'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! k
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=shift:1,sbr,shift:2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['1. delta-epsilon  x  theta;iota - x - x	theta;iota - alpha, supercalifragilistic gamma, gamma - supercalifragilistic	beta - zeta,eta, ab	delta-epsilon  ', '* theta;iota delta-epsilon  ab'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set cpo+=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	x supercalifragilistic kappa/lambda mu.nu ab, delta-epsilon - kappa/lambda  supercalifragilistic, mu.nu,'])
let g:r = []
normal! gg0
silent! normal! $
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=min:5,sbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['        x', '	- alpha mu.nu kappa/lambda x ', '        bcecdfcddffaaaffdcfebebef '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! gM
call add(g:r, Where())
call cursor(3, 80)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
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
call setline(1, ['  2) 日本語-d'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! ge
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=column:3,sbr,min:10
set brk=e
set sbr=>\ 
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
call setline(1, ['  2) supercalifragilistic  supercalifragilistic - ab - zeta,eta mu.nu x  mu.nu, alpha  theta;iota mu.nu - theta;iota, delta-epsilon	ab	zeta,eta zeta,eta,'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 40)
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=shift:4
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['        kappa/lambda  theta;iota	alpha - ab	kappa/lambda - supercalifragilistic theta;iota  x  ab - ab mu.nu, mu.nu - mu.nu, ab  alpha delta-epsilon zeta,eta -', '10: ab x theta;iota - beta	supercalifragilistic  x	ab  alpha', '10: adaeaaeaa'])
let g:r = []
normal! gg0
call cursor(2, 40)
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=list:3,min:30
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta  mu.nu, zeta,eta	mu.nu	beta  theta;iota	mu.nu - alpha supercalifragilistic mu.nu - ab x mu.nu	supercalifragilistic, '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 130)
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=sbr
set brk=e
set sbr=NONE
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  afdaeecafbadafcaaafcdedefdc!bfacafecaffc!bdbaaacfdabdb febfddcebfbacaabfdbccbccdcfdde fbfffdbefae b!dffcbeddaaeddbcda!ddbbaaeacadcffbefbfcfaeccbe cebded ', '* mu.nu, ab ', '	x - theta;iota	'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! 4gj
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set brk=e
set sbr=>\ 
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
call setline(1, ['        ab', '  2) kappa/lambda gamma mu.nu  '])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! gj
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=min:10
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['    acafbfe', '1. gamma	alpha kappa/lambda -', 'd-日本語abc 日本語abc é abc-😀abc abc é-d abc 日本語-abcabc 日本語d 日本語 d abc-日本語😀日本語 😀-日本語日本語😀日本語日本語-😀 abc 😀 é日本語 abc 😀-😀 édd 😀-é日本語-日本語日本語日本語abc-é 日本語abcéabc d d'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 130)
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
call cursor(3, 20)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set brk=,;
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
call setline(1, ['	- supercalifragilistic  gamma  alpha, ab zeta,eta, theta;iota	'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 60)
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=min:10,column:3,sbr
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
call setline(1, ['  2) theta;iota - zeta,eta - x zeta,eta, beta ab mu.nu alpha, zeta,eta kappa/lambda mu.nu	gamma theta;iota  kappa/lambda	alpha	alpha  kappa/lambda, zeta,eta', '        aadcedbdaecfdeccdbde!', '    mu.nu delta-epsilon supercalifragilistic theta;iota	x ab	'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 60)
call add(g:r, Where())
call cursor(3, 2)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=shift:2,min:5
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
call setline(1, ['bddcabfbdcdedaed ddcbdbbbacdfbbabfcaabfbdeebe babddb dbadeaffbaeefabcaafeaecccbf!', '10: 😀 éd😀-😀日本語 😀 😀-😀😀日本語日本語é-é-éd abcabc é-😀😀-日本語 日本語é é-abc-'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 80)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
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
call setline(1, ['* zeta,eta,', '* alpha, gamma '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! gk
call add(g:r, Where())
call cursor(1, 60)
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=min:10,shift:2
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
call setline(1, ['    ab beta	kappa/lambda, alpha delta-epsilon - x	alpha delta-epsilon mu.nu - zeta,eta	ab - x  mu.nu - mu.nu mu.nu  theta;iota - delta-epsilon mu.nu, ', '        kappa/lambda supercalifragilistic, beta, delta-epsilon kappa/lambda  delta-epsilon	delta-epsilon	supercalifragilistic  gamma theta;iota, x - supercalifragilistic', '	delta-epsilon kappa/lambda gamma'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! 0
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
call cursor(2, 80)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set brk= -
set sbr=|
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	kappa/lambda alpha, supercalifragilistic - ab	delta-epsilon alpha  beta zeta,eta - ab  kappa/lambda - gamma mu.nu - supercalifragilistic - theta;iota', '1. delta-epsilon  ab	theta;iota  '])
let g:r = []
normal! gg0
silent! normal! gg
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
silent! normal! 30l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=shift:4
set sbr=NONE
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  2) alpha  x  gamma - delta-epsilon  ab, x mu.nu mu.nu, x theta;iota x - x  beta mu.nu - alpha	gamma, supercalifragilistic - x, kappa/lambda  gamma  ', '    alpha - delta-epsilon  alpha - ', 'ab  gamma beta  kappa/lambda  gamma - theta;iota - mu.nu	supercalifragilistic, zeta,eta delta-epsilon - mu.nu, mu.nu - ab - ab	x, gamma alpha, supercalifragilistic - '])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! e
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
call cursor(2, 130)
call add(g:r, Where())
call cursor(2, 60)
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=list:3,column:6
set cpo+=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dbeeebfddbfadacbbbdddfbdbffcff caaafeddbdecfdcacdbdafbabafd fedebdfcefcecce!dfcefaafebbabdaefdfcdfc bceadbbbccffbbca!a!d!bbbeccbbcdacbe edcbeeaacbdddbdcecabfcdb!', '	- x, x  mu.nu, zeta,eta	theta;iota alpha, beta ab  gamma  supercalifragilistic - theta;iota kappa/lambda	'])
let g:r = []
normal! gg0
silent! normal! 3gk
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set brk= -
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
call setline(1, ['	- ab mu.nu  ab kappa/lambda	zeta,eta ', '* mu.nu, alpha  supercalifragilistic, theta;iota - beta  alpha	zeta,eta beta - zeta,eta	ab delta-epsilon - '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! gM
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set brk= -
set sbr=↪\ 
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
call setline(1, ['日本語 😀日本語d😀日本語日本語 abc日本語 😀 😀 abc 日本語 éé é-😀 abc 😀 😀 😀-é 😀 é 日本語-'])
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
silent! normal! gg0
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
call setline(1, ['    fcedc!ddfcbabdaffdcebfbebfabec edabba e aabfc dfbfafedbefdec faee adcf!aefdeeaffbadaafc!cdb!eddfeaeacbdcfbabaa '])
let g:r = []
normal! gg0
silent! normal! 30l
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=shift:1,sbr
set sbr=+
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
call setline(1, ['* éabcabc é-é é é abc-é-😀-😀abc é😀é abc d😀 d-d日本語 é 😀é abc-abc', '	- 😀 é d日本語-abcd d d abc abc-日本語-😀 d dé 😀-abc d日本語 日本語 日本語 日本語 d-abc éabc-😀-日本語 é é é 😀 日本語 日本語 日本語-abcd 😀 é-日本語-dd-😀-😀 日本語 abc 日本語😀abc d abc-é-日本語-dabc', '10: alpha,'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! gM
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
call cursor(1, 130)
call add(g:r, Where())
silent! normal! gg
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1,list:2,shift:1
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['1. beta, beta', '  cedfdbfaecccedba eeebdcbbccbefaebcfdadabdbfbb!', '	theta;iota x, kappa/lambda	beta beta x alpha	ab zeta,eta	supercalifragilistic beta kappa/lambda - mu.nu  '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 100)
call add(g:r, Where())
silent! normal! gg
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set cpo+=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['1. mu.nu - x kappa/lambda, delta-epsilon kappa/lambda  supercalifragilistic - mu.nu  alpha alpha  beta  ', '    supercalifragilistic  mu.nu  alpha  delta-epsilon gamma, mu.nu mu.nu	zeta,eta, x delta-epsilon - ab, kappa/lambda alpha  x, zeta,eta ab  x delta-epsilon'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 130)
call add(g:r, Where())
call cursor(2, 100)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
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
call setline(1, ['    é é 😀 ', '        dbdedfacbd eeffdeaffbfbabc bcfcafdf!edaaebfecadccbdcced babfcacabbaffafdeadffdaffdccaf edfeefdcad '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! ge
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=min:30,shift:4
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
call setline(1, ['* zeta,eta -', '10: alpha supercalifragilistic - mu.nu  delta-epsilon - x, kappa/lambda, gamma beta - beta - beta	x', '	- alpha	supercalifragilistic '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! gm
call add(g:r, Where())
call cursor(3, 60)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1
set sbr=|
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cdaafecaddbb', '10: x	zeta,eta - gamma, theta;iota'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! gm
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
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
call setline(1, ['  2) d-é 😀abcé 日本語-日本語 d日本語 😀é 日本語 abc é abc d d😀 d abc d d dd abc abcabc-日本語 é 日本語 abc-d-abc-日本語é😀 ', '        fdfdbeefdccddbb!bcfddcefaffecbaeafdfcffbccbdc dbcccceddafccaecfdcbfb eeaecfdcfebabeedcadfbdfdbcecfa!efebbacbccceebbaace bfdddddbeb ecab!feeccbdecfdabaabcbaa'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 60)
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
call cursor(2, 60)
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=min:5
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zeta,eta	beta	gamma, supercalifragilistic theta;iota, theta;iota -', '    dbaffbecafadfefdcce!fa fedcfc ', 'supercalifragilistic - ab  delta-epsilon'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(3, 100)
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
call cursor(3, 20)
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set brk=,;
set sbr=↪\ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	d-éabc d 日本語-abc-d 日本語-日本語 😀-abc 😀 d 日本語-abcabc d d 日本語é-é '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 130)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=shift:1,sbr
set brk= 
set sbr=↪\ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['1. alpha x,'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! k
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=min:30
set brk= -
set sbr=↪\ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['abc-d 日本語😀-d d abc-😀-dd éé日本語 abc😀 abc-abc é éé😀 d d 日本語-😀 abc abc 😀😀日本語 日本語 d 😀abc abc abc😀-😀 d abc'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 100)
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
silent! normal! gg
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
silent! normal! 0
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=column:6
set brk= 
set sbr=NONE
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	ab  gamma - alpha x  gamma delta-epsilon  gamma	gamma supercalifragilistic alpha - mu.nu supercalifragilistic', '        zeta,eta - gamma - supercalifragilistic - beta  gamma	delta-epsilon	ab  beta	beta delta-epsilon,', '  2) kappa/lambda -'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
call cursor(2, 80)
call add(g:r, Where())
call cursor(1, 60)
call add(g:r, Where())
call cursor(3, 40)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=shift:1,sbr,min:10
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['abc d abc abc 😀 dabc d-abc éé 😀 abc 😀 abc d 日本語 abc日本語 abc é ', 'delta-epsilon  beta gamma - ab ', '10: cbbdfbfdedcfadccacfebbdf '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 60)
call add(g:r, Where())
silent! normal! gg
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=shift:2
set brk=,;
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	ab	gamma, zeta,eta beta ab gamma	theta;iota  ab alpha supercalifragilistic	delta-epsilon - alpha mu.nu - gamma gamma ab, theta;iota	mu.nu	x theta;iota	'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! 0
call add(g:r, Where())
call cursor(1, 130)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 130)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=column:3,sbr,list:3
set cpo+=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['    supercalifragilistic - x delta-epsilon - ab	x kappa/lambda alpha	gamma - beta alpha theta;iota'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! gm
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
call cursor(1, 60)
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=column:3,sbr
set sbr=>\ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  2) addadebb!abfedcdcafdacaedefcbafff eabca cdcbbedeebfccecd de!caefacbabbafeeaaeac fceebacc adfbeaedeabcbbbacbce dbbefbbcaddbabecdffcf dbcaaccbfc!edccececdddaecfbffabbccfdbae', 'acedabdecbafcdfcebdaadacaacadd '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! 30l
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=shift:-2,min:10
set brk= -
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
call setline(1, ['    ab  theta;iota  x - beta zeta,eta,'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=shift:4
set brk=,;
set nu
set cpo+=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['        supercalifragilistic, ', '* x delta-epsilon', '1. ab  mu.nu - x beta gamma	kappa/lambda mu.nu  ab ab	gamma'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
silent! normal! 30l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=list:-1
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
call setline(1, ['	bbccedacabacbaadadbdfacffc fcaceabdfeceaababaddbcdfdfc!', 'é abc é日本語-é dd-d😀日本語 éé 日本語 abc-', '    beta, ab beta - gamma delta-epsilon, kappa/lambda - x delta-epsilon, zeta,eta - ab supercalifragilistic - delta-epsilon  theta;iota, alpha	beta mu.nu -'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 130)
call add(g:r, Where())
call cursor(1, 60)
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=list:3
set sbr=>\ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x alpha - theta;iota x - x  zeta,eta	x	kappa/lambda theta;iota -', '1. ab	mu.nu, theta;iota delta-epsilon, gamma  delta-epsilon	alpha x, x beta zeta,eta, delta-epsilon  ', '	feabefeccffeceaeae!'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 100)
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=shift:4
set brk=a
set sbr=>\ 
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
call setline(1, ['	- kappa/lambda, alpha - theta;iota, zeta,eta, theta;iota ab  theta;iota kappa/lambda mu.nu gamma  alpha theta;iota  gamma kappa/lambda - ab zeta,eta', '* mu.nu, gamma kappa/lambda	kappa/lambda, zeta,eta zeta,eta - alpha - delta-epsilon zeta,eta, gamma - ', '* dbfcebfcdacbcafdedaeddf!facdaefbdfbcacefde adddecefcbbccdaafdfeee!'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! gM
call add(g:r, Where())
call cursor(2, 20)
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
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
call setline(1, ['* kappa/lambda  ab - theta;iota  kappa/lambda theta;iota - supercalifragilistic - theta;iota  delta-epsilon ', '	- bedcfedefddecaeecbccffabcb!babfdfbbeeccdddbccfecfe fefafebadf!fbdeddefdbdffedfee baabdbabafbedd bebbabff!'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(2, 130)
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1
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
call setline(1, ['* cdecaffffddbceedfabadebfbdfedb dfdfddeacfdeeaeaebeedeeaef!ddaafbdbaebbfefabfbbefdbcdda cccdefccdbbdabffd bdadefbdafbffe efdadaadefffb feacffafaebccdecfdbfec'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 60)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:3
set sbr=↪\ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	- édabcd-😀-é abc d 😀 日本語 😀 abcéé é 😀😀日本語 éd-é-abc-abc😀 é 😀 ', '1. ab  x, zeta,eta  delta-epsilon '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! 30l
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
silent! normal! 30l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=shift:1,sbr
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
call setline(1, ['* é 日本語dabc ', '1. alpha, theta;iota beta kappa/lambda - kappa/lambda  gamma	delta-epsilon ab - supercalifragilistic  supercalifragilistic  x supercalifragilistic gamma'])
let g:r = []
normal! gg0
silent! normal! j
call add(g:r, Where())
call cursor(2, 130)
call add(g:r, Where())
call cursor(2, 100)
call add(g:r, Where())
call cursor(1, 60)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set sbr=↪\ 
set cpo+=n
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
call setline(1, ['1. 日本語é 😀d-d-日本語 日本語 😀 éééd-日本語 😀 d-d abcd 😀 d 日本語-日本語-日本語-日本語 ', '	deacdbbbdbdeaaedbabbcc'])
let g:r = []
normal! gg0
silent! normal! g$
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
call cursor(1, 130)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set sbr=|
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
call setline(1, ['* 😀 abc😀 é-d abc-😀 日本語-😀 😀 abc-'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
silent! normal! 30l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set brk=,;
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
call setline(1, ['déé 日本語 😀 😀é é-😀-abc-abc é abc-日本語 é-é-é 😀 日本語 😀d abc😀 😀😀abc', 'abcd😀-é-😀😀', '    😀d 日本語 é 😀 日本語 é-日本語 é😀é-d-é abc-日本語é-😀-日本語é-😀日本語 d日本語 😀d é-abc 日本語 日本語 é éd-😀 😀 abc😀 😀d é d abc '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(3, 100)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
call cursor(2, 20)
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=sbr,min:30
set brk=. 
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
call setline(1, ['        abcd-abcdé-é日本語-日本語 d', '  2) 日本語-abc-'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! gM
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['        mu.nu supercalifragilistic,'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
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
call setline(1, ['  2) cadeacdeddbaecefbdc ', '  é😀😀 😀dabc', 'bfba ecabbebaccffedbcebddf!cbbbfeebadcbbccefaf!bfafdfafdeebeaebdcedbedacbd!ffeadebedeeec!bc fbecbabaecdfc adbeaecdfdbdbeebadbecaacedeede cbccadcfcacbdadabbef'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! 30l
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=shift:1,sbr,sbr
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
call setline(1, ['gamma, mu.nu - gamma - x	theta;iota, mu.nu alpha - delta-epsilon  mu.nu kappa/lambda theta;iota  ab - theta;iota delta-epsilon, kappa/lambda theta;iota', '	😀 日本語日本語 abc 😀-😀 😀-abcd abc日本語-日本語-éabc😀-日本語 ddabc 日本語 日本語日本語 d 😀-😀 é é-é 日本語-d abc é-日本語 日本語 日本語 é😀abc-abc😀 d é abc d-d 日本語 😀 😀-éd 日本語-😀d abc-d d-d '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! gm
call add(g:r, Where())
call cursor(2, 60)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=column:3,sbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  ab delta-epsilon alpha supercalifragilistic mu.nu  mu.nu	ab  delta-epsilon theta;iota theta;iota	mu.nu', '	- edaa!aefefbccbdbaefedaa edbbbdfacbcecfafaac abbcbcebabbcaecdaadcdffcbeafe acad ebbcefdfb!aebebcbafdfffecadfffbdb ffdaaeefacebcbeffce cafbbb!cacdcecceccbfbdfeeabbff!', '  beta - theta;iota gamma	alpha'])
let g:r = []
normal! gg0
call cursor(1, 60)
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
call cursor(3, 40)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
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
call setline(1, ['        zeta,eta zeta,eta - kappa/lambda ', '        theta;iota -'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(2, 80)
call add(g:r, Where())
call cursor(2, 60)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=column:6
set sbr=+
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
call setline(1, ['  日本語日本語 😀😀 日本語 é d é d😀 d abc', '    theta;iota - x, x	beta zeta,eta gamma	ab - delta-epsilon, theta;iota	gamma beta delta-epsilon, ab -'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! gM
call add(g:r, Where())
call cursor(2, 80)
call add(g:r, Where())
call cursor(2, 130)
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set nu
set cpo+=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['kappa/lambda	alpha	alpha - x  zeta,eta - supercalifragilistic	theta;iota, alpha  alpha gamma  x - alpha - kappa/lambda  theta;iota zeta,eta	supercalifragilistic,'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! 4gj
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=column:3,sbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['* abc abcdéabc dé-😀-abc dd-éabc-日本語 abc éabc-abc abc é-d abc'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 60)
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=column:6,list:-1
set brk= 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  2) x - x - '])
let g:r = []
normal! gg0
silent! normal! k
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=list:3,shift:4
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
call setline(1, ['	x	delta-epsilon kappa/lambda	gamma	kappa/lambda  beta  kappa/lambda	mu.nu, zeta,eta - supercalifragilistic  delta-epsilon	gamma - delta-epsilon  mu.nu - '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! gM
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['10: adcefbfcce'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! 4gj
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
call cursor(1, 130)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=sbr,shift:4
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['1. c!dbeaeeefed ffefabecdebd cada aeddfcfccecaebafca!a fcadfcabdd ffefee!deffdefdbf efdfadefcecaecfbfcd cefeecffdefebfcbfaecaeafca bbebebbdaaabcbff feaafdaadfaabaddcdabaeedafed ', '	gamma, gamma  alpha  gamma ab theta;iota, gamma, zeta,eta  ', '10: supercalifragilistic	alpha, theta;iota, zeta,eta alpha x alpha - supercalifragilistic alpha	beta gamma gamma, theta;iota kappa/lambda	alpha  gamma	'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=shift:4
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
call setline(1, ['  alpha, x mu.nu  theta;iota gamma	kappa/lambda - beta mu.nu - zeta,eta - ab mu.nu  kappa/lambda	ab,'])
let g:r = []
normal! gg0
silent! normal! b
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=column:6,list:3
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha, kappa/lambda	', 'zeta,eta alpha	supercalifragilistic - kappa/lambda - beta -'])
let g:r = []
normal! gg0
call cursor(1, 80)
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=sbr,list:2,shift:1
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['* ab - theta;iota - mu.nu, gamma, ', '  2) alpha, supercalifragilistic x, alpha  theta;iota  supercalifragilistic, ab - theta;iota - gamma,'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! 3gk
call add(g:r, Where())
call cursor(1, 130)
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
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
call setline(1, ['	ccffbdbadc!acccaafaa feefebafcefbadaeecdcc eedfadfeaafdaaedafb baafeffccacacecadceb!efeefad ecdcabbceadafaedafeb!faacbcfe bcfdfbfafdcdfafbbebaecded ebcfbabfdbbcecbcbeeefebb!', '    x - kappa/lambda  alpha delta-epsilon	mu.nu	mu.nu delta-epsilon, beta  gamma	delta-epsilon alpha	', '    abc d😀-éé 日本語 d-é 😀 é d 😀 😀 abc 日本語 d-abc 日本語😀 abc dé-d-é-日本語abc d 😀-日本語d 日本語 é 日本語-日本語abc日本語 d '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! gM
call add(g:r, Where())
call cursor(3, 80)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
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
call setline(1, ['10: debfaebabceebabeddc!'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 130)
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=column:6
set brk=a
set sbr=>\ 
set cpo+=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['10: ab delta-epsilon, ab beta  ', '	x - theta;iota,'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 60)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=shift:-2
set brk=e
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
call setline(1, ['	- kappa/lambda mu.nu theta;iota - beta	kappa/lambda beta	gamma - ', '1. supercalifragilistic - '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! gM
call add(g:r, Where())
call cursor(2, 80)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=shift:2,list:-1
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
call setline(1, ['* delta-epsilon, zeta,eta supercalifragilistic,', '  😀 😀-😀 d 😀 abc é-é日本語😀 日本語 d abc-😀 😀-é 😀-日本語 d d-abc abc é abc-日本語 abc d éd-日本語 😀 d é-d-abc-d abc-abcdd-abc-é-😀-日本語abc 日本語-日本語 é-😀😀é 日本語 é-d dé 😀 😀-abc', '* mu.nu zeta,eta, ab, x  zeta,eta, theta;iota  delta-epsilon	mu.nu	beta - alpha supercalifragilistic	'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(3, 100)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
call cursor(1, 60)
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=list:2,shift:1,shift:1,sbr
set brk= -
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha, mu.nu, kappa/lambda, theta;iota ab  zeta,eta delta-epsilon -', '	- ab beta zeta,eta theta;iota gamma beta gamma  supercalifragilistic mu.nu  x	zeta,eta - alpha - gamma	'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 60)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
silent! normal! gg0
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
call setline(1, ['d-d éd é😀-', '1. zeta,eta - beta - x, alpha ab theta;iota alpha  theta;iota - alpha  ab, supercalifragilistic - theta;iota - gamma	delta-epsilon supercalifragilistic', '  gamma, x ab delta-epsilon beta delta-epsilon	ab - alpha, mu.nu  supercalifragilistic, ab  kappa/lambda'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 80)
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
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
call setline(1, ['    baadccabcdeac efceaecfaaeabbfddcdacd!', '  zeta,eta - supercalifragilistic, mu.nu - ab  mu.nu theta;iota - ab x, x  kappa/lambda  x - alpha kappa/lambda gamma delta-epsilon delta-epsilon  mu.nu	'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! 100l
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set sbr=↪\ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['10: x  kappa/lambda - ab  theta;iota  mu.nu  supercalifragilistic supercalifragilistic - gamma theta;iota	mu.nu	supercalifragilistic	zeta,eta delta-epsilon ', '	x gamma	mu.nu  supercalifragilistic alpha	ab	alpha	theta;iota, ', '* bfcdffcffeecebfadabbdcf '])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(3, 40)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
call cursor(3, 130)
call add(g:r, Where())
call cursor(3, 40)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=shift:2,min:5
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
call setline(1, ['	- alpha supercalifragilistic '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 130)
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=shift:1,sbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  2) d😀 abc-abcabc日本語 d d abc '])
let g:r = []
normal! gg0
silent! normal! 3gk
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
call cursor(1, 130)
call add(g:r, Where())
call cursor(1, 60)
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
silent! normal! gg0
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
call setline(1, ['	decfbfabdc dabcadfbebadcfbedeeddcadeb eabfbcfddbe eccdbcdbcacfedfddfabffafabdea', '	ab, kappa/lambda beta  gamma	x, supercalifragilistic  x, supercalifragilistic  '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 100)
call add(g:r, Where())
call cursor(1, 60)
call add(g:r, Where())
call cursor(2, 130)
call add(g:r, Where())
call cursor(2, 130)
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set brk= -
set sbr=NONE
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
call setline(1, ['	theta;iota - zeta,eta	alpha	alpha ', '        a!acacfacbabdfaddaaeaa ', '1. eafcdfacceebbccddbadfcc ceeedebdfebad dabefadaccadbbceddbf cf!eaabcbea aedffcdebeabdcddbadca cde bbffcbe cffaedfceffd dbecabebbbbacfffebfbefbc dfccacdbeaeacececaceb '])
let g:r = []
normal! gg0
silent! normal! gk
call add(g:r, Where())
call cursor(3, 60)
call add(g:r, Where())
call cursor(2, 100)
call add(g:r, Where())
call cursor(1, 60)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=sbr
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
call setline(1, ['  2) zeta,eta - kappa/lambda, beta, mu.nu	delta-epsilon - theta;iota	', '    eebbdceee afafeafecefceafaec bfdbefebaedacbfcef caafcabfecfafabadececbea bdbdddfeedcacfcaadeecd '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 60)
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=min:30,min:10
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['* zeta,eta gamma - beta x supercalifragilistic - beta zeta,eta ab beta delta-epsilon - ab beta  alpha, ', '    cfcccbabc!eeceedfcacecccbaaaefeaeffea', '10: supercalifragilistic -'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! 4gj
call add(g:r, Where())
call cursor(3, 100)
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=sbr,list:2,shift:1
set brk=,;
set sbr=NONE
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
call setline(1, ['        gamma	', '	x mu.nu mu.nu  zeta,eta theta;iota - x	delta-epsilon	x zeta,eta - '])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! b
call add(g:r, Where())
call cursor(1, 60)
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set brk= -
set sbr=>\ 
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
call setline(1, ['	- supercalifragilistic, '])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=sbr
set cpo+=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['* 😀-😀 😀-😀 日本語-日本語 é-abc 😀 é é-d éé 😀-abcé é-😀 日本語 é-😀 éé 日本語 d é😀 d 😀é é日本語-日本語 😀 😀-日本語 dd d abcdé 😀 😀 😀-é é abcdabc dabc 😀-日本語 d é😀日本語 日本語 日本語abc d日本語 ', 'feebba aefacbcdeabfbb!'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 60)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call cursor(2, 100)
call add(g:r, Where())
silent! normal! 30l
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set cpo+=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	- supercalifragilistic - kappa/lambda mu.nu  beta kappa/lambda - ', '	beta  mu.nu	gamma - kappa/lambda	delta-epsilon supercalifragilistic	'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! 4gj
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set nu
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
call setline(1, ['10: alpha  beta  theta;iota beta delta-epsilon, gamma alpha beta - zeta,eta - beta kappa/lambda gamma -'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! 0
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set sbr=>\ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['1. gamma kappa/lambda  alpha - '])
let g:r = []
normal! gg0
silent! normal! $
call add(g:r, Where())
silent! normal! 0
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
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
call setline(1, ['	- delta-epsilon  ', '    supercalifragilistic beta	beta	gamma theta;iota alpha - kappa/lambda theta;iota, beta	supercalifragilistic,', '        bcdceabfbabddbfba!bae aecbbcfedcfedacfdbd dedbedcbdfddccfb dcffbcafccacdacbacfeeebdfe eeaadfbcbdaddcdffdeceafbccecda'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(3, 100)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=list:2,shift:1,list:-1
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['10: beta - alpha - mu.nu - beta  mu.nu kappa/lambda zeta,eta  alpha, kappa/lambda, ab	beta supercalifragilistic	supercalifragilistic, theta;iota  ab kappa/lambda ', 'x	mu.nu delta-epsilon	x delta-epsilon, ab, beta mu.nu - mu.nu  '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
call cursor(2, 60)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=shift:4,list:3
set sbr=>\ 
set nu
set cpo+=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  2) ab - mu.nu	alpha  x, beta - ', '	abc abc abc日本語 日本語 abc 日本語 😀-'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! $
call add(g:r, Where())
call cursor(2, 80)
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=min:30
set brk=a
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	- 😀-é-d é é-é-abcé d-abc😀😀-😀日本語-é 😀 😀 😀-日本語-日本語-日本語 é d 日本語 é-日本語😀😀😀-😀d-日本語-d-d é é é 日本語 日本語abc日本語', '    delta-epsilon,', '	- abc 😀-abc-😀-é 😀 日本語abc 😀 abc 日本語-é éé é-日本語 é 😀 é abc-é 日本語😀abc-d-😀 dd d 日本語-日本語d é 日本語 d-abc é-é '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! 3gk
call add(g:r, Where())
call cursor(3, 80)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=min:30
set brk= -
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  dcafbbfbaf fffaefbefc cdbcffeffdecaaacdefaadfafced!bdbbddd!bebffcafcaeacedacebffbceeadae!effcdaccbba d!aadaefbbedfbddaeacbdacebafac aefedbcaddbfadfadcffcbebfeccec!', '    gamma  mu.nu  mu.nu  gamma kappa/lambda zeta,eta	gamma kappa/lambda	theta;iota, gamma  beta gamma	alpha	delta-epsilon - supercalifragilistic  supercalifragilistic - ', '        delta-epsilon -'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! g0
call add(g:r, Where())
silent! normal! 0
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=column:3,sbr,list:-1
set sbr=↪\ 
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
call setline(1, ['* delta-epsilon, supercalifragilistic -', '    beta zeta,eta - theta;iota, supercalifragilistic  alpha delta-epsilon kappa/lambda  kappa/lambda, theta;iota  kappa/lambda  supercalifragilistic alpha, ', '  zeta,eta - mu.nu, beta	kappa/lambda  gamma kappa/lambda	gamma  x ab - delta-epsilon	alpha, kappa/lambda -'])
let g:r = []
normal! gg0
silent! normal! 30l
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
call cursor(2, 80)
call add(g:r, Where())
call cursor(1, 60)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=shift:2,column:6
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['    theta;iota  gamma, ab - supercalifragilistic theta;iota zeta,eta, beta	ab x - supercalifragilistic	', '	- kappa/lambda zeta,eta - supercalifragilistic theta;iota, ', '    ab	theta;iota theta;iota zeta,eta zeta,eta, kappa/lambda  alpha alpha zeta,eta, theta;iota delta-epsilon'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! j
call add(g:r, Where())
call cursor(3, 80)
call add(g:r, Where())
call cursor(1, 130)
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
call cursor(2, 100)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set sbr=>\ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['        alpha, alpha zeta,eta, alpha gamma  zeta,eta - kappa/lambda, theta;iota beta	mu.nu	alpha	theta;iota, theta;iota - beta - mu.nu alpha  alpha gamma,', 'alpha theta;iota, zeta,eta  theta;iota - ab - supercalifragilistic, x supercalifragilistic gamma	x	theta;iota'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! 0
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=min:5
set sbr=>\ 
set cpo+=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['1. kappa/lambda, kappa/lambda	alpha  alpha kappa/lambda kappa/lambda	zeta,eta supercalifragilistic delta-epsilon mu.nu  beta alpha  beta  kappa/lambda	', '  2) beee abedecfebf!efcaefabcfdbaa bffcdeceecdadaafdef!bfbbacefefbceeabbdedbadce!ecccefeaefdbea bdfadcdbecabfcfebdfdaf'])
let g:r = []
normal! gg0
call cursor(2, 130)
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=min:30,shift:4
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
call setline(1, ['bfcbbfafef!cdeeffbabeadbbfbebcbdaacccd!fdceaadddcae!fda bfabfddd eebfadbeefdcdeebfdd fafbddaedfdffadf'])
let g:r = []
normal! gg0
call cursor(1, 100)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set brk=e
set sbr=+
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
call setline(1, ['        eadbfdbeecdeffbbbecfdbdbbdef '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 130)
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=shift:4
set sbr=↪\ 
set cpo+=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['        é-d d-é 日本語 😀 abc-d-😀 😀 éabc-abc 😀 abcd 😀-日本語d-é abcd abc abc😀 😀-日本語 abc-é abc😀 😀-d-é abcé 日本語-😀 d 日本語 d 😀😀 日本語-d abcé-日本語 😀日本語-abc 日本語 日本語 😀', '	- supercalifragilistic - kappa/lambda - x, zeta,eta - x mu.nu beta - beta, ab, beta  kappa/lambda kappa/lambda	theta;iota alpha - alpha supercalifragilistic -'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 40)
call add(g:r, Where())
call cursor(1, 60)
call add(g:r, Where())
call cursor(2, 100)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=min:10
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
call setline(1, ['	ddeeaaefbfaaaacbefcdcc dcdbbfeaeef eccdffebbfbfee abaecdbadaaee!bcccaffcfdaaacecbfffedceebd aedcadacbffdbddaff ', '	zeta,eta	theta;iota  gamma - '])
let g:r = []
normal! gg0
silent! normal! 100l
call add(g:r, Where())
silent! normal! 30l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=sbr
set brk=e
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
call setline(1, ['* delta-epsilon  beta gamma gamma delta-epsilon	gamma  theta;iota supercalifragilistic - theta;iota  mu.nu zeta,eta beta - ab ab - beta supercalifragilistic ', '  é😀abc 😀 é-日本語abc d-😀-日本語 abc 日本語 日本語 日本語-d 😀-日本語-日本語abc abc abc abc-😀é日本語 é é é abc 😀 😀-日本語é abc é ', '        d 😀-日本語é abc日本語-d abc'])
let g:r = []
normal! gg0
call cursor(1, 80)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=list:-1,list:3
set sbr=NONE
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
call setline(1, ['	dabc-abc-abc abcd-abc é 😀 d-😀 日本語 日本語 日本語é-ddabc 😀 é d abc-'])
let g:r = []
normal! gg0
call cursor(1, 100)
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=shift:-2
set sbr=|
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  abcabc-d-d 日本語 abc 日本語é d é abc-日本語 abc 日本語-日本語 d 😀-dabc 日本語 ', '        gamma - x zeta,eta kappa/lambda	supercalifragilistic - gamma, supercalifragilistic - gamma  ', '	- ab - delta-epsilon, zeta,eta kappa/lambda, gamma  alpha	alpha '])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! gm
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set sbr=|
set cpo+=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	- d é-日本語😀 abc é 日本語-😀-日本語-abc😀-é é-😀-é日本語-😀-😀-d 😀 😀 abc 日本語é é abcé-日本語 日本語éabc日本語日本語 abc-é日本語 d-abc'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! 10l
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=column:6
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
call setline(1, ['	- gamma gamma x, mu.nu	zeta,eta - x ab  ab zeta,eta beta  kappa/lambda'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! g^
call add(g:r, Where())
silent! normal! 0
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
call cursor(1, 130)
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=shift:4,list:3
set brk=. 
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
call setline(1, ['1. zeta,eta  zeta,eta	supercalifragilistic delta-epsilon  x '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 60)
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
silent! normal! gg0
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
call setline(1, ['  2) efaebefefdb!a!acdffdaeddadfbafdcafabe daddfefacebfdccdfe!edaffcebceeebedacedcaf effbdabdbeedeafccddbbdef!', '😀 abcé-日本語d abc abc😀d-é-d 日本語é-abc 日本語日本語-abc😀-日本語é-dd 😀abc 日本語 abc d 日本語-日本語 日本語 abc-abc é d-abcabc '])
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call cursor(2, 60)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=min:10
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
call setline(1, ['abc é-é dé 日本語 日本語d d 😀-é-😀abc-', '* alpha alpha kappa/lambda beta - supercalifragilistic gamma, kappa/lambda  zeta,eta - supercalifragilistic delta-epsilon kappa/lambda	ab	alpha  supercalifragilistic ', '* ab beta  alpha  kappa/lambda'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! $
call add(g:r, Where())
call cursor(3, 80)
call add(g:r, Where())
call cursor(3, 2)
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
call cursor(2, 130)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set nu
set cpo+=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['supercalifragilistic -', '  2) aecbadeebbbfefeddfcbfddfffdab acfddeeacb afbafeac!cbffacbcddecabeafbcdeeeccfdbf', '	- 😀dédabc '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! gg
call add(g:r, Where())
call cursor(2, 20)
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
silent! normal! 0
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=list:3,list:2,shift:1
set brk=,;
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['1. kappa/lambda	gamma, gamma mu.nu  kappa/lambda  zeta,eta, x kappa/lambda x - theta;iota theta;iota ', '	- fdbcdcfddecbdafeafefcbafcaefa!eeafbdfbaceccceadefefebcdfff fefaacbddbccafab cceaaa fcedadadbcdbdae!cbbfdbbaafbeaceacbeeabdabc bdcbfccfeeceefdcfcbdb', 'ffdebd!b!dadedeacdedabadaffdecdde!dfacdfddbf aeefaddbafeff cbbbaeeceabcdbdfdcfcddbacfe!dadbedafebbfcefcbaddcbcbcbb!debbd!ddcadfffcceecfeacaefededece afbacbddfbaefacffefeff '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! b
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set brk=,;
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  eafeedc!dcddbccbfbaf fbaecea fdaadccdeefedcadfdadeacfee b!fafcafaebace aaefc baeabcbaeffeaccccdbbbedcefe eedbfeddfaefaebafd cdaddabcfeafafeeedf bddccbbbcbccddbbdcafdafa', '1. 😀-abc-d 😀-abc é abc日本語 日本語 ', '  2) alpha'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(3, 20)
call add(g:r, Where())
call cursor(1, 60)
call add(g:r, Where())
call cursor(3, 20)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call cursor(1, 130)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=column:3,sbr
set brk=. 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['        abc é 😀 dabc😀 d-日本語 😀😀 abc 😀abc 😀 😀日本語 😀-abc abcabc abc 日本語-日本語 😀😀 d-日本語 日本語d é 日本語 é-d-abc 日本語 é 日本語😀😀-日本語 abcabc-dé😀 abc 日本語-😀 日本語 d 😀 日本語-日本語-', '1. cdccabfadcfcde!bdcccefbbadfddabbcc!'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(2, 100)
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=shift:2,shift:-2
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
call setline(1, ['	- beta  zeta,eta', '  2) mu.nu x - ab - mu.nu  x  alpha - alpha - kappa/lambda, ', '10: supercalifragilistic beta alpha - kappa/lambda, theta;iota'])
let g:r = []
normal! gg0
silent! normal! gj
call add(g:r, Where())
call cursor(2, 20)
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
call cursor(3, 20)
call add(g:r, Where())
call cursor(3, 20)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set brk=a
set cpo+=n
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
call setline(1, ['kappa/lambda -'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! g0
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=shift:2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	kappa/lambda ', '    alpha - ', '        ab zeta,eta  ab  zeta,eta'])
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
call cursor(3, 40)
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
call cursor(3, 100)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=sbr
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
call setline(1, ['kappa/lambda delta-epsilon gamma - ', '* mu.nu, x	', '* d-日本語-abc-abc abcd😀-é 日本語日本語-dé😀-😀 日本語-abc 😀 😀-abc-abc 日本語 日本語 😀dd日本語-éé日本語 日本語😀 日本語-😀 d abcd-abcd-'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where())
call cursor(3, 20)
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set brk=a
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  😀-éd d 😀-'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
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
call setline(1, ['1. alpha	theta;iota ', 'mu.nu - mu.nu mu.nu, zeta,eta, x	alpha - gamma alpha	alpha, beta	ab  gamma, delta-epsilon gamma	delta-epsilon - ', '1. fdeebdcfccfcbdbdcdaeebbfbaddba'])
let g:r = []
normal! gg0
call cursor(1, 100)
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
call cursor(3, 80)
call add(g:r, Where())
call cursor(2, 130)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1,list:2,shift:1
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	- dabcedaeefadbefdaceedfdbd e bbcedebfdaaccaeacbc cfbecceaddeaeccceebcdfeea', '  é é-日本語abc-d d 😀😀 😀abc 日本語é ', '	- addabfdaeed fdfababcdcdeddfcedacddabbaf eeacfcaeffbadbdcdd adcabcde fdecfeccaacedabbdcdd!deabbfe abe cbf ea ceceeeccbacdeedfe!edbfedbcbfaeeebdeeeecdafaccec '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! g0
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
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
call setline(1, ['	é abcé日本語é日本語日本語😀d d-😀😀-abc日本語', '  2) bcdddbafaf fefbebf ffccdeeaddffcd bcbdfccdfafceacdfcaafcda!'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! gm
call add(g:r, Where())
call cursor(2, 60)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set brk=. 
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
call setline(1, ['  é😀-日本語-😀😀 ddabc-😀 abcd 😀 abc 日本語 abc-😀 é-日本語 é 😀abc日本語 😀😀-abc-é abc 日本語 d日本語 日本語日本語 😀-é é é abcabc', '  supercalifragilistic	zeta,eta'])
let g:r = []
normal! gg0
call cursor(1, 130)
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set sbr=|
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
call setline(1, ['	alpha, zeta,eta  supercalifragilistic - delta-epsilon	kappa/lambda - theta;iota - beta supercalifragilistic	zeta,eta, mu.nu	alpha - kappa/lambda  zeta,eta ', '  2) x  supercalifragilistic, supercalifragilistic	theta;iota	gamma  kappa/lambda, zeta,eta - kappa/lambda  '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! b
call add(g:r, Where())
call cursor(2, 60)
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set brk=a
set sbr=NONE
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta-epsilon  delta-epsilon mu.nu	gamma, zeta,eta	delta-epsilon -', '  2) x - alpha,'])
let g:r = []
normal! gg0
silent! normal! ge
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set brk=e
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['        c ccfcbbefaccabb affefceeaaceebbfbfebcef ', '    d-d-abcd é 日本語 😀 d 😀-日本語 é'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! 4gj
call add(g:r, Where())
call cursor(2, 80)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set brk= 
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
call setline(1, ['	bbfccbbdafbdeefeaafdeaedda!efcaeaeedadccfacdded!', '    defbbabcf!edbdfebcfcbbbcffcccaa!baaadbfccecdffd!bbdebf dccebdefcddedfde ', '  2) zeta,eta - gamma gamma	supercalifragilistic  '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! 60l
call add(g:r, Where())
call cursor(2, 60)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=sbr
set brk=,;
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['10: éabc éé 😀 d 😀-abcd 日本語 d éabcabc é😀-😀 日本語日本語d😀d-abcabc 😀', '	- d 😀😀 é 日本語abc😀 😀-😀 abc éé 日本語 '])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! ge
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=list:3
set brk=a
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
call setline(1, ['	alpha	delta-epsilon  '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! gg
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
call cursor(1, 60)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set brk=,;
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	abc é abcéabc 😀abc-éé é😀 abc-d é 日本語d日本語 d é 😀 d é abc 日本語 d日本語 😀 abc-abc éé😀-abc abc 日本語 é-é dé-d-'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 130)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=list:2,shift:1
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['        theta;iota  ', '* beta kappa/lambda - kappa/lambda	delta-epsilon gamma	kappa/lambda - gamma - delta-epsilon zeta,eta - ', '* kappa/lambda	mu.nu - zeta,eta '])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! $
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
call cursor(3, 60)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=shift:1,sbr,sbr
set brk=e
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['    delta-epsilon	mu.nu, beta  ab gamma, alpha theta;iota ab, mu.nu - theta;iota delta-epsilon - gamma  '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! 30l
call add(g:r, Where())
silent! normal! 30l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set cpo+=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  2) x, alpha - kappa/lambda beta - delta-epsilon, zeta,eta kappa/lambda	zeta,eta, ab, beta	delta-epsilon  ', 'delta-epsilon'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 60)
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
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
call setline(1, ['abd!defaddebafafcdefafaf!daafb '])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
silent! normal! gg0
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
call setline(1, ['mu.nu	kappa/lambda, zeta,eta - kappa/lambda alpha  zeta,eta zeta,eta  x  x, kappa/lambda - ab, supercalifragilistic - ', '    ab mu.nu delta-epsilon - delta-epsilon theta;iota mu.nu gamma - beta, alpha - gamma  alpha	supercalifragilistic -', '	- ecebfeba'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! j
call add(g:r, Where())
call cursor(3, 100)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=min:10,list:3
set sbr=+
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
call setline(1, ['10: ab - gamma mu.nu delta-epsilon	zeta,eta - gamma	zeta,eta kappa/lambda  zeta,eta - gamma  theta;iota zeta,eta, supercalifragilistic, kappa/lambda beta	', '	- delta-epsilon '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! b
call add(g:r, Where())
silent! normal! 0
call add(g:r, Where())
call cursor(2, 60)
call add(g:r, Where())
silent! normal! gg
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1
set sbr=NONE
set nu
set cpo+=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['10: afd!eedfbbdfbdfbefcafcdcedbefbba!eefccacceddbbefeeeaaaceecdacef cdcbccb!dfadbfbaeccabaececbf cfbafcecaebcfecfddcc eaddeedefbbaecebebffededc adedfccfbbfad ', '        日本語-dé-😀😀éabc-abc-abc 😀 😀 😀abcdé abc d日本語😀 é d-日本語é abc-日本語日本語😀é-éd d é-日本語 abc abc 😀 é-d-é'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! $
call add(g:r, Where())
call cursor(2, 130)
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=shift:4
set sbr=NONE
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['    theta;iota, alpha  mu.nu  zeta,eta mu.nu - zeta,eta ab, supercalifragilistic, beta  kappa/lambda', '    mu.nu - kappa/lambda	kappa/lambda delta-epsilon, gamma mu.nu	kappa/lambda, supercalifragilistic	'])
let g:r = []
normal! gg0
silent! normal! 30l
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set brk= -
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  2) cfcbbeaabbabefb addfbcacddacca dccffdbfcbfcbbdbadfcb afdddaacece edfabafaaa cbbbdcdce dccdfd ebdccceb', '1. theta;iota, beta mu.nu x - ab, alpha, alpha  mu.nu - beta	gamma x - mu.nu - x	zeta,eta - gamma, supercalifragilistic, kappa/lambda	beta alpha x	ab ', 'd abc abc d d d abcéd-é d 😀-😀'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! 4gj
call add(g:r, Where())
call cursor(1, 130)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=shift:1,sbr
set brk=,;
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['* ab alpha ab delta-epsilon - supercalifragilistic  delta-epsilon -', '  kappa/lambda ab  kappa/lambda - kappa/lambda - theta;iota - mu.nu delta-epsilon, gamma  zeta,eta supercalifragilistic', '* theta;iota  ab	zeta,eta, x, mu.nu, delta-epsilon zeta,eta	beta delta-epsilon kappa/lambda, x, beta	mu.nu	zeta,eta, ab alpha, delta-epsilon ab, alpha	'])
let g:r = []
normal! gg0
silent! normal! 10l
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
call cursor(3, 2)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=shift:4
set sbr=↪\ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['1. beta - supercalifragilistic  supercalifragilistic, x x theta;iota - theta;iota - gamma, beta	x theta;iota - supercalifragilistic beta	theta;iota, gamma  ', '	- zeta,eta, theta;iota, gamma -'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! 4gj
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=list:3
set sbr=|
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['    mu.nu beta, beta  supercalifragilistic beta  ab, theta;iota  ab mu.nu	gamma, gamma, delta-epsilon	supercalifragilistic beta theta;iota, kappa/lambda', 'zeta,eta beta, mu.nu	gamma, mu.nu  supercalifragilistic	ab supercalifragilistic,', '	theta;iota '])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(2, 100)
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
call cursor(2, 80)
call add(g:r, Where())
call cursor(2, 130)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=shift:1,sbr,column:6
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha zeta,eta - zeta,eta, gamma	zeta,eta supercalifragilistic'])
let g:r = []
normal! gg0
silent! normal! gj
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
silent! normal! gg
call add(g:r, Where())
call cursor(1, 60)
call add(g:r, Where())
silent! normal! 30l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:3
set sbr=↪\ 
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
call setline(1, ['    theta;iota  mu.nu beta, mu.nu, gamma	theta;iota, kappa/lambda - gamma - delta-epsilon  x  alpha', '10: bfbdccaadaedbcdebeeacbbdddefcf!', '    zeta,eta gamma - beta - mu.nu	mu.nu delta-epsilon, beta, '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! k
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set brk=. 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['10: kappa/lambda, beta theta;iota, supercalifragilistic  supercalifragilistic	beta supercalifragilistic	alpha	x supercalifragilistic alpha, gamma	beta  '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 100)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
call cursor(1, 60)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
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
call setline(1, ['        ab ab delta-epsilon ab - delta-epsilon mu.nu delta-epsilon ', '    ab kappa/lambda - x alpha	gamma alpha supercalifragilistic  ab, delta-epsilon delta-epsilon beta ', '1. theta;iota ab  ab	x	kappa/lambda -'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(3, 130)
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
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
call setline(1, ['ab  mu.nu  ', '	- supercalifragilistic beta, delta-epsilon beta, alpha supercalifragilistic	beta - alpha	kappa/lambda', '1. theta;iota - x - delta-epsilon,'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(3, 60)
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['	- 日本語-😀-dabc 日本語 😀 abc d é 😀 日本語é-d-é日本語-d é d-日本語 dabc-日本語 '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! gm
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set brk=a
set cpo+=n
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
call setline(1, ['* aeadaacbcacbafcecbddcccaaacdb dcddcf aacaffdedeaed ecbdbecbefabedb!cefdffdfdbdacabbdfdaeacfbd cadacbaefbbeeefb bebfcedfbbafadafedeeaae!eeeebccdbbcdcbbceaf!', 'kappa/lambda mu.nu  ab - delta-epsilon  mu.nu	alpha	theta;iota delta-epsilon mu.nu - delta-epsilon, mu.nu kappa/lambda, gamma - ab  mu.nu zeta,eta x,'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! b
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
call cursor(1, 60)
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
call cursor(2, 100)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['	- delta-epsilon -', '  2) mu.nu zeta,eta, alpha - mu.nu	gamma, ab	beta zeta,eta supercalifragilistic  ab - theta;iota - zeta,eta	'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! gg
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(2, 80)
call add(g:r, Where())
silent! normal! gg0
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
call setline(1, ['	x, beta - theta;iota ab kappa/lambda mu.nu, supercalifragilistic  ', '	- supercalifragilistic  kappa/lambda ', '	gamma  x - ab  kappa/lambda alpha	ab ab alpha - zeta,eta - beta ab	alpha, alpha  ab alpha, supercalifragilistic	'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 40)
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
call cursor(2, 60)
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=column:3,sbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['10: mu.nu	theta;iota kappa/lambda zeta,eta  gamma kappa/lambda alpha, alpha delta-epsilon  supercalifragilistic, mu.nu - supercalifragilistic zeta,eta	'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
silent! normal! gg0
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
call setline(1, ['    theta;iota theta;iota - supercalifragilistic  ', '  😀 日本語日本語 abcé-é é 😀 é 😀 日本語 abcabc abc é 😀 😀d 日本語 é-éd é-😀😀-😀é日本語 日本語 d-d-日本語 d 日本語 abc 日本語 é-d abc ', 'ab - beta, kappa/lambda, zeta,eta -'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! 4gj
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set brk=,;
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  supercalifragilistic delta-epsilon ', 'kappa/lambda	'])
let g:r = []
normal! gg0
call cursor(2, 40)
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set sbr=|
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  😀😀é-😀 😀-d é é😀 é é-dd abc 日本語 😀 éé é éd é abcabcabc-abc d-d-abc 😀-d d abc é abc-abc😀abc abc-abcé 😀 '])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set brk=e
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['supercalifragilistic  delta-epsilon, ab - zeta,eta - mu.nu delta-epsilon zeta,eta - ab supercalifragilistic '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! ge
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
silent! normal! 30l
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=shift:4
set sbr=NONE
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['1. 😀-dé日本語 😀-😀 日本語 d abc-😀-😀 😀日本語d 日本語abc abc d d 😀 😀 d d日本語-'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
silent! normal! gg
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=list:3,list:2,shift:1
set brk=e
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
call setline(1, ['zeta,eta gamma theta;iota - alpha  theta;iota zeta,eta	theta;iota  zeta,eta	kappa/lambda, delta-epsilon', '* x, ab - alpha x - kappa/lambda delta-epsilon alpha	supercalifragilistic,'])
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=shift:1,sbr,list:2,shift:1
set brk= 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	theta;iota zeta,eta	x	kappa/lambda x - beta	supercalifragilistic -', '	- d d 😀 é 😀 日本語-abcd é d-😀-d-'])
let g:r = []
normal! gg0
silent! normal! gk
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
call cursor(2, 80)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set sbr=|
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
call setline(1, ['	- ab zeta,eta', '	- mu.nu  ab	mu.nu beta beta	alpha  zeta,eta, gamma	supercalifragilistic - delta-epsilon, zeta,eta zeta,eta '])
let g:r = []
normal! gg0
call cursor(1, 80)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
silent! normal! gg
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=min:10,shift:-2
set sbr=+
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
call setline(1, ['	ab, x  kappa/lambda  beta	alpha gamma - ab zeta,eta kappa/lambda mu.nu, ab	supercalifragilistic  mu.nu,', '        d dd abc-😀 日本語 日本語abc é-dabc é é-日本語 😀-d 日本語 😀-😀 日本語 é 日本語 abc-😀 abc-d 😀-d-abc d é 😀 😀 éé d日本語'])
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  2) gamma  ab mu.nu, kappa/lambda  delta-epsilon	zeta,eta	beta supercalifragilistic gamma mu.nu	mu.nu	', 'gamma - gamma beta - gamma zeta,eta -', '1. ab	zeta,eta, supercalifragilistic	supercalifragilistic  delta-epsilon theta;iota	theta;iota, kappa/lambda, gamma, theta;iota	beta x	zeta,eta beta supercalifragilistic'])
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
silent! normal! gg0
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
call setline(1, ['	zeta,eta, alpha - delta-epsilon	'])
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 130)
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
call cursor(1, 130)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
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
call setline(1, ['        db dabeffdbccd adb e aeabfceefccbaacedbffd cccebefda badbaedaf!aeaeebbbcfdbeefedefbbe c acebaabfabdadcaebfcdcaaf!', '        x, beta alpha - kappa/lambda -'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! w
call add(g:r, Where())
silent! normal! gg
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
call cursor(2, 80)
call add(g:r, Where())
silent! normal! gg
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set brk=e
set sbr=>\ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['1. zeta,eta supercalifragilistic zeta,eta  delta-epsilon	beta, kappa/lambda, ab, mu.nu, x, beta, beta - '])
let g:r = []
normal! gg0
call cursor(1, 40)
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set brk=,;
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
call setline(1, ['  abcd-abc 日本語-日本語 dabc-abc-日本語-日本語é 😀😀d-abc é-😀-d abc d 😀abc é abcd abcdd 日本語-d abc-éé 😀d 😀 d abc 日本語 '])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! $
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=shift:1,sbr,min:5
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
call setline(1, ['	theta;iota kappa/lambda  ab	x	'])
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=column:6,list:-1
set sbr=|
set nu
set cpo+=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['* delta-epsilon, zeta,eta zeta,eta ', 'kappa/lambda alpha	mu.nu  gamma, alpha  ab - mu.nu - zeta,eta - beta - theta;iota theta;iota, gamma	', '* alpha, delta-epsilon, delta-epsilon	alpha zeta,eta  zeta,eta - '])
let g:r = []
normal! gg0
call cursor(1, 60)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
silent! normal! gg0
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
call setline(1, ['日本語-abc d-abc d 😀-é-日本語 é😀 abc-日本語 é é-abcd-é é日本語 abc-😀-é-é-d dabc édabc é 日本語-d 日本語-abc日本語 😀 😀 d 日本語 ', '10: kappa/lambda x - gamma beta kappa/lambda alpha  x  beta, mu.nu zeta,eta  ab, supercalifragilistic - alpha	kappa/lambda supercalifragilistic	delta-epsilon '])
let g:r = []
normal! gg0
call cursor(2, 130)
call add(g:r, Where())
call cursor(2, 60)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=column:6,sbr
set brk=. 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['* zeta,eta  beta, beta mu.nu,', 'é d 日本語 éabc 日本語-😀d 😀 日本語 😀日本語 😀日本語-d abcabc-😀-日本語😀 😀 d日本語 d日本語-abc 😀d 😀 abc d é😀-abc é abcé abc éé-日本語d 😀d日本語-éabc-日本語 😀 日本語éd-d-é😀-é-日本語 abc-日本語 😀-é', '* zeta,eta alpha supercalifragilistic - ab theta;iota beta,'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! g^
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(3, 2)
call add(g:r, Where())
call cursor(2, 130)
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=list:3,list:2,shift:1
set brk=,;
set sbr=NONE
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
call setline(1, ['10: é-d abc', '    日本語d abc d abc 😀d-dd 😀 日本語'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! ge
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
call cursor(2, 80)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:2,shift:1,min:5
set brk=,;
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
call setline(1, ['  alpha x	alpha, kappa/lambda  beta beta	beta, theta;iota  kappa/lambda	kappa/lambda zeta,eta x	kappa/lambda, '])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! ge
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
silent! normal! gg
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=list:-1,min:30
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['10: d 日本語 日本語 😀日本語 é d-😀 é-😀 😀 d-日本語-d 日本語 d 😀 😀 abc é-d 日本語 d é abc😀 😀日本語 日本語-日本語é 日本語😀-😀abc abc 😀-'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! 0
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set sbr=|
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
call setline(1, ['	- kappa/lambda, x x, ab	supercalifragilistic gamma - zeta,eta supercalifragilistic x  beta  x	supercalifragilistic - gamma supercalifragilistic, gamma '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! g0
call add(g:r, Where())
call cursor(1, 60)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
call cursor(1, 130)
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set bri
set briopt=shift:2
set brk=e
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
call setline(1, ['	- ab  x	kappa/lambda	theta;iota -', 'delta-epsilon, beta, mu.nu kappa/lambda - zeta,eta ab	kappa/lambda x theta;iota delta-epsilon beta  '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lbr
set brk=e
set sbr=>\ 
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
call setline(1, ['日本語-😀 abc-éabcabc-éabcd-abc-😀 d😀-é-d é 日本語 abc-日本語é-é日本語-日本語 abcéabc日本語-abc-日本語 d 😀-éd-日本語 é-日本語 😀-abc'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
silent! normal! gg0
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
call setline(1, ['    ab  x  supercalifragilistic - ', '1. supercalifragilistic ', '  2) bcedbfefbdeaad!cfccbdbffffabdbfdcacefeafcbbef efebecaadabacdfdecbcfd!ccfdb caccbafffcdddceabfec cfdbc bdeecdefabffdedc!bcfdebeee!dbafdd bfaebdcdbebea!'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! 4gj
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
silent! normal! gg0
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
call setline(1, ['10: abc-日本語 😀 日本語 é 日本語 é abcabc-abc é éabc-d abc-abc 日本語-d日本語é abc-abc abc d d abc d-日本語 é-é é-d日本語d-日本語😀é 日本語-😀 d 😀-日本語 é d-abc é 日本語é 😀abc d-éé é-日本語'])
let g:r = []
normal! gg0
silent! normal! 10l
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
call cursor(1, 130)
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=min:5,column:3,sbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	- zeta,eta  ab alpha	gamma  delta-epsilon supercalifragilistic, kappa/lambda - x supercalifragilistic supercalifragilistic theta;iota beta  kappa/lambda - ', '* supercalifragilistic alpha - theta;iota  x x alpha	gamma, ', 'fddabbe ed!ddb!efe a daaee!abcbcaedecffcbcceaff'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(3, 2)
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=2
set nu
set bri
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	kappa/lambda, delta-epsilon, mu.nu	mu.nu, kappa/lambda ab	ab alpha, gamma  ', '	- ffbafbbbfebbbccbedfcbad aadcafcbaeea bdbdbefaafdceedafcfabbe eccff!'])
vsplit
vertical resize 20
let g:r = []
call cursor(2, 5)
call feedkeys("a\<Tab>\<BS>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 31)
call feedkeys("i\<Tab>\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 29)
call feedkeys("a\<Tab>\<BS>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 31)
call feedkeys("a\<Tab>\<BS>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=4
set et
set sbr=+
set sw=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	aeaabcfefdd bf bcbbfbbcadcbeeddc baeaddbeaffaeeaefeacbfcbafedfa dbcddf'])
vsplit
vertical resize 20
let g:r = []
call cursor(1, 5)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 40)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['	- gamma	delta-epsilon - ', '* 日本語 d-d 😀 😀 d 😀 abc '])
vsplit
vertical resize 20
let g:r = []
call cursor(2, 31)
call feedkeys("a\<Tab>x\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 40)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 29)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 40)
call feedkeys("a\<Tab>x\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['    d-é-日本語-d é😀日本語 😀-😀-日本語-日本語d abc😀日本語', 'abc 😀-abc d日本語 😀-😀-é 😀 d-dééé 😀abc 😀 abc-'])
vsplit
vertical resize 20
let g:r = []
call cursor(2, 31)
call feedkeys("i\<Tab>\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 31)
call feedkeys("a\<Tab>\<BS>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 5)
call feedkeys("I\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=8
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	- beta, beta - ab kappa/lambda, ab  alpha - delta-epsilon - zeta,eta,'])
vsplit
vertical resize 30
let g:r = []
call cursor(1, 1)
call feedkeys("i\<Tab>\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 60)
call feedkeys("a\<Tab>\<BS>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 25)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=2
set nu
set sw=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語-é-abcabc日本語d😀 abcd 😀 é-abc日本語-é😀 abc abc-abc d 😀-abcé é😀-日本語 😀-d-abc', 'x - delta-epsilon - ab	zeta,eta  delta-epsilon	x, ab, alpha zeta,eta, '])
vsplit
vertical resize 20
let g:r = []
call cursor(2, 20)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 20)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=3
set lbr
set sbr=>>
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
call setline(1, ['supercalifragilistic  supercalifragilistic,', 'adbfddebeedebbbbebbfd!'])
vsplit
vertical resize 30
let g:r = []
call cursor(1, 31)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 20)
call feedkeys("i\<Tab>\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['  fcabcccddeecabbfdcabeddef!', '  mu.nu  mu.nu - ab'])
vsplit
vertical resize 20
let g:r = []
call cursor(2, 40)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 28)
call feedkeys("a\<Tab>x\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=8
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
call setline(1, ['10: theta;iota  delta-epsilon  delta-epsilon, beta supercalifragilistic '])
vsplit
vertical resize 30
let g:r = []
call cursor(1, 20)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 20)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 40)
call feedkeys("a\<Tab>\<BS>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=3
set lbr
set sts=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  gamma alpha - beta - x kappa/lambda	kappa/lambda alpha zeta,eta zeta,eta, '])
vsplit
vertical resize 30
let g:r = []
call cursor(1, 28)
call feedkeys("a\<Tab>\<BS>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 1)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=4
set sta
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	abc abc日本語é 😀 日本語-abc é 日本語 日本語-😀 abc-dd abc😀-d 😀-dabc 日本語 d-abc abcé '])
let g:r = []
call cursor(1, 40)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 40)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['        zeta,eta	kappa/lambda	'])
vsplit
vertical resize 30
let g:r = []
call cursor(1, 25)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 60)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 12)
call feedkeys("a\<Tab>x\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 1)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['theta;iota theta;iota, supercalifragilistic	ab  mu.nu delta-epsilon  beta', '        beta - x, alpha	'])
let g:r = []
call cursor(1, 5)
call feedkeys("a\<Tab>x\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 31)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['  fcedddecfecfecaefbeefefcfceaf'])
let g:r = []
call cursor(1, 12)
call feedkeys("a\<Tab>x\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 29)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['	- alpha theta;iota  ab supercalifragilistic', '        😀 é 日本語 abc日本語-d d 😀 日本語 😀😀 d abc日本語 😀-日本語-😀 abc 日本語d-日本語 é日本語-'])
let g:r = []
call cursor(2, 29)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 25)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 29)
call feedkeys("i\<Tab>\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['	- delta-epsilon beta  '])
let g:r = []
call cursor(1, 5)
call feedkeys("i\<Tab>\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 5)
call feedkeys("i\<Tab>\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 25)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 60)
call feedkeys("i\<Tab>\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=2
set sta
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
call setline(1, ['	theta;iota beta - kappa/lambda kappa/lambda  delta-epsilon  alpha, x, ', 'theta;iota zeta,eta	'])
vsplit
vertical resize 20
let g:r = []
call cursor(1, 28)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 5)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 1)
call feedkeys("a\<Tab>\<BS>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=2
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
call setline(1, ['bbeefdbdfddfdbcffddf eeaededbaadeed!defceacccaeaddaaeabfaaeeca ', 'x  kappa/lambda, x delta-epsilon - ab zeta,eta  '])
vsplit
vertical resize 30
let g:r = []
call cursor(1, 12)
call feedkeys("a\<Tab>x\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 28)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 40)
call feedkeys("a\<Tab>x\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 5)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=8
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
call setline(1, ['  mu.nu - mu.nu  supercalifragilistic', '        zeta,eta beta  x - gamma, zeta,eta - beta gamma, ab	delta-epsilon	'])
vsplit
vertical resize 30
let g:r = []
call cursor(1, 5)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 28)
call feedkeys("i\<Tab>\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 20)
call feedkeys("a\<Tab>\<BS>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 20)
call feedkeys("a\<Tab>x\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=3
set sbr=>>
set sw=2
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
call setline(1, ['1. x	zeta,eta, delta-epsilon	', '	supercalifragilistic, kappa/lambda	ab gamma theta;iota  beta - kappa/lambda '])
vsplit
vertical resize 30
let g:r = []
call cursor(2, 25)
call feedkeys("I\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 5)
call feedkeys("i\<Tab>\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 31)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 1)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['gamma	ab, kappa/lambda  kappa/lambda kappa/lambda	', '* abc é-😀 abc abc é abc é-日本語-é-dé😀éd日本語d😀 abc abc abc-日本語-abcabc abc-'])
let g:r = []
call cursor(2, 29)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 20)
call feedkeys("a\<Tab>\<BS>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=8
set nu
set sta
set sts=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['* ab - kappa/lambda  mu.nu, theta;iota  '])
vsplit
vertical resize 20
let g:r = []
call cursor(1, 1)
call feedkeys("i\<Tab>\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 20)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 29)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=8
set et
set sw=2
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
call setline(1, ['1. abc-abc-日本語 😀d d', '	supercalifragilistic - theta;iota - delta-epsilon, theta;iota - zeta,eta '])
let g:r = []
call cursor(1, 40)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 29)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=2
set sw=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['        supercalifragilistic kappa/lambda '])
vsplit
vertical resize 30
let g:r = []
call cursor(1, 1)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 20)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 1)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=8
set nu
set sw=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['* gamma - delta-epsilon	'])
vsplit
vertical resize 30
let g:r = []
call cursor(1, 29)
call feedkeys("a\<Tab>\<BS>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 12)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 12)
call feedkeys("a\<Tab>\<BS>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 40)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=3
set lbr
set sta
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	beta, mu.nu zeta,eta ', '  2) dacdcafadeceeaec dbeaaceabadfbcedfdccdbbdbe '])
let g:r = []
call cursor(2, 1)
call feedkeys("a\<Tab>x\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 12)
call feedkeys("i\<Tab>\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 25)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['1. c ddccafabdfcabdfbaccedebebdc!', 'gamma  x	supercalifragilistic'])
vsplit
vertical resize 20
let g:r = []
call cursor(1, 31)
call feedkeys("a\<Tab>x\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 20)
call feedkeys("a\<Tab>x\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 29)
call feedkeys("I\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 31)
call feedkeys("a\<Tab>\<BS>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['  2) kappa/lambda  ab, mu.nu	gamma  kappa/lambda  ', '  2) theta;iota	ab	zeta,eta - supercalifragilistic'])
let g:r = []
call cursor(2, 25)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 40)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['  2) supercalifragilistic x	mu.nu x mu.nu ab ab	x - gamma  delta-epsilon'])
let g:r = []
call cursor(1, 29)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 20)
call feedkeys("a\<Tab>\<BS>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 31)
call feedkeys("I\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['gamma, ab	x  theta;iota, x, kappa/lambda  '])
vsplit
vertical resize 30
let g:r = []
call cursor(1, 1)
call feedkeys("I\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 31)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 5)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=8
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
call setline(1, ['  2) é éabc-é é abc abcé-é abc 日本語é 😀 😀-😀😀-😀 d-é 😀-😀 日本語-😀 d-d abc é日本語'])
vsplit
vertical resize 20
let g:r = []
call cursor(1, 60)
call feedkeys("a\<Tab>\<BS>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 31)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 20)
call feedkeys("I\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 28)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=3
set sta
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
call setline(1, ['        ab - alpha kappa/lambda - ', 'ab  supercalifragilistic	'])
vsplit
vertical resize 30
let g:r = []
call cursor(1, 25)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 29)
call feedkeys("a\<Tab>\<BS>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['  2) mu.nu zeta,eta, '])
vsplit
vertical resize 30
let g:r = []
call cursor(1, 28)
call feedkeys("a\<Tab>x\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 1)
call feedkeys("a\<Tab>\<BS>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 60)
call feedkeys("a\<Tab>x\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 5)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=3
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
call setline(1, ['10: aaadcaac adccbdddfccbabafbcaab!'])
vsplit
vertical resize 20
let g:r = []
call cursor(1, 40)
call feedkeys("a\<Tab>x\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 5)
call feedkeys("I\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=3
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['    kappa/lambda x - zeta,eta theta;iota ', '10: theta;iota  x	zeta,eta,'])
let g:r = []
call cursor(2, 1)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 60)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 60)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=8
set sts=2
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
call setline(1, ['	bffbaebdcfadcbbcafcdffdedbafaf bccabecfdcecbbcdb', 'd😀-日本語 é 😀 d-日本語 abc 日本語 😀日本語 日本語-日本語 d😀-é-d-abcabc-日本語 abc é 日本語-dd😀-'])
vsplit
vertical resize 20
let g:r = []
call cursor(1, 12)
call feedkeys("I\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 29)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 25)
call feedkeys("a\<Tab>x\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 29)
call feedkeys("a\<Tab>x\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['  2) d-d 😀😀 日本語-é 😀 日本語-abcé 日本語é 😀 日本語 d-d-é 😀 d-abcd-😀 日本語 é-d 日本語-abc'])
vsplit
vertical resize 30
let g:r = []
call cursor(1, 25)
call feedkeys("I\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 25)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=4
set sbr=>>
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
call setline(1, ['eefbbdcaedfae!dddbcfbedacdbfafdcdab!dae!feffeabadddbbbcccdcbddebb bfbcdcacf!'])
vsplit
vertical resize 30
let g:r = []
call cursor(1, 60)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 31)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=2
set sbr=>>
set sta
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['    kappa/lambda kappa/lambda, ', '* kappa/lambda  delta-epsilon  '])
vsplit
vertical resize 20
let g:r = []
call cursor(2, 25)
call feedkeys("i\<Tab>\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 1)
call feedkeys("a\<Tab>\<BS>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['efec dbcdffabdeaccededcfcdeceab bcbbfbddaeaefaffefefa!', '        é日本語 abc 日本語'])
vsplit
vertical resize 30
let g:r = []
call cursor(1, 5)
call feedkeys("a\<Tab>\<BS>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 12)
call feedkeys("a\<Tab>\<BS>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=3
set sts=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['        x  x beta delta-epsilon supercalifragilistic	', '	- fbaffebdeaacceefbcaaffdf!afdecafaddacca bdbeccdebdadbaeecbffebbfdbfa'])
vsplit
vertical resize 20
let g:r = []
call cursor(2, 29)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 40)
call feedkeys("a\<Tab>\<BS>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 5)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 5)
call feedkeys("a\<Tab>x\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=3
set sw=2
set bri
set sta
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['        ceefcceefaa ', '10: beta zeta,eta -'])
vsplit
vertical resize 30
let g:r = []
call cursor(2, 31)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 25)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 29)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 31)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['  2) cdbeeebae!ddbeecd '])
vsplit
vertical resize 30
let g:r = []
call cursor(1, 29)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 20)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 12)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=4
set sts=2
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
call setline(1, ['* delta-epsilon, theta;iota zeta,eta	gamma, ', '	日本語d 日本語 abc 日本語 日本語 日本語d-日本語-abc d 😀 abc abcd d-日本語abc abcé 日本語 日本語😀'])
vsplit
vertical resize 30
let g:r = []
call cursor(1, 12)
call feedkeys("a\<Tab>\<BS>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 12)
call feedkeys("i\<Tab>\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 60)
call feedkeys("I\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=3
set lbr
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
call setline(1, ['* theta;iota beta	mu.nu	kappa/lambda	mu.nu	'])
let g:r = []
call cursor(1, 28)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 31)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 12)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=8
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
call setline(1, ['  2) delta-epsilon  delta-epsilon gamma  beta	theta;iota delta-epsilon '])
vsplit
vertical resize 30
let g:r = []
call cursor(1, 1)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 5)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=8
set et
set sw=2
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
call setline(1, ['1. supercalifragilistic	alpha  mu.nu	x  ', 'ab	ab	x, mu.nu supercalifragilistic'])
let g:r = []
call cursor(1, 20)
call feedkeys("I\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 28)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 20)
call feedkeys("i\<Tab>\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 20)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=8
set sw=2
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
call setline(1, ['  zeta,eta, zeta,eta	theta;iota	theta;iota'])
vsplit
vertical resize 20
let g:r = []
call cursor(1, 28)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 28)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=3
set sta
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['* abc日本語-dabcabc d日本語 abc 日本語 abc d é-é é日本語-😀é 😀日本語abc 日本語 日本語-abc é日本語', '  2) x gamma  ab ab zeta,eta theta;iota '])
vsplit
vertical resize 20
let g:r = []
call cursor(2, 40)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 31)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['	- kappa/lambda gamma', '        x	zeta,eta	zeta,eta, kappa/lambda - alpha	supercalifragilistic -'])
vsplit
vertical resize 30
let g:r = []
call cursor(2, 20)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 28)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 29)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=3
set sw=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	- 😀 éabc-abc-abc-é-éé日本語-abc é-日本語 abc ', '  2) effcbcfb!dbadaebaabafdcdbaeafdfbcaebdbe!cfdbfabcaf dbbcdbdaefeeacaae '])
vsplit
vertical resize 30
let g:r = []
call cursor(2, 29)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 60)
call feedkeys("a\<Tab>\<BS>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=8
set sbr=+
set sw=2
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
call setline(1, ['1. kappa/lambda  ab ab - kappa/lambda - zeta,eta	alpha - beta ab kappa/lambda	'])
let g:r = []
call cursor(1, 1)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 5)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 31)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 40)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=3
set nu
set lbr
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  2) 日本語-日本語😀 d abcd '])
vsplit
vertical resize 30
let g:r = []
call cursor(1, 28)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 20)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['gamma  supercalifragilistic, '])
let g:r = []
call cursor(1, 29)
call feedkeys("I\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 60)
call feedkeys("a\<Tab>x\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=2
set nu
set sts=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['theta;iota - delta-epsilon  supercalifragilistic supercalifragilistic '])
let g:r = []
call cursor(1, 5)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 29)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 1)
call feedkeys("a\<Tab>\<BS>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=8
set sbr=>>
set sw=2
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['1. gamma gamma - gamma  theta;iota mu.nu  gamma supercalifragilistic', '    ab delta-epsilon	supercalifragilistic beta - delta-epsilon  x ab,'])
let g:r = []
call cursor(1, 28)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 40)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=8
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
call setline(1, ['zeta,eta	mu.nu mu.nu delta-epsilon kappa/lambda'])
vsplit
vertical resize 20
let g:r = []
call cursor(1, 31)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 31)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 60)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 31)
call feedkeys("I\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['10: bfaedaebfdbfce b'])
vsplit
vertical resize 20
let g:r = []
call cursor(1, 1)
call feedkeys("a\<Tab>\<BS>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 1)
call feedkeys("a\<Tab>\<BS>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['kappa/lambda	theta;iota  kappa/lambda ab - beta mu.nu gamma supercalifragilistic', '* ac ddeedbddfbdaeaeedffa ab aed ecefcccaedcababecbddb '])
vsplit
vertical resize 30
let g:r = []
call cursor(2, 40)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 60)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 1)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 28)
call feedkeys("I\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['        a cebcfe!eefdbea!'])
vsplit
vertical resize 30
let g:r = []
call cursor(1, 60)
call feedkeys("I\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 5)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 40)
call feedkeys("i\<Tab>\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 25)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=2
set bri
set sts=2
set sta
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['    gamma - delta-epsilon alpha, theta;iota alpha - alpha	ab  x	kappa/lambda'])
let g:r = []
call cursor(1, 5)
call feedkeys("i\<Tab>\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 29)
call feedkeys("a\<Tab>x\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 25)
call feedkeys("i\<Tab>\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 5)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=8
set et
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
call setline(1, ['supercalifragilistic, ', '	日本語日本語 éé-d-d 日本語-d d-😀 d d日本語😀d abc-d 😀 abcabc abcd-dd-d日本語日本語-abcé '])
let g:r = []
call cursor(1, 29)
call feedkeys("a\<Tab>\<BS>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 5)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=2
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
call setline(1, ['  daedacfea becfaeadabbab ddafacfecffceabbdcdfffbbab eb!efeaccebcfbdbdeafbaf', '  2) theta;iota x  mu.nu mu.nu, alpha, kappa/lambda	'])
vsplit
vertical resize 30
let g:r = []
call cursor(1, 12)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 40)
call feedkeys("a\<Tab>\<BS>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=4
set sw=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['1. alpha, x	zeta,eta,', '        d d 日本語abc-😀-'])
vsplit
vertical resize 20
let g:r = []
call cursor(2, 5)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 40)
call feedkeys("a\<Tab>\<BS>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 31)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['  2) 日本語-d 日本語 ddabc'])
vsplit
vertical resize 20
let g:r = []
call cursor(1, 40)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 25)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['* ab - gamma - x supercalifragilistic'])
vsplit
vertical resize 30
let g:r = []
call cursor(1, 29)
call feedkeys("I\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 1)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 40)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 31)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=4
set sts=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['    delta-epsilon  mu.nu  '])
let g:r = []
call cursor(1, 20)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 28)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=3
set sts=2
set sw=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	x mu.nu	delta-epsilon  delta-epsilon  delta-epsilon	', '日本語 😀-日本語 日本語 😀d-abc😀é d-d-😀😀-d d 日本語-é '])
let g:r = []
call cursor(2, 31)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 20)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 29)
call feedkeys("I\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=3
set et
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
call setline(1, ['  adbdafb!faffcafadcbdececd ecfdbcefceafcbcab ', '	- 日本語abc 日本語 abc😀 é-éé abc-é é 日本語-dabc-日本語 😀 日本語abc d-abc é-日本語 日本語-'])
let g:r = []
call cursor(1, 12)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 31)
call feedkeys("i\<Tab>\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 12)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=4
set sw=2
set et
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
call setline(1, ['d é日本語abc-d-é-😀-😀-日本語'])
vsplit
vertical resize 30
let g:r = []
call cursor(1, 5)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 29)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 20)
call feedkeys("a\<Tab>\<BS>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=2
set sbr=+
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
call setline(1, ['    mu.nu supercalifragilistic', 'ecfbecfdcdabadafebfcffbcdeb ffbeeedfefcfa '])
vsplit
vertical resize 30
let g:r = []
call cursor(1, 29)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 28)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=4
set sts=2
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
call setline(1, ['  alpha beta alpha theta;iota theta;iota ', '	supercalifragilistic, mu.nu supercalifragilistic	'])
let g:r = []
call cursor(2, 1)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 25)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=3
set sbr=>>
set sts=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	- alpha zeta,eta	kappa/lambda, delta-epsilon	', '* 😀 日本語 abc é d é 日本語 abc日本語-d abcdabc é'])
vsplit
vertical resize 30
let g:r = []
call cursor(2, 60)
call feedkeys("a\<Tab>x\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 1)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 1)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=8
set bri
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
call setline(1, ['    cacecabeeccbedcebcbb!'])
vsplit
vertical resize 20
let g:r = []
call cursor(1, 40)
call feedkeys("a\<Tab>x\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 40)
call feedkeys("a\<Tab>x\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=2
set sbr=+
set sw=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta-epsilon mu.nu - supercalifragilistic'])
vsplit
vertical resize 30
let g:r = []
call cursor(1, 1)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 29)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 20)
call feedkeys("i\<Tab>\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 12)
call feedkeys("a\<Tab>\<BS>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=4
set sta
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['mu.nu, delta-epsilon ', '	ab gamma	theta;iota, beta, theta;iota - '])
vsplit
vertical resize 30
let g:r = []
call cursor(2, 31)
call feedkeys("a\<Tab>\<BS>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 5)
call feedkeys("i\<Tab>\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 5)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 25)
call feedkeys("a\<Tab>\<BS>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=2
set sts=2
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
call setline(1, ['	- alpha beta  delta-epsilon, '])
vsplit
vertical resize 30
let g:r = []
call cursor(1, 60)
call feedkeys("I\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 29)
call feedkeys("a\<Tab>\<BS>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 5)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 12)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=4
set sts=2
set lbr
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
call setline(1, ['    😀é é 日本語 😀 é abc d é é d 日本語 éabc éd', '	kappa/lambda, theta;iota kappa/lambda, gamma zeta,eta ab  delta-epsilon	'])
vsplit
vertical resize 30
let g:r = []
call cursor(2, 40)
call feedkeys("a\<Tab>x\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 12)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 20)
call feedkeys("I\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 20)
call feedkeys("a\<Tab>\<BS>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=4
set bri
set lbr
set sw=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['1. gamma - delta-epsilon', '  cccdaaebabacddabdfdbab aeeacebedaff ee cafcacbadbffaefdbcafdecfa!caddabecffbf'])
vsplit
vertical resize 30
let g:r = []
call cursor(2, 25)
call feedkeys("a\<Tab>x\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 28)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 40)
call feedkeys("a\<Tab>\<BS>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 40)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=3
set sbr=>>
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
call setline(1, ['	- abc abc 日本語 d😀abc d-日本語日本語 日本語 é-é-abc-'])
let g:r = []
call cursor(1, 60)
call feedkeys("i\<Tab>\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 5)
call feedkeys("a\<Tab>\<BS>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 12)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 28)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=3
set sta
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zeta,eta ab supercalifragilistic  '])
vsplit
vertical resize 30
let g:r = []
call cursor(1, 12)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 25)
call feedkeys("I\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 40)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=2
set nu
set sta
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['10: ab - delta-epsilon'])
vsplit
vertical resize 30
let g:r = []
call cursor(1, 29)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 31)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 28)
call feedkeys("i\<Tab>\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['	x	gamma	zeta,eta, alpha '])
let g:r = []
call cursor(1, 28)
call feedkeys("I\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 60)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 5)
call feedkeys("I\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=2
set nu
set sta
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['1. supercalifragilistic beta - zeta,eta - delta-epsilon gamma, theta;iota', '10: cadebb dfdee!ccfbebcaccaafcbbbe!cedbadddcbaccfb '])
vsplit
vertical resize 30
let g:r = []
call cursor(2, 1)
call feedkeys("a\<Tab>x\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 25)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 12)
call feedkeys("i\<Tab>\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 31)
call feedkeys("a\<Tab>x\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=4
set sta
set sbr=+
set sw=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x x  delta-epsilon  ab - alpha x supercalifragilistic  theta;iota	ab ab  ', '    aeaeedbebeeedacadbbebaa cceaffcaefeccacaedbfecfa faf afcccefbbbbcdfaf!'])
let g:r = []
call cursor(1, 31)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 12)
call feedkeys("i\<Tab>\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 25)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 20)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=4
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['* delta-epsilon	kappa/lambda, theta;iota', '  eeeaafdfcfbbe!cffefcdbeaefacdeeac!'])
let g:r = []
call cursor(1, 12)
call feedkeys("a\<Tab>\<BS>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 25)
call feedkeys("I\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 1)
call feedkeys("a\<Tab>x\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['	- é abc-😀日本語 d 日本語😀-é-😀-éd dé é-abcé é', '* acbebfb dfbedabfcdbcbfaccca fcbabaafcbcfdfcabdedadadeacddb acdecedcdbdfae'])
vsplit
vertical resize 30
let g:r = []
call cursor(2, 31)
call feedkeys("a\<Tab>x\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 29)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 40)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=3
set sta
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['theta;iota	zeta,eta	'])
vsplit
vertical resize 30
let g:r = []
call cursor(1, 29)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 28)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 28)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['ab zeta,eta ab, supercalifragilistic, '])
let g:r = []
call cursor(1, 60)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 12)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=2
set et
set sts=2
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
call setline(1, ['ab	ab, x - gamma - gamma	ab, supercalifragilistic kappa/lambda	beta, ab  '])
vsplit
vertical resize 30
let g:r = []
call cursor(1, 60)
call feedkeys("a\<Tab>x\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 40)
call feedkeys("I\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=4
set lbr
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
call setline(1, ['    alpha	delta-epsilon	kappa/lambda  mu.nu	theta;iota, delta-epsilon,'])
vsplit
vertical resize 30
let g:r = []
call cursor(1, 5)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 28)
call feedkeys("a\<Tab>\<BS>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 60)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 60)
call feedkeys("I\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=4
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['    d abc abc é é 日本語-日本語 日本語 é-😀 d 😀-éd-'])
vsplit
vertical resize 20
let g:r = []
call cursor(1, 12)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 20)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 20)
call feedkeys("a\<Tab>x\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=3
set nu
set sts=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	zeta,eta	gamma, x - mu.nu, supercalifragilistic	', '  2) é d 日本語 abc-😀 dd d 日本語d é-abcd abcé-'])
vsplit
vertical resize 20
let g:r = []
call cursor(1, 60)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 28)
call feedkeys("i\<Tab>\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 25)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['1. abc😀d😀 abc d abc-'])
vsplit
vertical resize 30
let g:r = []
call cursor(1, 31)
call feedkeys("a\<Tab>\<BS>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 60)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=3
set nu
set sbr=>>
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
call setline(1, ['日本語 日本語 abc 😀-d é 😀-😀 日本語-日本語abcabc-日本語日本語'])
let g:r = []
call cursor(1, 60)
call feedkeys("a\<Tab>x\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 31)
call feedkeys("I\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 60)
call feedkeys("a\<Tab>\<BS>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=3
set sta
set sw=2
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
call setline(1, ['1. ecfbbcedfcd!aadcccdffcdbfcdfaa dcdecabfecbdfafccfccadeefac ', '1. acd febecc adafffdcaeebecfaeae fbafabd!acabdfcb!ee ffaadfa aaddeca'])
vsplit
vertical resize 30
let g:r = []
call cursor(1, 60)
call feedkeys("i\<Tab>\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 12)
call feedkeys("a\<Tab>x\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 31)
call feedkeys("a\<Tab>x\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 28)
call feedkeys("a\<Tab>x\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['	delta-epsilon, alpha'])
vsplit
vertical resize 30
let g:r = []
call cursor(1, 5)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 31)
call feedkeys("a\<Tab>\<BS>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 29)
call feedkeys("i\<Tab>\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 60)
call feedkeys("I\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=4
set sta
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
call setline(1, ['1. é😀 😀é 日本語 😀 日本語 日本語 abc😀😀abc d-日本語 d d d-é éé d d abc 日本語 déd abc 日本語'])
let g:r = []
call cursor(1, 40)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 20)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 40)
call feedkeys("i\<Tab>\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=8
set sta
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['10: fcd!faefdaceacfebdad!fcbbe!aabcebfdfdc!fdeeecfd ebfbcedfbdfefaededcafabeddefd'])
vsplit
vertical resize 20
let g:r = []
call cursor(1, 1)
call feedkeys("a\<Tab>x\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 60)
call feedkeys("I\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 29)
call feedkeys("a\<Tab>x\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 12)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['gamma  mu.nu ab  alpha - kappa/lambda alpha	kappa/lambda kappa/lambda	'])
vsplit
vertical resize 20
let g:r = []
call cursor(1, 1)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 29)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=8
set sw=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['1. mu.nu	alpha	ab theta;iota', 'é 日本語 😀 abc-😀😀éabc abcd é abc-abc😀-é-😀 日本語 d-abcé é-日本語 abc😀日本語 😀-d abc-'])
vsplit
vertical resize 30
let g:r = []
call cursor(2, 25)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 25)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=8
set nu
set lbr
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
call setline(1, ['日本語 abcabcé dabc d abc'])
vsplit
vertical resize 30
let g:r = []
call cursor(1, 60)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 5)
call feedkeys("I\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 1)
call feedkeys("a\<Tab>x\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['	abbbfeacfafbdefd dfeebdadeaffbebceeafeacf!caabcccdb e bda b!cedfbffaf!', 'theta;iota  zeta,eta '])
let g:r = []
call cursor(2, 25)
call feedkeys("I\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 20)
call feedkeys("a\<Tab>x\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 12)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=8
set bri
set lbr
set sta
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['1. fdbe ebadaacdebbdbadadd fbfbbffdfcfbbaedcebcadfdbb!bdcfefcedadfcccdddbeaefde!', 'theta;iota - zeta,eta zeta,eta alpha  beta	'])
let g:r = []
call cursor(2, 5)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 40)
call feedkeys("i\<Tab>\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['10: mu.nu	theta;iota,'])
vsplit
vertical resize 20
let g:r = []
call cursor(1, 40)
call feedkeys("I\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 31)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 1)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=2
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
call setline(1, ['	supercalifragilistic, gamma  ab	kappa/lambda  supercalifragilistic, delta-epsilon, '])
vsplit
vertical resize 20
let g:r = []
call cursor(1, 1)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 29)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 60)
call feedkeys("i\<Tab>\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 12)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=8
set et
set sts=2
set sw=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	- é-d 😀-日本語é-d 😀-日本語 é d é-d d dabc abc é日本語-d-😀 😀d-日本語日本語-abc abc-😀 ', '        zeta,eta	gamma	x - alpha	supercalifragilistic '])
let g:r = []
call cursor(2, 1)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 60)
call feedkeys("a\<Tab>\<BS>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 5)
call feedkeys("I\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 31)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=8
set sta
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['1. cbdfaffeecacafdcadbed '])
vsplit
vertical resize 20
let g:r = []
call cursor(1, 31)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 25)
call feedkeys("i\<Tab>\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=4
set nu
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['10: zeta,eta  mu.nu - x gamma - gamma ab, gamma, ab  beta delta-epsilon	', '        bdcfdc!afbbbaaebefee'])
vsplit
vertical resize 30
let g:r = []
call cursor(2, 25)
call feedkeys("a\<Tab>x\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 60)
call feedkeys("I\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 5)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['zeta,eta, kappa/lambda'])
let g:r = []
call cursor(1, 12)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 60)
call feedkeys("i\<Tab>\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 5)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 12)
call feedkeys("I\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=2
set sw=2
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
call setline(1, ['* gamma beta  kappa/lambda ', '        bbcaebefeb c bdbbbaaaabacbfceccfabdeadd adcfbeadbfcbee!bbfcfbcfcbfceabbdfdddea '])
vsplit
vertical resize 30
let g:r = []
call cursor(1, 29)
call feedkeys("i\<Tab>\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 31)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 28)
call feedkeys("I\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 1)
call feedkeys("a\<Tab>\<BS>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=2
set lbr
set sw=2
set sts=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['1. mu.nu - delta-epsilon gamma x, kappa/lambda '])
let g:r = []
call cursor(1, 60)
call feedkeys("i\<Tab>\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 29)
call feedkeys("a\<Tab>x\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=8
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
call setline(1, ['10: gamma - supercalifragilistic, theta;iota'])
let g:r = []
call cursor(1, 29)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 29)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 1)
call feedkeys("I\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=2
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
call setline(1, ['10: 😀abcdéabc d😀-日本語 abc-d😀 😀 abc 日本語 😀😀 abc 日本語é abcdd-日本語-éd é-日本語 😀', 'supercalifragilistic	ab, delta-epsilon  '])
vsplit
vertical resize 20
let g:r = []
call cursor(1, 1)
call feedkeys("a\<Tab>x\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 1)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['supercalifragilistic, beta - supercalifragilistic, ab - beta mu.nu - beta,', 'bdf!ddeceafbcacedcbff'])
vsplit
vertical resize 20
let g:r = []
call cursor(1, 1)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 60)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 40)
call feedkeys("i\<Tab>\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 5)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=8
set bri
set sw=2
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
call setline(1, ['1. e fdcdcedebeddadacaaaaf!aeacb cdcabbe', '	- abc 😀 é dé-abc-😀 d-é日本語d abc 😀 abcé 日本語 '])
vsplit
vertical resize 30
let g:r = []
call cursor(1, 20)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 31)
call feedkeys("i\<Tab>\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 40)
call feedkeys("i\<Tab>\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 31)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=2
set lbr
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  2) 日本語 😀-d-d 😀abcé abc-😀 dé-😀 é日本語 é é😀 日本語 日本語 😀 😀-日本語 d-é 日本語abc 😀'])
vsplit
vertical resize 20
let g:r = []
call cursor(1, 25)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 60)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 40)
call feedkeys("i\<Tab>\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 60)
call feedkeys("i\<Tab>\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['1. aaeedeafdabecbacecbdfaa!', '1. gamma  gamma, delta-epsilon x	gamma mu.nu  '])
let g:r = []
call cursor(2, 25)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 28)
call feedkeys("a\<Tab>x\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['	- abc-d日本語 éabc-d😀 é😀日本語 日本語 d😀abc-abc-'])
vsplit
vertical resize 30
let g:r = []
call cursor(1, 31)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 1)
call feedkeys("a\<Tab>x\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 5)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 60)
call feedkeys("a\<Tab>x\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=4
set sw=2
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
call setline(1, ['    delta-epsilon  gamma -', '10: delta-epsilon  mu.nu - x, delta-epsilon -'])
let g:r = []
call cursor(2, 12)
call feedkeys("a\<Tab>x\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 28)
call feedkeys("a\<Tab>x\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=2
set sts=2
set et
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
call setline(1, ['* supercalifragilistic, gamma zeta,eta - zeta,eta ab ab, beta  theta;iota '])
vsplit
vertical resize 20
let g:r = []
call cursor(1, 28)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 60)
call feedkeys("I\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 5)
call feedkeys("a\<Tab>x\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=2
set bri
set nu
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
call setline(1, ['	- dfddfecaebdb dfcaabecfbeedcfeebaaea!dccdaebdbdaba cbea!eaceacfbacdcbdadbdcfe ', 'gamma, zeta,eta alpha'])
let g:r = []
call cursor(1, 1)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 5)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['        delta-epsilon', '  2) supercalifragilistic  gamma - supercalifragilistic	'])
let g:r = []
call cursor(2, 60)
call feedkeys("I\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 60)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=8
set bri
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
call setline(1, ['1. abcé éd-😀abc é é日本語-'])
let g:r = []
call cursor(1, 25)
call feedkeys("a\<Tab>\<BS>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 25)
call feedkeys("I\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=3
set sw=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  zeta,eta  kappa/lambda - beta - kappa/lambda ', '  2) beta, alpha delta-epsilon delta-epsilon gamma - x  mu.nu, mu.nu  '])
vsplit
vertical resize 20
let g:r = []
call cursor(1, 20)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 12)
call feedkeys("I\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 31)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=3
set sbr=>>
set sw=2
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
call setline(1, ['	- beta - supercalifragilistic x theta;iota  '])
vsplit
vertical resize 20
let g:r = []
call cursor(1, 28)
call feedkeys("I\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 20)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=8
set sbr=+
set sts=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['supercalifragilistic ', '    theta;iota mu.nu - '])
let g:r = []
call cursor(1, 60)
call feedkeys("I\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 40)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 12)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['	- ab	theta;iota  zeta,eta	x  x beta gamma  ', '        theta;iota, supercalifragilistic '])
vsplit
vertical resize 20
let g:r = []
call cursor(2, 5)
call feedkeys("a\<Tab>\<BS>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 28)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=3
set sts=2
set sta
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	beeadeacffe!bafddfcaeccde', '10: beta - mu.nu x theta;iota '])
vsplit
vertical resize 30
let g:r = []
call cursor(1, 31)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 20)
call feedkeys("i\<Tab>\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 1)
call feedkeys("a\<Tab>x\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 12)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=8
set nu
set sbr=>>
set sts=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ecadafccf dbaaaebbfadbcc', '  2) ab	delta-epsilon supercalifragilistic  x mu.nu	beta x delta-epsilon	'])
let g:r = []
call cursor(2, 12)
call feedkeys("a\<Tab>x\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 25)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 5)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 28)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['  é-é d 日本語 abc-ééabc '])
let g:r = []
call cursor(1, 20)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 12)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 31)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 40)
call feedkeys("I\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=8
set lbr
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['1. ab ab - beta	ab, mu.nu, beta supercalifragilistic '])
vsplit
vertical resize 20
let g:r = []
call cursor(1, 28)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 60)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 31)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=8
set sta
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	gamma - theta;iota - mu.nu zeta,eta, kappa/lambda - '])
let g:r = []
call cursor(1, 1)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 20)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 20)
call feedkeys("a\<Tab>x\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 40)
call feedkeys("I\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=4
set et
set sta
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['* alpha, beta  delta-epsilon, alpha - gamma -'])
vsplit
vertical resize 20
let g:r = []
call cursor(1, 1)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 60)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 29)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=2
set sts=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['1. 😀 abc-😀 d-日本語-😀é😀-😀 😀😀-abc 日本語 d-d 日本語d日本語-😀-abc 😀日本語d 日本語-d 日本語 abc'])
vsplit
vertical resize 30
let g:r = []
call cursor(1, 20)
call feedkeys("i\<Tab>\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 1)
call feedkeys("a\<Tab>\<BS>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=3
set bri
set sta
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['        adabcffbcefccfcbba bbafbaddaffb f cbfbccbcbabbbfacbddffbdacbbeb ', '    😀 abc d 日本語 abc😀'])
let g:r = []
call cursor(2, 1)
call feedkeys("a\<Tab>x\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 28)
call feedkeys("a\<Tab>x\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['abc d é 😀d d-😀😀 d-é'])
let g:r = []
call cursor(1, 31)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 12)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=2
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
call setline(1, ['deaefadfbccbfbbcacaccab fafdeeebaafebfcdbdfca edefbfdaa!bedfdbebdcdadfeafd', '	- x - mu.nu  alpha  ab beta, gamma	zeta,eta mu.nu mu.nu, ab mu.nu - ab'])
let g:r = []
call cursor(2, 31)
call feedkeys("a\<Tab>x\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 60)
call feedkeys("I\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 25)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 40)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['    zeta,eta, alpha beta	theta;iota ab - alpha  mu.nu, beta - supercalifragilistic,'])
vsplit
vertical resize 20
let g:r = []
call cursor(1, 31)
call feedkeys("o\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 25)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 25)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 12)
call feedkeys("i\<Tab>\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set ts=4
set sbr=>>
set sbr=+
set sw=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['mu.nu, mu.nu - ab  alpha delta-epsilon	alpha - ', '10: eeb beffbbbdfbbadbadee!cbacefbcedffebaaeaffbe aaaffbeafadb cccc cfafcaadbdbddeccefadabfeabdaba'])
vsplit
vertical resize 30
let g:r = []
call cursor(1, 60)
call feedkeys("i\<Tab>\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 12)
call feedkeys("a\<Tab>x\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=abcdef
set ts=2
set cpo+=n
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
call setline(1, ['* ab	gamma alpha	theta;iota, gamma	', '	cfdfeceddefcacbaacffc '])
vsplit
vertical resize 6
let g:r = []
call cursor(1, 3)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 20)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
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
call setline(1, ['* 日本語 😀-abc', 'theta;iota - beta	kappa/lambda  '])
vsplit
vertical resize 7
let g:r = []
call cursor(1, 14)
call feedkeys("a\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 14)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ab
set ts=4
set lbr
set cpo+=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['1. mu.nu - ', '        😀 abc-😀 d 日本語 😀 abc-😀日本語 '])
vsplit
vertical resize 7
let g:r = []
call cursor(2, 6)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ab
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
call setline(1, ['gamma  gamma - delta-epsilon - '])
vsplit
vertical resize 16
let g:r = []
call cursor(1, 20)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
set ts=4
set lbr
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
call setline(1, ['  alpha alpha	theta;iota  zeta,eta,'])
vsplit
vertical resize 5
let g:r = []
call cursor(1, 3)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ab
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
call setline(1, ['10: zeta,eta  beta beta	', 'abcabc éé-'])
vsplit
vertical resize 7
let g:r = []
call cursor(1, 9)
call add(g:r, Where())
call cursor(1, 1)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
set ts=2
set lbr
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
call setline(1, ['theta;iota'])
vsplit
vertical resize 6
let g:r = []
call cursor(1, 14)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=+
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
call setline(1, ['    mu.nu beta  ab, ab, mu.nu '])
vsplit
vertical resize 12
let g:r = []
call cursor(1, 9)
call add(g:r, Where())
call cursor(1, 14)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ab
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
call setline(1, ['mu.nu  kappa/lambda	', '* supercalifragilistic - '])
vsplit
vertical resize 5
let g:r = []
call cursor(2, 14)
call add(g:r, Where())
call cursor(2, 9)
call add(g:r, Where())
call cursor(2, 3)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ab
set ts=3
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['        abc'])
vsplit
vertical resize 8
let g:r = []
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>>>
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
call setline(1, ['beta, supercalifragilistic	', '    日本語-abc 日本語é abc'])
vsplit
vertical resize 6
let g:r = []
call cursor(1, 3)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 14)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=+
set ts=8
set cpo+=n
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
call setline(1, ['	gamma	ab ', '	- zeta,eta,'])
vsplit
vertical resize 10
let g:r = []
call cursor(2, 3)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 6)
call add(g:r, Where())
call cursor(2, 1)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=NONE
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
call setline(1, ['  theta;iota delta-epsilon - mu.nu '])
vsplit
vertical resize 10
let g:r = []
call cursor(1, 14)
call add(g:r, Where())
call cursor(1, 9)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 14)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
set ts=8
set et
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
call setline(1, ['	dabc 日本語 '])
vsplit
vertical resize 10
let g:r = []
call cursor(1, 14)
call add(g:r, Where())
call cursor(1, 3)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=→→→
set ts=3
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
call setline(1, ['    x beta	', '1. cbbbfffc'])
vsplit
vertical resize 5
let g:r = []
call cursor(2, 9)
call add(g:r, Where())
call cursor(1, 14)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ab
set ts=4
set cpo+=n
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
call setline(1, ['    delta-epsilon delta-epsilon	', 'afcbcfcedbf'])
vsplit
vertical resize 6
let g:r = []
call cursor(2, 14)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>>>
set ts=2
set cpo+=n
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	d abc-日本語 abc-日本語 abc日本語 😀 日本語 '])
vsplit
vertical resize 8
let g:r = []
call cursor(1, 9)
call add(g:r, Where())
call cursor(1, 6)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 9)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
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
call setline(1, ['zeta,eta alpha	beta, beta, x'])
vsplit
vertical resize 10
let g:r = []
call cursor(1, 14)
call add(g:r, Where())
call cursor(1, 6)
call add(g:r, Where())
call cursor(1, 6)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=→→→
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
call setline(1, ['    delta-epsilon	theta;iota -', '        theta;iota'])
vsplit
vertical resize 10
let g:r = []
call cursor(1, 14)
call add(g:r, Where())
call cursor(2, 9)
call feedkeys("a\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=abcdef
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
call setline(1, ['fcabbafcaccdbbafaaadecaccd ebfffeeacdfbebedfdaabaefd!', '  afdffaccccbdbdbddcfcdfaeeccdef '])
vsplit
vertical resize 7
let g:r = []
call cursor(1, 3)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=abcdef
set ts=2
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  2) ab, theta;iota ', '  2) kappa/lambda, alpha	mu.nu	'])
vsplit
vertical resize 5
let g:r = []
call cursor(2, 14)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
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
call setline(1, ['* theta;iota - gamma ', '    affcddccbebbdfcfbccebbbdd'])
vsplit
vertical resize 8
let g:r = []
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=abcdef
set ts=4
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
call setline(1, ['    delta-epsilon theta;iota  ', '	theta;iota  supercalifragilistic '])
vsplit
vertical resize 10
let g:r = []
call cursor(1, 6)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
set ts=4
set bri
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['10: alpha  mu.nu	delta-epsilon -'])
vsplit
vertical resize 8
let g:r = []
call cursor(1, 6)
call add(g:r, Where())
call cursor(1, 1)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 6)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=abcdef
set ts=2
set cpo+=n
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
call setline(1, ['        alpha - ab, '])
vsplit
vertical resize 10
let g:r = []
call cursor(1, 3)
call add(g:r, Where())
call cursor(1, 9)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=NONE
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
call setline(1, ['	- supercalifragilistic	kappa/lambda -', '        supercalifragilistic	'])
vsplit
vertical resize 5
let g:r = []
call cursor(1, 20)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 9)
call feedkeys("a\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
set ts=4
set lbr
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  zeta,eta ab, x gamma	mu.nu', '	- cfcdfddccaecdcb '])
vsplit
vertical resize 8
let g:r = []
call cursor(1, 9)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 14)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=NONE
set ts=4
set cpo+=n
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
call setline(1, ['	- kappa/lambda delta-epsilon  ', '10: gamma zeta,eta, beta, delta-epsilon, '])
vsplit
vertical resize 6
let g:r = []
call cursor(1, 3)
call add(g:r, Where())
call cursor(1, 6)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=abcdef
set ts=8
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
call setline(1, ['10: x  supercalifragilistic -', '	- bbbcaadabdddfdeaf bfe cecfd!'])
vsplit
vertical resize 10
let g:r = []
call cursor(2, 20)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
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
call setline(1, ['1. supercalifragilistic  mu.nu'])
vsplit
vertical resize 10
let g:r = []
call cursor(1, 9)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ab
set ts=3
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
call setline(1, ['  2) cdf afafccacdffbccbcadbf!'])
vsplit
vertical resize 8
let g:r = []
call cursor(1, 14)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=→→→
set ts=2
set nu
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['* dd-日本語😀 abc abc é 😀 日本語abc 日本語', '	- x	supercalifragilistic x -'])
vsplit
vertical resize 10
let g:r = []
call cursor(2, 20)
call add(g:r, Where())
call cursor(1, 6)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ab
set ts=4
set bri
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta theta;iota, delta-epsilon'])
vsplit
vertical resize 12
let g:r = []
call cursor(1, 3)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 9)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 6)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
set ts=3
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
call setline(1, ['  gamma -', '	zeta,eta, '])
vsplit
vertical resize 16
let g:r = []
call cursor(2, 20)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>>>
set ts=3
set et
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
call setline(1, ['	x delta-epsilon zeta,eta	ab, ', '1. alpha - '])
vsplit
vertical resize 7
let g:r = []
call cursor(1, 20)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 14)
call add(g:r, Where())
call cursor(2, 9)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ab
set ts=2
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
call setline(1, ['é 😀 d é-日本語-😀 😀-日本語 😀 😀 é 日本語'])
vsplit
vertical resize 16
let g:r = []
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>>>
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
call setline(1, ['        ecdcaabfcafccecceddaacda'])
vsplit
vertical resize 10
let g:r = []
call cursor(1, 3)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 9)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 14)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=+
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
call setline(1, ['	- ab - gamma zeta,eta	zeta,eta - ', '10: cdbbfee'])
vsplit
vertical resize 8
let g:r = []
call cursor(1, 1)
call feedkeys("a\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 1)
call feedkeys("a\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>>>
set ts=8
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
call setline(1, ['	- delta-epsilon, beta - x kappa/lambda, '])
vsplit
vertical resize 12
let g:r = []
call cursor(1, 14)
call feedkeys("a\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=+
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
call setline(1, ['    bccdcacffebcb ', '1. é é 😀 é '])
vsplit
vertical resize 7
let g:r = []
call cursor(2, 1)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 3)
call feedkeys("a\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 3)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
set ts=8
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
call setline(1, ['ab, theta;iota  delta-epsilon	'])
vsplit
vertical resize 16
let g:r = []
call cursor(1, 1)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
set ts=3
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
call setline(1, ['10: alpha', '1. kappa/lambda'])
vsplit
vertical resize 5
let g:r = []
call cursor(1, 1)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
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
call setline(1, ['  kappa/lambda -', '    delta-epsilon - mu.nu	kappa/lambda '])
vsplit
vertical resize 8
let g:r = []
call cursor(2, 20)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=+
set ts=3
set lbr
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
call setline(1, ['* gamma	beta ', '1. gamma gamma x mu.nu  ab - mu.nu'])
vsplit
vertical resize 7
let g:r = []
call cursor(1, 14)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=+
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
call setline(1, ['	supercalifragilistic	x	ab  mu.nu'])
vsplit
vertical resize 5
let g:r = []
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
set ts=4
set et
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
call setline(1, ['        ab delta-epsilon beta  ', '  d 😀😀-😀-日本語-'])
vsplit
vertical resize 6
let g:r = []
call cursor(2, 9)
call add(g:r, Where())
call cursor(1, 9)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 14)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ab
set ts=4
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['kappa/lambda mu.nu -'])
vsplit
vertical resize 7
let g:r = []
call cursor(1, 6)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 3)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>>>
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
call setline(1, ['    gamma, theta;iota	delta-epsilon - ', '1. 😀 日本語 d😀-abc é 日本語-é abc abc'])
vsplit
vertical resize 8
let g:r = []
call cursor(2, 20)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ab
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
call setline(1, ['	mu.nu  gamma	theta;iota', '* mu.nu alpha  kappa/lambda -'])
vsplit
vertical resize 12
let g:r = []
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 20)
call feedkeys("a\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 3)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=NONE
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
call setline(1, ['        supercalifragilistic', '10: d!ecfeaeccbbc ccaccadbebfcdcfdabaae '])
vsplit
vertical resize 5
let g:r = []
call cursor(2, 9)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
set ts=4
set nu
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['        cefabcefccabaaadebc fefdbbf!', '	- x, zeta,eta - beta '])
vsplit
vertical resize 16
let g:r = []
call cursor(1, 20)
call feedkeys("a\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=→→→
set ts=3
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
call setline(1, ['10: 😀 é日本語'])
vsplit
vertical resize 5
let g:r = []
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 9)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=abcdef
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
call setline(1, ['	- é-😀 日本語-😀 d-😀abc'])
vsplit
vertical resize 7
let g:r = []
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=→→→
set ts=3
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
call setline(1, ['	beta  supercalifragilistic', '    beta delta-epsilon'])
vsplit
vertical resize 6
let g:r = []
call cursor(2, 1)
call add(g:r, Where())
call cursor(1, 6)
call add(g:r, Where())
call cursor(2, 3)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
set ts=3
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
call setline(1, ['  mu.nu beta - kappa/lambda x', '	mu.nu delta-epsilon -'])
vsplit
vertical resize 6
let g:r = []
call cursor(1, 6)
call add(g:r, Where())
call cursor(1, 14)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>>>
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
call setline(1, ['	- cdfbabaaadecbdcb ddaaecbdc!', '10: abc 日本語 dééabc abc'])
vsplit
vertical resize 16
let g:r = []
call cursor(2, 9)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=abcdef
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
call setline(1, ['  2) d日本語abc-日本語 d abc日本語 😀-d '])
vsplit
vertical resize 10
let g:r = []
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 20)
call feedkeys("a\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=→→→
set ts=8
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
call setline(1, ['        alpha beta  zeta,eta	beta	'])
vsplit
vertical resize 12
let g:r = []
call cursor(1, 1)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>>>
set ts=4
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ecaacffbabeaccefebed'])
vsplit
vertical resize 5
let g:r = []
call cursor(1, 20)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 14)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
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
call setline(1, ['10: abc😀😀abc ', '  x	ab gamma  mu.nu  delta-epsilon	'])
vsplit
vertical resize 12
let g:r = []
call cursor(2, 1)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
set ts=8
set nu
set cpo+=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['        kappa/lambda  '])
vsplit
vertical resize 6
let g:r = []
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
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
call setline(1, ['	theta;iota, ', '  2) kappa/lambda - delta-epsilon,'])
vsplit
vertical resize 10
let g:r = []
call cursor(2, 14)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=→→→
set ts=3
set cpo+=n
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['1. mu.nu - '])
vsplit
vertical resize 5
let g:r = []
call cursor(1, 9)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>>>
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
call setline(1, ['10: 日本語-😀😀 d 😀日本語 abc', '	ab ab supercalifragilistic	'])
vsplit
vertical resize 6
let g:r = []
call cursor(2, 14)
call feedkeys("a\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 1)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=abcdef
set ts=8
set nu
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['kappa/lambda '])
vsplit
vertical resize 5
let g:r = []
call cursor(1, 20)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=NONE
set ts=3
set cpo+=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['* alpha  supercalifragilistic	', '10: 😀 日本語 '])
vsplit
vertical resize 12
let g:r = []
call cursor(1, 20)
call feedkeys("a\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 20)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 6)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ab
set ts=8
set bri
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
call setline(1, ['* theta;iota '])
vsplit
vertical resize 12
let g:r = []
call cursor(1, 14)
call add(g:r, Where())
call cursor(1, 6)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=NONE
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
call setline(1, ['  2) theta;iota  zeta,eta beta - ', '    zeta,eta, kappa/lambda, '])
vsplit
vertical resize 16
let g:r = []
call cursor(1, 9)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=→→→
set ts=4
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
call setline(1, ['1. supercalifragilistic - ', '	delta-epsilon alpha	x - beta,'])
vsplit
vertical resize 5
let g:r = []
call cursor(1, 20)
call add(g:r, Where())
call cursor(2, 14)
call feedkeys("a\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
set ts=2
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
call setline(1, ['日本語日本語 abc-', '	- delta-epsilon - kappa/lambda'])
vsplit
vertical resize 16
let g:r = []
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ab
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
call setline(1, ['        zeta,eta', '    alpha supercalifragilistic '])
vsplit
vertical resize 5
let g:r = []
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(2, 14)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=+
set ts=2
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
call setline(1, ['	deeeefebdac '])
vsplit
vertical resize 8
let g:r = []
call cursor(1, 20)
call add(g:r, Where())
call cursor(1, 3)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>>>
set ts=8
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  beaedecfdbdffcddaefd!efdcbbabcbacabbbbfbcade'])
vsplit
vertical resize 5
let g:r = []
call cursor(1, 6)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 14)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=abcdef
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
call setline(1, ['beta gamma kappa/lambda kappa/lambda	'])
vsplit
vertical resize 10
let g:r = []
call cursor(1, 14)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=NONE
set ts=8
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
call setline(1, ['        dcfcdfdccfbedfdf ', '10: kappa/lambda	'])
vsplit
vertical resize 16
let g:r = []
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 14)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 14)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ab
set ts=4
set cpo+=n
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
call setline(1, ['	beta, zeta,eta mu.nu  theta;iota '])
vsplit
vertical resize 10
let g:r = []
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=NONE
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
call setline(1, ['        beta  alpha	', '    theta;iota  mu.nu	gamma -'])
vsplit
vertical resize 10
let g:r = []
call cursor(1, 1)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 14)
call add(g:r, Where())
call cursor(1, 3)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=+
set ts=3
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
call setline(1, ['10: theta;iota - x theta;iota'])
vsplit
vertical resize 10
let g:r = []
call cursor(1, 1)
call feedkeys("a\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=NONE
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
call setline(1, ['* cbecfee!'])
vsplit
vertical resize 12
let g:r = []
call cursor(1, 3)
call add(g:r, Where())
call cursor(1, 3)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>>>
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
call setline(1, ['	supercalifragilistic', '    é é-éabc abc-日本語-abc abc日本語 '])
vsplit
vertical resize 12
let g:r = []
call cursor(2, 3)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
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
call setline(1, ['  2) delta-epsilon,', '  2) theta;iota beta'])
vsplit
vertical resize 10
let g:r = []
call cursor(1, 1)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 9)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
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
call setline(1, ['    zeta,eta, mu.nu	x mu.nu kappa/lambda ', '  abc 😀日本語-d é é abc '])
vsplit
vertical resize 6
let g:r = []
call cursor(1, 14)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 1)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>>>
set ts=4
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
call setline(1, ['    gamma delta-epsilon -', 'gamma delta-epsilon'])
vsplit
vertical resize 7
let g:r = []
call cursor(1, 20)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=→→→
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
call setline(1, ['* theta;iota'])
vsplit
vertical resize 6
let g:r = []
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=NONE
set ts=2
set nu
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['* alpha  theta;iota'])
vsplit
vertical resize 12
let g:r = []
call cursor(1, 9)
call add(g:r, Where())
call cursor(1, 3)
call add(g:r, Where())
call cursor(1, 3)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
set ts=3
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  ab  alpha alpha - ', '        beta delta-epsilon beta	'])
vsplit
vertical resize 6
let g:r = []
call cursor(2, 3)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 20)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 9)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>>>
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
call setline(1, ['  beta  x theta;iota supercalifragilistic', '1. ddeaceeaedfdefebeacbbdebceecf'])
vsplit
vertical resize 5
let g:r = []
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
set ts=4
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
call setline(1, ['	- gamma	supercalifragilistic, '])
vsplit
vertical resize 7
let g:r = []
call cursor(1, 6)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
set ts=2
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
call setline(1, ['    x, mu.nu - '])
vsplit
vertical resize 8
let g:r = []
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
set ts=3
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
call setline(1, ['        alpha	ab ab zeta,eta -', '	- d-d 日本語😀-日本語 😀-😀'])
vsplit
vertical resize 12
let g:r = []
call cursor(2, 1)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>>>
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
call setline(1, ['kappa/lambda kappa/lambda	', '        abc-日本語d日本語dabc d abc'])
vsplit
vertical resize 6
let g:r = []
call cursor(1, 3)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>>>
set ts=8
set cpo+=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  2) x alpha  gamma delta-epsilon'])
vsplit
vertical resize 16
let g:r = []
call cursor(1, 20)
call feedkeys("a\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=→→→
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
call setline(1, ['gamma kappa/lambda	supercalifragilistic ', 'theta;iota  '])
vsplit
vertical resize 16
let g:r = []
call cursor(2, 14)
call feedkeys("a\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>>>
set ts=3
set cpo+=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['d-😀 d-abc abc éd-😀 日本語-'])
vsplit
vertical resize 10
let g:r = []
call cursor(1, 6)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=NONE
set ts=2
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
call setline(1, ['10: zeta,eta,', '* zeta,eta	alpha  x'])
vsplit
vertical resize 5
let g:r = []
call cursor(1, 20)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(2, 6)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=+
set ts=3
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
call setline(1, ['  2) dd😀 d-', '* ab mu.nu	'])
vsplit
vertical resize 12
let g:r = []
call cursor(1, 6)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=NONE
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
call setline(1, ['10: 日本語dd-abcabc-é é', '* 😀😀 d é é-é-abc 😀日本語-'])
vsplit
vertical resize 5
let g:r = []
call cursor(2, 20)
call add(g:r, Where())
call cursor(2, 14)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=abcdef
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
call setline(1, ['    d é abc 日本語-éé-é-', 'é-😀日本語 abc日本語éabc 日本語'])
vsplit
vertical resize 10
let g:r = []
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 6)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 6)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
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
call setline(1, ['1. d abc d😀 d 日本語-é'])
vsplit
vertical resize 12
let g:r = []
call cursor(1, 20)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=+
set ts=4
set bri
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
call setline(1, ['  2) cafbabfdcbaecebbbcecbabbafe!', '10: d-日本語 é 😀 é abc '])
vsplit
vertical resize 6
let g:r = []
call cursor(2, 14)
call add(g:r, Where())
call cursor(2, 3)
call add(g:r, Where())
call cursor(2, 6)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=+
set ts=4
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
call setline(1, ['1. dfaaddffddfbcf!cedffecfedfcefbadbdadffab'])
vsplit
vertical resize 5
let g:r = []
call cursor(1, 14)
call add(g:r, Where())
call cursor(1, 6)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>>>
set ts=2
set cpo+=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zeta,eta - kappa/lambda delta-epsilon'])
vsplit
vertical resize 10
let g:r = []
call cursor(1, 3)
call feedkeys("a\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 1)
call feedkeys("a\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 6)
call feedkeys("a\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=NONE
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
call setline(1, ['	mu.nu, delta-epsilon '])
vsplit
vertical resize 5
let g:r = []
call cursor(1, 6)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=abcdef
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
call setline(1, ['    d-é 😀 😀日本語-😀 é-日本語 d-😀-😀dd'])
vsplit
vertical resize 8
let g:r = []
call cursor(1, 1)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 6)
call add(g:r, Where())
call cursor(1, 3)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ab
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
call setline(1, ['  dacbeebbbaacbffbdcbafd!', '  2) mu.nu, zeta,eta'])
vsplit
vertical resize 10
let g:r = []
call cursor(1, 3)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
set ts=4
set cpo+=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['10: supercalifragilistic	'])
vsplit
vertical resize 12
let g:r = []
call cursor(1, 6)
call feedkeys("a\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 6)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 6)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=→→→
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
call setline(1, ['efcdfabaecbd!', '  😀-😀 日本語 abc abcabc'])
vsplit
vertical resize 5
let g:r = []
call cursor(1, 1)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>>>
set ts=8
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
call setline(1, ['10: gamma x	ab theta;iota	'])
vsplit
vertical resize 6
let g:r = []
call cursor(1, 6)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ab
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
call setline(1, ['    beta beta	', '  theta;iota ab kappa/lambda  '])
vsplit
vertical resize 10
let g:r = []
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=NONE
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
call setline(1, ['  2) kappa/lambda  beta	'])
vsplit
vertical resize 12
let g:r = []
call cursor(1, 3)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 6)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>>>
set ts=4
set lbr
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
call setline(1, ['    beta beta	', '    delta-epsilon	ab	'])
vsplit
vertical resize 8
let g:r = []
call cursor(2, 14)
call feedkeys("a\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
set ts=8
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
call setline(1, ['10: x	x, theta;iota ', '	- mu.nu, mu.nu gamma, gamma, '])
vsplit
vertical resize 10
let g:r = []
call cursor(1, 3)
call feedkeys("a\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 3)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=→→→
set ts=2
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
call setline(1, ['	- ebefddbaebdecfaaccd fbbcfadbafdcc '])
vsplit
vertical resize 16
let g:r = []
call cursor(1, 9)
call add(g:r, Where())
call cursor(1, 6)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=→→→
set ts=4
set bri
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
call setline(1, ['zeta,eta  beta	x - supercalifragilistic - '])
vsplit
vertical resize 16
let g:r = []
call cursor(1, 6)
call add(g:r, Where())
call cursor(1, 1)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 9)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>>>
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
call setline(1, ['1. é d日本語-', '  mu.nu mu.nu'])
vsplit
vertical resize 12
let g:r = []
call cursor(2, 14)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 6)
call feedkeys("a\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 14)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=NONE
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
call setline(1, ['	alpha	beta - '])
vsplit
vertical resize 7
let g:r = []
call cursor(1, 9)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ab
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
call setline(1, ['1. edaeccdff afcfafeaae!faccdbf', '        aebdecfffc!'])
vsplit
vertical resize 12
let g:r = []
call cursor(2, 3)
call feedkeys("a\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 9)
call add(g:r, Where())
call cursor(1, 3)
call feedkeys("a\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
set ts=8
set bri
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
call setline(1, ['    dd-😀-é-日本語-abc-abc '])
vsplit
vertical resize 7
let g:r = []
call cursor(1, 6)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 14)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>>>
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
call setline(1, ['ebebbe fdafadaecdadeaafcecafbadcbfeeb'])
vsplit
vertical resize 7
let g:r = []
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=abcdef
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
call setline(1, ['x  mu.nu -'])
vsplit
vertical resize 7
let g:r = []
call cursor(1, 3)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 9)
call feedkeys("a\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=+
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
call setline(1, ['10: ab beta	ab delta-epsilon -'])
vsplit
vertical resize 12
let g:r = []
call cursor(1, 6)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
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
call setline(1, ['10: gamma -'])
vsplit
vertical resize 8
let g:r = []
call cursor(1, 14)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 6)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 6)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=NONE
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
call setline(1, ['10: supercalifragilistic, mu.nu'])
vsplit
vertical resize 7
let g:r = []
call cursor(1, 14)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 9)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=+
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
call setline(1, ['* d日本語 日本語'])
vsplit
vertical resize 8
let g:r = []
call cursor(1, 3)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 3)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 1)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ab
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
call setline(1, ['10: ab, kappa/lambda	'])
vsplit
vertical resize 7
let g:r = []
call cursor(1, 14)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=abcdef
set ts=2
set lbr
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
call setline(1, ['supercalifragilistic '])
vsplit
vertical resize 12
let g:r = []
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=→→→
set ts=8
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  2) 😀 d-日本語'])
vsplit
vertical resize 5
let g:r = []
call cursor(1, 1)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=NONE
set ts=2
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
call setline(1, ['zeta,eta, mu.nu alpha -'])
vsplit
vertical resize 5
let g:r = []
call cursor(1, 14)
call add(g:r, Where())
call cursor(1, 6)
call add(g:r, Where())
call cursor(1, 14)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
set ts=2
set et
set cpo+=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['        zeta,eta ab -'])
vsplit
vertical resize 8
let g:r = []
call cursor(1, 1)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 6)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 3)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=abcdef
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
call setline(1, ['	ab  alpha  kappa/lambda mu.nu'])
vsplit
vertical resize 10
let g:r = []
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>>>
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
call setline(1, ['  2) 😀-😀 é😀d 日本語é é-😀 d é abc'])
vsplit
vertical resize 16
let g:r = []
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=+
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
call setline(1, ['1. gamma theta;iota mu.nu	gamma, ', '10: theta;iota, ab kappa/lambda'])
vsplit
vertical resize 16
let g:r = []
call cursor(2, 20)
call feedkeys("a\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ab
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
call setline(1, ['10: dafcabfceacbbdaddaceedeabe!', '        kappa/lambda, zeta,eta - '])
vsplit
vertical resize 16
let g:r = []
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>>>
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
call setline(1, ['* fdfcecfd ecacfdd!ccfdefbefaeadabcfedca ', '    mu.nu ab - kappa/lambda - '])
vsplit
vertical resize 7
let g:r = []
call cursor(2, 9)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=+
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
call setline(1, ['10: x x theta;iota	x - ', '	x  supercalifragilistic, '])
vsplit
vertical resize 7
let g:r = []
call cursor(1, 20)
call add(g:r, Where())
call cursor(2, 9)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>>>
set ts=8
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	- fddadfaebaceefd!', '	theta;iota	supercalifragilistic'])
vsplit
vertical resize 6
let g:r = []
call cursor(1, 9)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>>>
set ts=3
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x - theta;iota, ', '  日本語 abc-éd-abc 😀d-'])
vsplit
vertical resize 5
let g:r = []
call cursor(2, 1)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=→→→
set ts=8
set et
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
call setline(1, ['abc 😀日本語 abc-😀 日本語 é '])
vsplit
vertical resize 5
let g:r = []
call cursor(1, 14)
call add(g:r, Where())
call cursor(1, 14)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=→→→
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
call setline(1, ['fccdb!bf!bfbbbaefeca '])
vsplit
vertical resize 12
let g:r = []
call cursor(1, 3)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 1)
call feedkeys("a\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>>>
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
call setline(1, ['fccdabaddeecfef!dbcedcdffeabcfdfedefadb '])
vsplit
vertical resize 16
let g:r = []
call cursor(1, 20)
call add(g:r, Where())
call cursor(1, 9)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=NONE
set ts=2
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
call setline(1, ['    supercalifragilistic'])
vsplit
vertical resize 6
let g:r = []
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 9)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 1)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=+
set ts=3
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
call setline(1, ['10: x	mu.nu	zeta,eta, '])
vsplit
vertical resize 5
let g:r = []
call cursor(1, 14)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 1)
call feedkeys("a\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 9)
call feedkeys("a\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>>>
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
call setline(1, ['  2) kappa/lambda	', '  beta	mu.nu	'])
vsplit
vertical resize 5
let g:r = []
call cursor(1, 14)
call feedkeys("a\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=→→→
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
call setline(1, ['  2) theta;iota -'])
vsplit
vertical resize 8
let g:r = []
call cursor(1, 9)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 6)
call add(g:r, Where())
call cursor(1, 9)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
set ts=3
set et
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
call setline(1, ['  x ab	kappa/lambda	'])
vsplit
vertical resize 8
let g:r = []
call cursor(1, 9)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 14)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 20)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
set ts=2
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
call setline(1, ['1. ab theta;iota - gamma - delta-epsilon -'])
vsplit
vertical resize 6
let g:r = []
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 6)
call feedkeys("a\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=abcdef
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
call setline(1, ['	beta  gamma	'])
vsplit
vertical resize 10
let g:r = []
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 14)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=abcdef
set ts=2
set nu
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	- ab, supercalifragilistic '])
vsplit
vertical resize 6
let g:r = []
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 6)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ab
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
call setline(1, ['cdacfedaacfaebba daf!', 'dbdebdbeefdacfeaabbabedeaadd '])
vsplit
vertical resize 5
let g:r = []
call cursor(2, 20)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 6)
call feedkeys("a\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=+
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
call setline(1, ['    theta;iota'])
vsplit
vertical resize 16
let g:r = []
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 6)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=abcdef
set ts=8
set cpo+=n
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  2) 日本語-😀 é 日本語é 日本語-', '	alpha ab -'])
vsplit
vertical resize 6
let g:r = []
call cursor(2, 1)
call feedkeys("a\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 14)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>>>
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
call setline(1, ['theta;iota - supercalifragilistic '])
vsplit
vertical resize 8
let g:r = []
call cursor(1, 3)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=+
set ts=4
set et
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
call setline(1, ['  alpha  gamma delta-epsilon	'])
vsplit
vertical resize 16
let g:r = []
call cursor(1, 1)
call feedkeys("a\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 20)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=→→→
set ts=8
set cpo+=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['10: delta-epsilon, gamma -', '  2) kappa/lambda kappa/lambda'])
vsplit
vertical resize 7
let g:r = []
call cursor(2, 9)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=NONE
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
call setline(1, ['10: 😀d 日本語-é abcabc é-é éd-é 日本語', '    x, alpha  theta;iota - theta;iota  '])
vsplit
vertical resize 5
let g:r = []
call cursor(1, 14)
call add(g:r, Where())
call cursor(1, 3)
call add(g:r, Where())
call cursor(2, 3)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=NONE
set ts=4
set et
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
call setline(1, ['  2) ebaacacdbbecaacefdb', 'dbbcfeecebacceaeecdedad!fcfdeadfeadcdbeadfd '])
vsplit
vertical resize 8
let g:r = []
call cursor(1, 3)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=+
set ts=4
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
call setline(1, ['        x - x - x, mu.nu,'])
vsplit
vertical resize 8
let g:r = []
call cursor(1, 6)
call feedkeys("A\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 9)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
set ts=8
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['        gamma	supercalifragilistic', '* theta;iota theta;iota'])
vsplit
vertical resize 16
let g:r = []
call cursor(1, 9)
call add(g:r, Where())
call cursor(2, 14)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 6)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=abcdef
set ts=3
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
call setline(1, ['1. ab	ab ab gamma mu.nu  '])
vsplit
vertical resize 7
let g:r = []
call cursor(1, 6)
call add(g:r, Where())
call cursor(1, 14)
call add(g:r, Where())
call cursor(1, 6)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ab
set ts=4
set cpo+=n
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['10: mu.nu	kappa/lambda -', '  2) gamma ab, beta, beta theta;iota'])
vsplit
vertical resize 16
let g:r = []
call cursor(1, 1)
call feedkeys("i\<Tab>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 14)
call add(g:r, Where())
call cursor(2, 1)
call feedkeys("i\<Tab>\<BS>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
set ts=4
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	- kappa/lambda, x alpha - beta'])
vsplit
vertical resize 4
let g:r = []
call cursor(1, 30)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 3)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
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
call setline(1, ['* x -', '', 'é 😀-é-日本語日本語 abcabc abcabc-abc ', '10: '])
vsplit
vertical resize 4
let g:r = []
call cursor(2, 99)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=abababababab
set ts=2
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  2) acbedcfb!cdfdcedbabdffbbebadffcdffec', '  alpha ab, beta x - theta;iota	'])
vsplit
vertical resize 6
let g:r = []
call cursor(1, 3)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 8)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 15)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=abababababab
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
call setline(1, ['	zeta,eta ', '* alpha	kappa/lambda zeta,eta'])
vsplit
vertical resize 6
let g:r = []
call cursor(2, 3)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(2, 15)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>
set ts=8
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	- '])
vsplit
vertical resize 4
let g:r = []
call cursor(1, 8)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 15)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>>>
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
call setline(1, ['	cfe', '  2) x  zeta,eta ', '日本語 ', '	ab beta, ab - alpha theta;iota -'])
vsplit
vertical resize 6
let g:r = []
call cursor(1, 99)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(2, 8)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ababababab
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
call setline(1, ['	gamma - ', '1. '])
vsplit
vertical resize 5
let g:r = []
call cursor(1, 1)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(2, 30)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(2, 3)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>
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
call setline(1, ['1. ', '* 😀 d 😀-abcé😀abc d-abc-abc éé ', 'zeta,eta	', '    '])
vsplit
vertical resize 6
let g:r = []
call cursor(1, 30)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 1)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(3, 99)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ababababab
set ts=8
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
call setline(1, ['	- cdaaaeacdbbd', '    theta;iota  ', '  ddbebddcacbafdcffecf acdadcbdfffccedacc!', '	-'])
vsplit
vertical resize 5
let g:r = []
call cursor(4, 15)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ababababab
set ts=8
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['    kappa/lambda	', '10: zeta,eta,', ''])
vsplit
vertical resize 5
let g:r = []
call cursor(2, 99)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 99)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>>>
set ts=2
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	- fafeffffddcffddadabfefcdececf!', '1.', '  日本語 éé 日本語 ', '  delta-epsilon '])
vsplit
vertical resize 6
let g:r = []
call cursor(1, 15)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(3, 1)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(2, 8)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>>>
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
call setline(1, ['	d 日本語 abc'])
vsplit
vertical resize 6
let g:r = []
call cursor(1, 30)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 99)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 99)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>>>
set ts=4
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
call setline(1, ['dfcceefcbfaebfecccfc', '  alpha -'])
vsplit
vertical resize 6
let g:r = []
call cursor(1, 30)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(2, 1)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(2, 99)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ababababab
set ts=2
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
call setline(1, ['    mu.nu, beta, supercalifragilistic, '])
vsplit
vertical resize 5
let g:r = []
call cursor(1, 1)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 3)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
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
call setline(1, ['1. ab  beta - '])
vsplit
vertical resize 4
let g:r = []
call cursor(1, 99)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 8)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>>
set ts=4
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['    d-日本語-日本語-abc 日本語-日本語-abcd', '	supercalifragilistic, mu.nu,', '	alpha zeta,eta - '])
vsplit
vertical resize 5
let g:r = []
call cursor(1, 1)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 30)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ababababab
set ts=4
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
call setline(1, ['        alpha - x  mu.nu - alpha	', ''])
vsplit
vertical resize 5
let g:r = []
call cursor(1, 15)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 1)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 15)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>>>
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
call setline(1, ['	zeta,eta ab, kappa/lambda	kappa/lambda, ', 'dbcacbdfbacddb', '	ab	ab	ab - ', '	theta;iota'])
vsplit
vertical resize 6
let g:r = []
call cursor(1, 3)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(2, 1)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
set ts=4
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['10: adbebcadcecdfdcfddbddbfa', 'cb!adabc ceacecaccbcdface', 'kappa/lambda'])
vsplit
vertical resize 4
let g:r = []
call cursor(1, 30)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(3, 1)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ababababab
set ts=8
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
call setline(1, ['	-', 'ab - beta - delta-epsilon, x -'])
vsplit
vertical resize 5
let g:r = []
call cursor(2, 99)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 99)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=abababababab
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
call setline(1, ['        delta-epsilon, ', '* d 😀 日本語-', '10:'])
vsplit
vertical resize 6
let g:r = []
call cursor(3, 8)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 99)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 15)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>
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
call setline(1, ['10: delta-epsilon - theta;iota'])
vsplit
vertical resize 5
let g:r = []
call cursor(1, 3)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 15)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 99)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>>>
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
call setline(1, ['* supercalifragilistic, ', 'zeta,eta	', '        abc', '10: éé-abc abc abc-d 日本語d d d '])
vsplit
vertical resize 6
let g:r = []
call cursor(1, 3)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>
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
call setline(1, ['* ab zeta,eta	', '    éd é abc-😀abc d-abc😀-abc d'])
vsplit
vertical resize 4
let g:r = []
call cursor(2, 8)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=abababab
set ts=2
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  2) mu.nu', 'mu.nu	', '1. ', '    é-éd-😀 é 😀éd😀 日本語-abc-日本語'])
vsplit
vertical resize 4
let g:r = []
call cursor(1, 30)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ababababab
set ts=4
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
call setline(1, ['10: gamma, zeta,eta supercalifragilistic	', 'ab beta - ', '  gamma, x - ', '    '])
vsplit
vertical resize 5
let g:r = []
call cursor(3, 3)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(2, 3)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=abababababab
set ts=2
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  d-日本語 d日本語 日本語-日本語😀 abc d abc ', '	-'])
vsplit
vertical resize 6
let g:r = []
call cursor(2, 3)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(2, 3)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=abababababab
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
call setline(1, ['        😀', '	- theta;iota	theta;iota	theta;iota', '10:'])
vsplit
vertical resize 6
let g:r = []
call cursor(1, 3)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(2, 15)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(2, 99)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>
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
call setline(1, ['  日本語 éd-😀-', '* supercalifragilistic	', '1. ab  gamma	'])
vsplit
vertical resize 6
let g:r = []
call cursor(2, 99)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 1)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>
set ts=2
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['    ', 'gamma	theta;iota, supercalifragilistic  ', '  2)', '1.'])
vsplit
vertical resize 4
let g:r = []
call cursor(2, 3)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 8)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>>>
set ts=4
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
call setline(1, ['é-abc-'])
vsplit
vertical resize 6
let g:r = []
call cursor(1, 1)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>
set ts=4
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
call setline(1, ['        ab	mu.nu zeta,eta, x,', 'delta-epsilon', '10:'])
vsplit
vertical resize 5
let g:r = []
call cursor(1, 15)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(3, 15)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(3, 8)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=abababab
set ts=8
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
call setline(1, ['  edfccbecebbabcdedbcaafaaddec!'])
vsplit
vertical resize 4
let g:r = []
call cursor(1, 30)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 1)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 30)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=abababab
set ts=2
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ab - supercalifragilistic - zeta,eta ', '        日本語-', '  2) theta;iota	'])
vsplit
vertical resize 4
let g:r = []
call cursor(3, 99)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>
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
call setline(1, ['  2) gamma delta-epsilon x zeta,eta -'])
vsplit
vertical resize 5
let g:r = []
call cursor(1, 30)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 1)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=abababababab
set ts=2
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
call setline(1, ['* gamma, alpha  ', '    beta supercalifragilistic	', '10: beta x,'])
vsplit
vertical resize 6
let g:r = []
call cursor(3, 99)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 99)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(3, 3)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>
set ts=4
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  2) ', '10: 😀 😀 é ', '	😀abc 日本語 '])
vsplit
vertical resize 6
let g:r = []
call cursor(2, 1)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(2, 15)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(2, 30)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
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
call setline(1, ['é日本語 dd-é '])
vsplit
vertical resize 4
let g:r = []
call cursor(1, 8)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 1)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>
set ts=2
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
call setline(1, ['', '	gamma mu.nu supercalifragilistic -', '* kappa/lambda,'])
vsplit
vertical resize 4
let g:r = []
call cursor(2, 3)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 30)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>>>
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
call setline(1, ['  2) ab  mu.nu	mu.nu, alpha  zeta,eta	'])
vsplit
vertical resize 6
let g:r = []
call cursor(1, 30)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 15)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 15)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>>>
set ts=8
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
call setline(1, ['  abc 日本語 d-日本語 abc-日本語éé 日本語-'])
vsplit
vertical resize 6
let g:r = []
call cursor(1, 8)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=abababab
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
call setline(1, ['theta;iota	gamma  delta-epsilon	'])
vsplit
vertical resize 4
let g:r = []
call cursor(1, 15)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 30)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 99)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
set ts=8
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta-epsilon zeta,eta delta-epsilon - ', '  x kappa/lambda  '])
vsplit
vertical resize 4
let g:r = []
call cursor(2, 8)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 99)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(2, 99)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>
set ts=4
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['1. gamma  beta  supercalifragilistic	', '    supercalifragilistic - delta-epsilon	'])
vsplit
vertical resize 4
let g:r = []
call cursor(2, 30)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(2, 30)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 1)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>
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
call setline(1, ['	- supercalifragilistic ab, x', '  é', '        日本語 日本語 😀d d 日本語-😀-d-é', 'mu.nu'])
vsplit
vertical resize 5
let g:r = []
call cursor(1, 15)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>>>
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
call setline(1, ['* supercalifragilistic kappa/lambda, ', 'ab  theta;iota', '    zeta,eta - x - delta-epsilon ', '10: '])
vsplit
vertical resize 6
let g:r = []
call cursor(1, 30)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=abababab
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
call setline(1, ['	-', 'x  ', 'adaaebeeaaced cfacfbfdfadcbaddbbabacecd ', '1. fdadf afabcd '])
vsplit
vertical resize 4
let g:r = []
call cursor(2, 8)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(3, 99)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 30)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=abababababab
set ts=4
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
call setline(1, ['10: ', '	- theta;iota ', '  aebabfff ccdfdebababaffbdfbbddedd!', '        theta;iota - '])
vsplit
vertical resize 6
let g:r = []
call cursor(1, 8)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>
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
call setline(1, ['日本語 😀é d d abc-😀 é-😀-éd-😀日本語-日本語', '* bedabedcfcdafeffdfaaca '])
vsplit
vertical resize 5
let g:r = []
call cursor(2, 8)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
set ts=4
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
call setline(1, ['	- ', '10: kappa/lambda', 'alpha theta;iota  zeta,eta	kappa/lambda	'])
vsplit
vertical resize 4
let g:r = []
call cursor(3, 30)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
set ts=2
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
call setline(1, ['ab - gamma alpha, kappa/lambda	', '    ', '	-', '	ab  beta - alpha - ab  delta-epsilon'])
vsplit
vertical resize 4
let g:r = []
call cursor(4, 8)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ababababab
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
call setline(1, ['    ab mu.nu, delta-epsilon zeta,eta,', '10: beta, mu.nu - zeta,eta - ab ', '* zeta,eta	', 'cefa!baebabafceaceefbcbbafcccedbdf!'])
vsplit
vertical resize 5
let g:r = []
call cursor(2, 30)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>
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
call setline(1, ['theta;iota, x  x - zeta,eta delta-epsilon', '1. d é-abc', '	- ab, x kappa/lambda  mu.nu  ', '	- '])
vsplit
vertical resize 5
let g:r = []
call cursor(2, 8)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>>
set ts=8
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
call setline(1, ['ab	', ''])
vsplit
vertical resize 5
let g:r = []
call cursor(1, 99)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 3)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>>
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
call setline(1, ['* mu.nu	gamma', '    ', '        zeta,eta zeta,eta - kappa/lambda,'])
vsplit
vertical resize 5
let g:r = []
call cursor(2, 99)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>>>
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
call setline(1, ['  x ab	supercalifragilistic', '  2) cddadefeeacca!ef!cffaa fffcbcabebcacebcca', ''])
vsplit
vertical resize 6
let g:r = []
call cursor(1, 8)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(3, 99)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=abababab
set ts=8
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['* d d😀 d abcabc 日本語 日本語 abc 日本語-'])
vsplit
vertical resize 4
let g:r = []
call cursor(1, 15)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>
set ts=4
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
call setline(1, ['  2) abcffbffecbfabaefdccdfffcdaace ', 'dbbfcdcbdfabbe!', '1.'])
vsplit
vertical resize 4
let g:r = []
call cursor(2, 1)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(2, 3)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(2, 15)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>>>
set ts=8
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['* accdcdcbeeeabcccabfccaebccbb', '	delta-epsilon'])
vsplit
vertical resize 6
let g:r = []
call cursor(2, 1)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(2, 15)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=abababababab
set ts=8
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['1. ', '1. 😀 日本語-é 日本語 😀d日本語-d d 日本語 😀 ', 'beta  supercalifragilistic	x delta-epsilon', 'supercalifragilistic'])
vsplit
vertical resize 6
let g:r = []
call cursor(2, 30)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(2, 99)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>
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
call setline(1, ['1. ffdacdaaaffbccdccfcadddecaded', '	theta;iota', '1. é日本語 😀-'])
vsplit
vertical resize 6
let g:r = []
call cursor(2, 1)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(2, 1)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(3, 8)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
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
call setline(1, ['  2) delta-epsilon -'])
vsplit
vertical resize 4
let g:r = []
call cursor(1, 99)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 3)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 30)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>
set ts=2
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
call setline(1, ['	zeta,eta	', '* 日本語 ', '10: mu.nu '])
vsplit
vertical resize 5
let g:r = []
call cursor(1, 3)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 99)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 1)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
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
call setline(1, ['* kappa/lambda - ', '* delta-epsilon,'])
vsplit
vertical resize 4
let g:r = []
call cursor(1, 3)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 3)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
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
call setline(1, ['alpha, ', 'fdbdebaecfceead!bafdccedfedbddbfbacbfdecfefba '])
vsplit
vertical resize 4
let g:r = []
call cursor(1, 8)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(2, 30)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>
set ts=2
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
call setline(1, ['1. ', '  baeecccefbddbcbbceafcfe!'])
vsplit
vertical resize 4
let g:r = []
call cursor(1, 30)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 99)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>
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
call setline(1, ['* gamma', '* delta-epsilon - ', 'acaddfabafffbcfccfcfdaeabcadf '])
vsplit
vertical resize 4
let g:r = []
call cursor(2, 15)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>
set ts=4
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
call setline(1, ['	gamma - mu.nu - alpha x alpha '])
vsplit
vertical resize 5
let g:r = []
call cursor(1, 15)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 3)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 99)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>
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
call setline(1, ['  ab - gamma ', '	gamma	', '* d-日本語 éd d-日本語 d 日本語 d é-日本語-', 'x  '])
vsplit
vertical resize 6
let g:r = []
call cursor(2, 8)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 99)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
set ts=8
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
call setline(1, ['        mu.nu, ', '  2) aa fedba!cdbeceeffddfeffbbdfffbaabaebb', 'supercalifragilistic', '    beta -'])
vsplit
vertical resize 4
let g:r = []
call cursor(2, 15)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(3, 1)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(4, 99)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>>>
set ts=8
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
call setline(1, ['* x - ', '10: mu.nu  zeta,eta delta-epsilon	', '	zeta,eta	', '* edbaacfeaedcbddbbeace '])
vsplit
vertical resize 6
let g:r = []
call cursor(1, 3)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 3)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ababababab
set ts=8
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zeta,eta', '1.', '	- theta;iota, ', '10: gamma - theta;iota delta-epsilon'])
vsplit
vertical resize 5
let g:r = []
call cursor(1, 8)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(3, 8)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(2, 30)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>>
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
call setline(1, ['10: acdbcfaffbaacddbecffbc acdddafcccbadcebdf', '  2)', '    ', '  kappa/lambda, alpha supercalifragilistic,'])
vsplit
vertical resize 5
let g:r = []
call cursor(1, 30)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(4, 30)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(3, 3)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=abababababab
set ts=4
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['* bccaffbcbadeccffebfe!', '1. afdcbbeecbadbeeef!efa bccefcaaeefceb ', '10: mu.nu  ', '	delta-epsilon - zeta,eta alpha  '])
vsplit
vertical resize 6
let g:r = []
call cursor(1, 15)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(2, 8)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 15)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>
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
call setline(1, ['10: x beta	', '        eccdfdfa bcfcaeaffecfadb!', '  delta-epsilon	', '    '])
vsplit
vertical resize 5
let g:r = []
call cursor(1, 15)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(4, 1)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(4, 1)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>
set ts=4
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['    ', 'supercalifragilistic	beta x gamma -'])
vsplit
vertical resize 4
let g:r = []
call cursor(1, 8)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 1)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 99)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>>>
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
call setline(1, ['10: delta-epsilon delta-epsilon -', '  2)'])
vsplit
vertical resize 6
let g:r = []
call cursor(2, 8)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(2, 1)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 30)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=abababababab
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
call setline(1, ['1. alpha - ', '  2) abc abc ', '1. ', 'ab, x  theta;iota beta	theta;iota	'])
vsplit
vertical resize 6
let g:r = []
call cursor(3, 30)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>>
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
call setline(1, ['	alpha - ', '	bcabcbbbfccecdaefbacef '])
vsplit
vertical resize 5
let g:r = []
call cursor(2, 8)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(2, 99)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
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
call setline(1, ['10: ', '1. delta-epsilon  ', '10: zeta,eta - supercalifragilistic -', '	mu.nu, ab	gamma - gamma, delta-epsilon, '])
vsplit
vertical resize 4
let g:r = []
call cursor(1, 30)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(2, 15)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>
set ts=2
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	- 日本語 é-é-😀d éabc é 😀-😀 abc日本語-'])
vsplit
vertical resize 6
let g:r = []
call cursor(1, 8)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 8)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 30)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=abababab
set ts=4
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma - gamma  theta;iota	delta-epsilon - ', '	-', '  alpha	', '* bdaedacaedfbaaebdeaca'])
vsplit
vertical resize 4
let g:r = []
call cursor(2, 1)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(3, 15)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(2, 3)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=abababababab
set ts=8
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['    ', '    d é 😀é', '	fcbb cbffacfeebeceafdb'])
vsplit
vertical resize 6
let g:r = []
call cursor(3, 30)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(3, 8)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 3)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>>>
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
call setline(1, ['* ab	gamma ab - supercalifragilistic', '  2) x mu.nu -', 'ab	beta beta, delta-epsilon ab  '])
vsplit
vertical resize 6
let g:r = []
call cursor(2, 8)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
set ts=4
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zeta,eta beta '])
vsplit
vertical resize 4
let g:r = []
call cursor(1, 30)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 99)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 99)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ababababab
set ts=2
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
call setline(1, ['  alpha', 'delta-epsilon ab	beta mu.nu	alpha	'])
vsplit
vertical resize 5
let g:r = []
call cursor(1, 1)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(2, 99)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(2, 30)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ababababab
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
call setline(1, ['1.', '日本語 日本語-d'])
vsplit
vertical resize 5
let g:r = []
call cursor(1, 3)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 3)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>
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
call setline(1, ['  2)'])
vsplit
vertical resize 4
let g:r = []
call cursor(1, 15)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>
set ts=2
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
call setline(1, ['', 'bfaafdba dfffccffefbdecbfedee ', '	- bf!cfbcaafdeeeacac'])
vsplit
vertical resize 5
let g:r = []
call cursor(2, 99)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(3, 8)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(3, 30)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=abababab
set ts=4
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['10: x zeta,eta beta theta;iota', 'ab', '* theta;iota'])
vsplit
vertical resize 4
let g:r = []
call cursor(2, 30)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(3, 8)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 1)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>
set ts=4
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
call setline(1, ['	é d abc😀é-é-abc-😀 日本語-é abc 😀 ', '    gamma	mu.nu, beta - zeta,eta ', 'supercalifragilistic	', '    theta;iota,'])
vsplit
vertical resize 4
let g:r = []
call cursor(2, 99)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=abababababab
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
call setline(1, ['	😀 😀d 😀abc-', 'é😀 '])
vsplit
vertical resize 6
let g:r = []
call cursor(2, 15)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(2, 99)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>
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
call setline(1, ['10: '])
vsplit
vertical resize 4
let g:r = []
call cursor(1, 8)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 1)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 8)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=abababab
set ts=8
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
call setline(1, ['  2) delta-epsilon ', '* kappa/lambda', '  日本語 日本語-'])
vsplit
vertical resize 4
let g:r = []
call cursor(1, 15)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(3, 30)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ababababab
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
call setline(1, ['1. theta;iota  ', '        beta', '	-'])
vsplit
vertical resize 5
let g:r = []
call cursor(1, 8)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 1)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(2, 3)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>>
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
call setline(1, ['1. 日本語-😀 日本語 abc 😀😀 d日本語abc-abc-'])
vsplit
vertical resize 5
let g:r = []
call cursor(1, 3)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>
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
call setline(1, ['	abc', '	theta;iota  mu.nu, zeta,eta theta;iota ', '* 😀-😀😀-é😀 '])
vsplit
vertical resize 4
let g:r = []
call cursor(2, 8)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(2, 15)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>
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
call setline(1, ['1. ab kappa/lambda - delta-epsilon - '])
vsplit
vertical resize 6
let g:r = []
call cursor(1, 3)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 1)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=abababab
set ts=8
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
call setline(1, ['	ccacecbddadbabee'])
vsplit
vertical resize 4
let g:r = []
call cursor(1, 30)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 1)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 3)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=abababab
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
call setline(1, ['* ebbecefecfbeffdcade!', 'beta, zeta,eta ', '10: fbdafacfcbcbddeeffcafd badedcbccbffaf!'])
vsplit
vertical resize 4
let g:r = []
call cursor(2, 3)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(2, 8)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>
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
call setline(1, ['cebcbfcafbbbbcebbfdecbabbcaac', '	d d-😀 é 😀abc-d日本語-d 日本語 abc😀 ', '        mu.nu - '])
vsplit
vertical resize 4
let g:r = []
call cursor(2, 1)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>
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
call setline(1, ['10: dbbadbdfffedeebcbbddeebaceebb ', '1. ab, alpha gamma zeta,eta mu.nu -'])
vsplit
vertical resize 5
let g:r = []
call cursor(2, 30)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>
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
call setline(1, ['        ab ', '        theta;iota'])
vsplit
vertical resize 5
let g:r = []
call cursor(2, 15)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ababababab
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
call setline(1, ['1. alpha - mu.nu	mu.nu beta  kappa/lambda,', 'abc é abc 日本語 abc日本語dé-abc d-abc', '  d abc 日本語'])
vsplit
vertical resize 5
let g:r = []
call cursor(2, 8)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(3, 3)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 8)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>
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
call setline(1, ['1.', 'gamma,', ''])
vsplit
vertical resize 6
let g:r = []
call cursor(3, 15)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 99)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=abababababab
set ts=4
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['        ab  kappa/lambda alpha -', '  2)', '	- beta	x delta-epsilon theta;iota, '])
vsplit
vertical resize 6
let g:r = []
call cursor(3, 1)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=abababab
set ts=8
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
call setline(1, ['        ', '', '        '])
vsplit
vertical resize 4
let g:r = []
call cursor(1, 8)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>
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
call setline(1, ['1. gamma delta-epsilon '])
vsplit
vertical resize 5
let g:r = []
call cursor(1, 1)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=abababab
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
call setline(1, ['1. delta-epsilon,', '* beta', 'supercalifragilistic	'])
vsplit
vertical resize 4
let g:r = []
call cursor(3, 8)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>
set ts=4
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['1. mu.nu  alpha mu.nu ab - gamma ', '  2) theta;iota ', '1. ', '  😀-'])
vsplit
vertical resize 6
let g:r = []
call cursor(2, 8)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(4, 30)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(3, 15)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>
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
call setline(1, ['        fdfcefabdcbfbeebaf dadddfedfecfcafdeddbefbedc!', '	- alpha alpha, zeta,eta theta;iota	', '    ', '10:'])
vsplit
vertical resize 6
let g:r = []
call cursor(4, 30)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(3, 8)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>
set ts=8
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha ', '1. ', 'delta-epsilon	', 'gamma x delta-epsilon,'])
vsplit
vertical resize 5
let g:r = []
call cursor(3, 30)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 3)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(2, 99)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>>>
set ts=2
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
call setline(1, ['	- fcaaedeaecebebdbcdf feddaeef', '* gamma gamma -', 'ab'])
vsplit
vertical resize 6
let g:r = []
call cursor(1, 3)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(2, 3)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(2, 8)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>
set ts=8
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
call setline(1, ['  2)', '  mu.nu - theta;iota gamma  mu.nu - '])
vsplit
vertical resize 4
let g:r = []
call cursor(2, 3)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 3)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(2, 3)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>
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
call setline(1, ['* bcddaeedaabbfda!dbafdecddaafab ', '* gamma alpha	'])
vsplit
vertical resize 5
let g:r = []
call cursor(2, 15)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(2, 3)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 8)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>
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
call setline(1, ['    日本語 😀é 😀😀-😀-d-abc-é é éd abc', '  2) '])
vsplit
vertical resize 5
let g:r = []
call cursor(2, 99)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(2, 99)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=abababab
set ts=8
set et
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['        delta-epsilon, delta-epsilon	', '	-'])
vsplit
vertical resize 4
let g:r = []
call cursor(1, 15)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>>>>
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
call setline(1, ['  beta', '    alpha	x	supercalifragilistic	', '        alpha'])
vsplit
vertical resize 5
let g:r = []
call cursor(3, 3)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ababababab
set ts=4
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
call setline(1, ['        ', '1. theta;iota', '    gamma  alpha	theta;iota	beta -'])
vsplit
vertical resize 5
let g:r = []
call cursor(1, 8)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(3, 15)
call add(g:r, [Where(), winsaveview().skipcol])
call cursor(1, 8)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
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
call setline(1, ['    日本語 d😀-abcé-😀 é 😀 日本語😀 é d-', 'caeebedbabbbafdbfb acbfdaecbbaafbad!', '10: abc-😀 '])
vsplit
vertical resize 4
let g:r = []
call cursor(3, 99)
call add(g:r, [Where(), winsaveview().skipcol])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1
let &flp = '^\s*\a\+:\s*'
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['(2)         delta-epsilon alpha	beta kappa/lambda alpha zeta,eta, ab x, mu.nu theta;iota	zeta,eta mu.nu', '(2) 	- cd fbfffceaeadabfeadccdffedcc eecdfca!e ccbedecbcfaaf dbafbadcbdfeada'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 60)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:3
let &flp = '^\s*\%(-\|\d\+\.\)\s\+'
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
call setline(1, ['-     abc-é abc 😀 d 😀-é-😀日本語 😀 😀-日本語 d 日本語 abcabc-é-dé 😀é dd é-', '12.         afefc cdabdbcdbaafeadcad adbbdbcdc!dfcecabeaecb edfcccbcfdceaadaedbca!'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 60)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(2, 20)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:2,shift:1
let &flp = '^\s*[A-Z][.)]\s'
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
call setline(1, ['B.     mu.nu  alpha gamma zeta,eta  theta;iota - x  theta;iota', '(2)   2) 日本語 d😀 😀 d 日本語é😀 é abc😀 abc日本語 日本語 abc abcabc 日本語日本語é é'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(1, 60)
call add(g:r, Where())
call cursor(1, 60)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1,shift:2
let &flp = '^\s*\(\d\+\|[a-z]\)[.)]\s*'
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-     😀 d-日本語 é é-d 😀 abc😀 日本語日本語 abc abc 日本語 日本語é-é-日本語-dabc-😀 é d d é😀-d 😀 😀 abc dabc abcé 日本語 abcé ', 'B.         😀 😀-😀 abcd éabc 😀-d 日本語-'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1,shift:2
let &flp = '^\s*\d\+[\]:.)}\t ]\s*'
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
call setline(1, ['7.8         eefffabceeebec acb eebddebefbadddc adfebceebededaaadcaaeedfadc ', '- 	- ffdfaddcdafb eabffacdfdfdaccfb'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
call cursor(2, 60)
call add(g:r, Where())
call cursor(2, 20)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1,shift:2
let &flp = '^\s*\*\s*'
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
call setline(1, ['B.   cadfdbafaecfefbbfabfadefeca acaf!baebfd afcbacbd cfdcbfdaaeceecacbfeff eadcdffedbaddabacbaccfcbb dab!', 'B. 10: 日本語 日本語abc 😀 日本語-abc 日本語 d😀 abcd-abc-é d-😀 d 😀abc 日本語 d abc 😀-日本語 é é abc日本語-😀-d-abc édd d d dd-'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 60)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:4,min:5
let &flp = ''
set sbr=NONE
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
call setline(1, ['- 	- supercalifragilistic, supercalifragilistic -'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 60)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:3
let &flp = ''
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['7.8 	efcfcecbbfbacbdfcc cbeffee dccefacfeabfedfffdebdcdda eacaceabdcffffbaeebffee!', 'B.   2) supercalifragilistic	beta alpha alpha, ab	x delta-epsilon  mu.nu  mu.nu  delta-epsilon  alpha - ', '  3)     zeta,eta supercalifragilistic alpha, alpha - theta;iota  kappa/lambda supercalifragilistic  kappa/lambda, '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 60)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1,shift:2
let &flp = '\d\+'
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
call setline(1, ['12. 😀 abc 😀-dé 日本語-abcabc d-é-d 😀 😀 😀 é 😀日本語 abc-é😀 😀 abcé-d 日本語 日本語abc é😀-😀 éabc-日本語abc abc日本語 é éé日本語d '])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:2,shift:1
let &flp = '[0-9]\+)'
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
call setline(1, ['1. 1. decbadfadbfaddbbcefeeefabfcf dbcae fddbfedbfdddfacfedfdeef!'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 60)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1,sbr
let &flp = '^\s*\d\+[\]:.)}\t ]\s*'
set sbr=NONE
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['a) 1. dcaeebbeecaffedbbbfdeddcedda eaeddfeebf bccffafbfadeefadaddcedefeeacf cdbabbfbcfccdceaabefa ceebdaafaebcafdaadfcaacfbaccbb', 'B.     é d abcd-d 😀éd 😀😀日本語-d 😀 abc-é-😀 abc é-éd abc 😀abc abc d-日本語 ddabc-日本語 é-日本語-é-d abc 😀 d-abc-abc', '7.8 * gamma theta;iota mu.nu x alpha supercalifragilistic - gamma,'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 60)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:4,min:5
let &flp = '^\s*[-*+]\s\+'
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['(2)     supercalifragilistic, gamma -', '*   2) 😀-d d dé é日本語 éabc ééabc d d d日本語-日本語 日本語 d日本語é 日本語-abc', '5     affdbeec ceefddabbdb cafcfffebddcadcce '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(2, 20)
call add(g:r, Where())
call cursor(3, 20)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1
let &flp = '^\s*\(\d\+\|[a-z]\)[.)]\s*'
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
call setline(1, ['  3)   2) abdbcfeaedafdeccfdecefdad!efafdfaaeefdaefaabff faabcebcbcf cdeffafeeabebfbeb!afedabbdfbdbaabbceefdcbaecdbbd', '  -   2) mu.nu	gamma	delta-epsilon  supercalifragilistic	theta;iota delta-epsilon delta-epsilon beta mu.nu'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(2, 20)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1
let &flp = ''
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
call setline(1, ['12. theta;iota zeta,eta kappa/lambda beta gamma gamma x  mu.nu  ', '-         zeta,eta - gamma supercalifragilistic	x  zeta,eta ab x  ab, kappa/lambda	zeta,eta  beta - mu.nu - '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 60)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1,sbr
let &flp = '^\s*\(\d\+\|[a-z]\)[.)]\s*'
set sbr=NONE
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['1.     mu.nu x ab - supercalifragilistic  delta-epsilon, ab	beta	', '- 	- dcbdcbeeadcbeaddeefeccedfacf ', '  -     x - alpha delta-epsilon - kappa/lambda	kappa/lambda  delta-epsilon	alpha	theta;iota	kappa/lambda '])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(3, 60)
call add(g:r, Where())
call cursor(1, 60)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1
let &flp = ''
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	4: 	- zeta,eta gamma, x gamma - gamma x supercalifragilistic, theta;iota  '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 40)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1
let &flp = '\d\+'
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
call setline(1, ['1. 10: cbceaccdfedfebfdf b dfbfddcecdcc!abbceaceacefabfdcfafaeeccbcded!'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 60)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:2,shift:1
let &flp = '[0-9]\+)'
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
call setline(1, ['x:   alpha ab alpha	kappa/lambda, ', '1. cbcaedcfdccf dbbaddebfaedcbfeebfafaafed!cdcaebacdffdbfbfddeef!addebabbffaaa babbedfbcffeaef bbbfabfa!'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1,sbr
let &flp = '^\s*[-*+]\s\+'
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x: 日本語日本語 abc 日本語😀 日本語-d-d é-😀 é', '(2) * x theta;iota beta - supercalifragilistic  ab supercalifragilistic,', 'B. * d😀 😀-😀😀 abc é-d 日本語 😀-日本語 é'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:2,shift:1
let &flp = '[0-9]\+)'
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
call setline(1, ['(2) 1. bbcafeefcaee dd bcdfedfeccfdadcb!', 'B.         cccfacfce abfefbfd adfdfbdc abbcdc bcdaedfefdcefbcecda debcdbcffffffaadcdbd aaebde dcbeccffcdecaefaee '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 60)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:3
let &flp = '^\d\{1,2}\.\s'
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
call setline(1, ['1. 	gamma	ab  supercalifragilistic	mu.nu, mu.nu supercalifragilistic ', '(2)   x alpha - delta-epsilon, supercalifragilistic, theta;iota'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1,sbr
let &flp = '^\d\{1,2}\.\s'
set sbr=NONE
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['a) 10: gamma - zeta,eta  beta, zeta,eta '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1,sbr
let &flp = '\d\+'
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['5 * x	x, alpha mu.nu, gamma	alpha alpha - zeta,eta zeta,eta, supercalifragilistic, gamma zeta,eta gamma  ', 'a)   2) 日本語é 日本語 é abc-d-日本語 d 日本語 abc é-abc-d dd é 😀 😀 😀 日本語 😀-'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(2, 40)
call add(g:r, Where())
call cursor(2, 20)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:3
let &flp = '^\s*[-*+]\s\+'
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
call setline(1, ['a) 	mu.nu  ab supercalifragilistic theta;iota	theta;iota, delta-epsilon	', '	4: 	beta supercalifragilistic  mu.nu  beta alpha  alpha, mu.nu gamma alpha - gamma theta;iota  supercalifragilistic  ', '  3)   alpha	mu.nu theta;iota - gamma	x - alpha	delta-epsilon	alpha	'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1
let &flp = '^\d\{1,2}\.\s'
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['* 	- ccdcaeaeedebbacecddee!baaddacbeebcadd!'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1,sbr
let &flp = '[0-9]\+)'
set sbr=>>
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
call setline(1, ['12. gamma, alpha, mu.nu, delta-epsilon	', '(2) beta  mu.nu	ab zeta,eta mu.nu,'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 40)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:2,shift:1
let &flp = ''
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  3) 	delta-epsilon	beta - supercalifragilistic  '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:4,min:5
let &flp = '[0-9]\+)'
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['1.     abdafbbfbefdadb eecdacfcdcefdfbcfcfedaabeeb!'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 60)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:4,min:5
let &flp = '[0-9]\+)'
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['1.   dabc abcd 😀 😀d éé 日本語日本語 d 😀 ', '  -   2) dacdcbfbdefcfdefcdbc ebfeaddafcfefe ffbeaabceaafefbaabddabbacfacaf dcda cdacdebaeafcfacabcabaefcbcf!'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(2, 40)
call add(g:r, Where())
call cursor(2, 60)
call add(g:r, Where())
call cursor(2, 20)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:2,shift:1
let &flp = '^\s*\*\s*'
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  - 10: alpha, ab mu.nu beta  theta;iota  alpha, x	delta-epsilon', '  - 1. mu.nu - x  supercalifragilistic	'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 60)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:3
let &flp = '^\s*\(\d\+\|[a-z]\)[.)]\s*'
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	4: 10: abbbabedccdefcddfdeaedb febffeedfdcea efbfffc!dadbebeddfadbeedcaff!', 'a)     alpha	kappa/lambda ab delta-epsilon - supercalifragilistic	supercalifragilistic delta-epsilon	kappa/lambda - '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 60)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1,shift:2
let &flp = '^\s*\d\+[\]:.)}\t ]\s*'
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['a) 1. fcfabedbabdeefedbbdaee!befbecdcebfabe eaffbeceffabbbca!fbdbfaddfbaebfdebfca eeffaeaefedeadbfbafeebdefaeef!', '  3) 1. delta-epsilon - ab x	zeta,eta - delta-epsilon gamma zeta,eta, x  zeta,eta delta-epsilon ab supercalifragilistic	'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 40)
call add(g:r, Where())
call cursor(2, 20)
call add(g:r, Where())
call cursor(2, 60)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1,sbr
let &flp = '^\s*\*\s*'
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
call setline(1, ['1. 	日本語 d d 日本語 é abc😀-é 日本語abc-日本語-é 😀-😀é-😀abc😀-😀-😀-abc😀-éd abc abc d abc-日本語 😀 é-abc 😀abcabc é-😀-abc日本語 ', '7.8 	- zeta,eta - mu.nu gamma ab supercalifragilistic	zeta,eta theta;iota - mu.nu, x, supercalifragilistic - ', '1.   gamma  beta  zeta,eta - supercalifragilistic	'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
call cursor(3, 20)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:4,min:5
let &flp = '^\s*\%(-\|\d\+\.\)\s\+'
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	4: 1. x	alpha	theta;iota  gamma supercalifragilistic - '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:2,shift:1
let &flp = ''
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['* 	- 日本語 é-d-abc abc abc d日本語-😀 abc 😀-abc日本語 abc d 😀日本語 😀 日本語d 日本語é-d éabc 日本語abc日本語é-é 😀 😀日本語 abc-é 😀', '(2) 10: x beta mu.nu  mu.nu	mu.nu, supercalifragilistic  ab	delta-epsilon kappa/lambda, ab x gamma mu.nu,', '* 10: abcabc abc 日本語日本語-abc d 😀abc'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
call cursor(2, 60)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1,sbr
let &flp = '^\s*\%(-\|\d\+\.\)\s\+'
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['* bececdffadacbfb!cdcacedbffeaefed ', '7.8 	- dfbaeddfecfebbde dbccad fbeabfbecbbfeafcdadbbcccdfd ffffeeeeffae!dcbabcddcddecfdafedeafedb acdffebcdebacabebba!', 'a) 	d 日本語 日本語abc d d-d 😀-éabcé 日本語abc😀😀-😀-😀 é é日本語 d 日本語d-😀 abc é-日本語 😀 dabc 日本語😀 😀日本語 é-d 日本語-日本語-日本語 '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1,shift:2
let &flp = '^\s*\(\d\+\|[a-z]\)[.)]\s*'
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	4:         delta-epsilon	zeta,eta kappa/lambda, mu.nu  delta-epsilon	'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
call cursor(1, 60)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1
let &flp = '\d\+'
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-     d abc-日本語abc 😀-abcéabc 日本語😀 😀d 日本語 d😀 日本語-😀 abc😀abcé abc', '7.8 	😀-abc 😀 é-é 日本語日本語 abc abc 😀 ', '  -   x	alpha, beta mu.nu  gamma - x  theta;iota kappa/lambda  ab kappa/lambda - kappa/lambda zeta,eta, '])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(3, 60)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:4,min:5
let &flp = '^\s*\d\+[\]:.)}\t ]\s*'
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
call setline(1, ['x: 	kappa/lambda	x, kappa/lambda  alpha ab - supercalifragilistic -'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 60)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:4,min:5
let &flp = '^\d\{1,2}\.\s'
set sbr=>>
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
call setline(1, ['- * kappa/lambda ab, theta;iota - zeta,eta - alpha zeta,eta theta;iota,', '* 	gamma, delta-epsilon, gamma delta-epsilon,'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 60)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(2, 20)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:2,shift:1
let &flp = '^\s*[-*+]\s\+'
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	4:   zeta,eta  theta;iota	delta-epsilon theta;iota  mu.nu x  alpha - mu.nu	gamma x  beta  supercalifragilistic', '12.   x alpha, mu.nu  mu.nu kappa/lambda alpha gamma	beta	kappa/lambda', 'x:   delta-epsilon	alpha - beta	gamma	'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 40)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:4,min:5
let &flp = '^\s*[A-Z][.)]\s'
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
call setline(1, ['- 	- abc-é é 😀 d édé 😀d-éé abc 😀 ', '	4: * x - kappa/lambda	gamma  ab  '])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 40)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1,shift:2
let &flp = '^\s*\a\+:\s*'
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['* beta - delta-epsilon, supercalifragilistic  zeta,eta, x supercalifragilistic - beta, gamma  zeta,eta '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1
let &flp = '^\s*[A-Z][.)]\s'
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x: 	kappa/lambda	alpha	theta;iota - gamma - theta;iota ab alpha	beta - zeta,eta theta;iota - supercalifragilistic', '*   alpha - mu.nu, supercalifragilistic	x  ab - beta	kappa/lambda x - delta-epsilon supercalifragilistic  ', '- kappa/lambda ab, x	mu.nu - beta, '])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:3
let &flp = '^\s*\*\s*'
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
call setline(1, ['(2) 	alpha	supercalifragilistic, x - ab mu.nu	zeta,eta  zeta,eta delta-epsilon	theta;iota, ab  gamma mu.nu', '5 * mu.nu, alpha - kappa/lambda,'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(2, 40)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1,shift:2
let &flp = '^\s*\%(-\|\d\+\.\)\s\+'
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
call setline(1, ['5     beta mu.nu  supercalifragilistic, mu.nu x	alpha  theta;iota theta;iota mu.nu  gamma delta-epsilon '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 40)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1,shift:2
let &flp = '\d\+'
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['B.   日本語-😀-d-abc 日本語é😀d 日本語 日本語 abc-abcd abc 😀日本語 日本語-d abc-😀 日本語-😀-日本語é-é abc-日本語 abc-😀 abcabc日本語 日本語'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1,shift:2
let &flp = '^\d\{1,2}\.\s'
set sbr=>>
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
call setline(1, ['7.8 	beta	gamma - delta-epsilon - ab  alpha	kappa/lambda	supercalifragilistic, alpha x, ab - alpha	beta'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 40)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1,shift:2
let &flp = '^\s*\%(-\|\d\+\.\)\s\+'
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['5 10: supercalifragilistic	ab - ', 'a)   2) ab	theta;iota, delta-epsilon, ', '  3)   kappa/lambda zeta,eta - zeta,eta alpha - kappa/lambda x x, supercalifragilistic, ab x  beta, zeta,eta '])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where())
call cursor(3, 40)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1,shift:2
let &flp = '^\s*\*\s*'
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['7.8     mu.nu  theta;iota  gamma gamma  ab  delta-epsilon	kappa/lambda	', '1. 	- eacebeefadecebcaaff be fc dffedfbbddeeecdbeeffadebbdcef cedabfacbeabbbbea '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1,shift:2
let &flp = ''
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['a)   2) bcfdbeeabfccdbdbfafffed c ', '(2) mu.nu mu.nu  theta;iota  kappa/lambda, theta;iota kappa/lambda, x delta-epsilon - zeta,eta	mu.nu gamma, ', 'B.   zeta,eta, theta;iota	alpha, beta  gamma - alpha zeta,eta ab - supercalifragilistic  mu.nu	kappa/lambda'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 40)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:2,shift:1
let &flp = '\d\+'
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['5 gamma, theta;iota	supercalifragilistic ', '  - theta;iota x supercalifragilistic  theta;iota zeta,eta - kappa/lambda  ', '  3) 	- delta-epsilon - kappa/lambda'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1
let &flp = '^\d\{1,2}\.\s'
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['B.         gamma, kappa/lambda  x - gamma x delta-epsilon gamma theta;iota	beta theta;iota  gamma - ab, '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 60)
call add(g:r, Where())
call cursor(1, 60)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1,shift:2
let &flp = '^\s*\(\d\+\|[a-z]\)[.)]\s*'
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
call setline(1, ['1. efcbffadafeaadeceeebd bccaadda!', 'x: dfeaac!cecafffedddbbadddababdaabdef!', '12. 10: 日本語é 😀 日本語 é-日本語 abc-日本語 é-日本語 日本語-d-😀d-😀 é 😀-d 日本語dd 日本語-'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(3, 40)
call add(g:r, Where())
call cursor(1, 60)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:2,shift:1
let &flp = '\d\+'
set sbr=NONE
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['B.   2) ab x gamma, mu.nu theta;iota - kappa/lambda gamma  mu.nu beta - theta;iota, zeta,eta	gamma - ab', '5   2) gamma  delta-epsilon delta-epsilon,', 'x: * abc-日本語 abc 😀-abc日本語 😀 é dd😀-'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(1, 60)
call add(g:r, Where())
call cursor(3, 20)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:2,shift:1
let &flp = '[0-9]\+)'
set sbr=NONE
set ts=4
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
call setline(1, ['* 	kappa/lambda mu.nu - gamma, x theta;iota, theta;iota, beta	', 'x: 10: feadcebeebccbcadfcbdefdcade!fceebbeffaccfaadbeccbe!ac eddfcfbcbcf!', '- 10: abc éd-abc d-é-😀 abc abcd'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where())
call cursor(2, 20)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1,shift:2
let &flp = '^\s*\%(-\|\d\+\.\)\s\+'
set ts=2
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
call setline(1, ['  3) * kappa/lambda, gamma - zeta,eta -', '*         alpha gamma - mu.nu	supercalifragilistic - ', '  - 10: abc 😀-日本語 é 日本語 d 日本語-é 😀-abc d 😀-d😀 日本語é abc-abc é-日本語abcd 日本語-é-é😀-😀-日本語 日本語 d 😀日本語 😀 abc-d 😀 '])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where())
call cursor(1, 60)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:4,min:5
let &flp = '^\d\{1,2}\.\s'
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['*         theta;iota supercalifragilistic, x gamma	zeta,eta -'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 40)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1,sbr
let &flp = '^\s*\a\+:\s*'
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['1.         x - theta;iota alpha supercalifragilistic	', '  - 	mu.nu theta;iota, delta-epsilon beta, kappa/lambda - mu.nu  zeta,eta - kappa/lambda  delta-epsilon, '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 60)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:3
let &flp = '^\s*\%(-\|\d\+\.\)\s\+'
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['*         kappa/lambda, x mu.nu -', '  -         cafcbdadfbaaca edbddeeafcdacdefffdcdcecbf fcba fcefcadbeffcddbecfbbcbbae dedbf ceebdedefacdabeaab!'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(2, 40)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:2,shift:1
let &flp = '[0-9]\+)'
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['B. 1. defcbcebbdfebbeffb bfcdcde!ffceeacaebaaaabdca aafbbdeaacdebaeacaafeebea ', '5 zeta,eta	ab	beta - zeta,eta	kappa/lambda  delta-epsilon - gamma, ', 'x: delta-epsilon	gamma  alpha	beta delta-epsilon ab  alpha	zeta,eta	kappa/lambda - mu.nu, gamma	zeta,eta,'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:3
let &flp = '[0-9]\+)'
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
call setline(1, ['	4: 10: theta;iota alpha kappa/lambda', '* 	ab - beta, beta  zeta,eta	zeta,eta - beta, theta;iota zeta,eta'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 60)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1,shift:2
let &flp = '^\s*\(\d\+\|[a-z]\)[.)]\s*'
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
call setline(1, ['  - 10: kappa/lambda theta;iota, gamma, x supercalifragilistic	delta-epsilon'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 60)
call add(g:r, Where())
call cursor(1, 60)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:3
let &flp = '^\s*\(\d\+\|[a-z]\)[.)]\s*'
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['a) alpha theta;iota ab  delta-epsilon - ab - zeta,eta gamma	x gamma', '  - * ab - beta	alpha, theta;iota	theta;iota, delta-epsilon  gamma,'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:4,min:5
let &flp = '^\s*\*\s*'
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
call setline(1, ['B.     😀-d d-abc é-d-éabc 日本語-abc-abc-d日本語日本語 é abc d 日本語 abc 日本語 ', '(2) supercalifragilistic zeta,eta	beta  beta  theta;iota	mu.nu  '])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 60)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:3
let &flp = '^\d\{1,2}\.\s'
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['B. 	cdedddfcacae ecc daafdefbbdfefbcdfdecfcddcaafb afabcaeeddfedadbfbcdddaaf ebaee bfdcfbdffbaebbfcea!c ', '  - 1. fbfedfbfecdbabfbaeedfecbf!dfbdbc ffcd daffaaaaff!cbaaa c', '12. 10: delta-epsilon  ab zeta,eta '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 60)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:4,min:5
let &flp = '[0-9]\+)'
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
call setline(1, ['- 	zeta,eta - gamma	kappa/lambda, kappa/lambda ab, supercalifragilistic  '])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 60)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:3
let &flp = '^\s*\(\d\+\|[a-z]\)[.)]\s*'
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['*   theta;iota - zeta,eta - mu.nu ab - gamma	alpha  zeta,eta gamma  supercalifragilistic  supercalifragilistic, '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 40)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1,sbr
let &flp = '^\s*\d\+[\]:.)}\t ]\s*'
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
call setline(1, ['- * 😀 éabcd-日本語-😀 abc abc-éabc 日本語 日本語 😀-d dé-d 日本語日本語 日本語 d 😀-', '(2)     é d-😀-日本語-日本語 😀abc-日本語-日本語 日本語日本語d 😀-日本語 abc-é é 😀 日本語 d-日本語-😀 é 日本語-日本語😀é é-abc 日本語 d 😀 é 😀 é é ', '- fccdf bcbfffefdfceb fadfe!ebebaefee!abec fbcdffdaacaabfcdbdfdacffb effbbebabdccdfbeacfed dfcceacfa ebebffdbccc!'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1,shift:2
let &flp = '^\s*\%(-\|\d\+\.\)\s\+'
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
call setline(1, ['B. daf!aafbbdfcfdceabebf abdaddcfefbba!', '* 	alpha - alpha alpha - mu.nu - zeta,eta - ab delta-epsilon - theta;iota, beta beta	kappa/lambda  ab - ', '7.8 10: theta;iota delta-epsilon	delta-epsilon ab x - zeta,eta gamma, theta;iota, beta	alpha theta;iota, '])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(3, 60)
call add(g:r, Where())
call cursor(1, 60)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1,sbr
let &flp = '^\s*\%(-\|\d\+\.\)\s\+'
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['12. alpha, mu.nu mu.nu mu.nu - beta theta;iota alpha - beta delta-epsilon - zeta,eta - kappa/lambda gamma', '-   2) bebffcbdbfafcdfc acbffffcbfae', '1. 😀 abc abc é 日本語 d d日本語 😀 abcabc日本語-abcabc d abc 😀 d😀-d-日本語 é'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(3, 60)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1,shift:2
let &flp = '\d\+'
set sbr=NONE
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['- 	- theta;iota	mu.nu - delta-epsilon	alpha	beta  x, theta;iota, beta - mu.nu	gamma - mu.nu	kappa/lambda  ', '12. 	- bfcbffbbdbabbdfa!bbfafdfcc dcbfdadebfafb!edfbdbeabdbbfdefffddbcdddbe', '7.8 	- mu.nu mu.nu gamma, supercalifragilistic	gamma, mu.nu x - '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(3, 20)
call add(g:r, Where())
call cursor(2, 20)
call add(g:r, Where())
call cursor(1, 60)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1,shift:2
let &flp = '^\s*\*\s*'
set sbr=NONE
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['5 * supercalifragilistic	gamma delta-epsilon - ab kappa/lambda	delta-epsilon, x, theta;iota	alpha supercalifragilistic  '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 40)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1,shift:2
let &flp = '^\d\{1,2}\.\s'
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['12.   é-é dd😀 日本語 dé日本語 abc d 日本語-', '1. * alpha alpha - x  kappa/lambda mu.nu - theta;iota mu.nu zeta,eta, ab, gamma  alpha  kappa/lambda	gamma ', '  - 	- alpha  mu.nu  alpha, zeta,eta ab  ab theta;iota zeta,eta	x - supercalifragilistic supercalifragilistic, '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1
let &flp = ''
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['B.   mu.nu  ab	alpha	x  zeta,eta, delta-epsilon  mu.nu gamma	x	', '	4:   ab - beta x  alpha x x - x supercalifragilistic, x - theta;iota	mu.nu  alpha  kappa/lambda	delta-epsilon	'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 40)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:4,min:5
let &flp = '^\s*[-*+]\s\+'
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['- 10: alpha	gamma, gamma delta-epsilon', '  - beta, ab  mu.nu - delta-epsilon '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 60)
call add(g:r, Where())
call cursor(1, 60)
call add(g:r, Where())
call cursor(2, 60)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:2,shift:1
let &flp = '^\s*\*\s*'
set ts=2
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
call setline(1, ['12. 1. é-é-😀 abc é abc 日本語-abc 😀abc-', '  -         aefaaeefefefddafcdbaecee', '1. 10: beta kappa/lambda delta-epsilon alpha  ab	beta, mu.nu theta;iota -'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 40)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:2,shift:1
let &flp = '[0-9]\+)'
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['a) 1. kappa/lambda, kappa/lambda	x kappa/lambda, beta - alpha	supercalifragilistic  beta - alpha delta-epsilon	'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 60)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:4,min:5
let &flp = ''
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['- 10: kappa/lambda	supercalifragilistic - '])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:2,shift:1
let &flp = '^\s*\d\+[\]:.)}\t ]\s*'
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
call setline(1, ['5 1. beta	ab, zeta,eta gamma, alpha - beta, alpha, supercalifragilistic gamma - gamma delta-epsilon	x', '1. bcbaabf!ddaebcdffefefebdcaafdfcec!', '  - feaaabceefdaadcfadfeac cfadcfce '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(3, 20)
call add(g:r, Where())
call cursor(3, 20)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1,sbr
let &flp = '^\d\{1,2}\.\s'
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['7.8         delta-epsilon, mu.nu - theta;iota - kappa/lambda	mu.nu  ', '7.8   supercalifragilistic	mu.nu - x beta, gamma x mu.nu - ab -', '12. * theta;iota supercalifragilistic '])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(2, 60)
call add(g:r, Where())
call cursor(3, 20)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1,shift:2
let &flp = '^\s*[-*+]\s\+'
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
call setline(1, ['	4:         d-abc abcé 😀😀 日本語 😀-😀', 'B. kappa/lambda x - alpha ab  beta, ab beta, alpha - alpha  ab, beta gamma	beta kappa/lambda  ab delta-epsilon	'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(2, 40)
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1,sbr
let &flp = '^\s*[-*+]\s\+'
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  - 	alpha	mu.nu - x  theta;iota x, supercalifragilistic zeta,eta	delta-epsilon, gamma, mu.nu gamma kappa/lambda', '  3)   deeddfcfd fabdcbcaeecddaffacf cbbbadccefcfdffcaa!ffcaeaee!bebb!fdda bdeceecdadceaecfddfeadecfd!befceabeafabba', '(2) * ddceadfbbabcfffccecac ccdf!aeedbceafafdadecbabcdaaddab aadaaabaceabaccbfeeaafd!aabdafaabcdecffedabcda!'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
call cursor(2, 20)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:3
let &flp = '^\s*[A-Z][.)]\s'
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['(2) kappa/lambda	x delta-epsilon  supercalifragilistic theta;iota	gamma  mu.nu  zeta,eta, beta  ab kappa/lambda,', '(2) 10: beta, x  zeta,eta x, x, ab - mu.nu beta, alpha, alpha	theta;iota	', '  -   2) gamma	theta;iota, alpha theta;iota delta-epsilon ab, supercalifragilistic - gamma, kappa/lambda'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
call cursor(1, 60)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:2,shift:1
let &flp = '^\s*\d\+[\]:.)}\t ]\s*'
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['(2)         theta;iota zeta,eta mu.nu  gamma ab	ab theta;iota -', 'B. déd 日本語-abcabc 😀-é d abc日本語 d😀-😀 d日本語-d日本語 日本語-é 😀 😀-abc-abc', '  - 1. é日本語 abc-d 日本語-abc abc-日本語 '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 60)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1
let &flp = '[0-9]\+)'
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
call setline(1, ['1.         é-é😀d 😀abc 😀abcé日本語 é ', '*         ddaebacfdfeefccabaadfeebbcd ddedebedbfaddcceaceceacecbfeba ', '5 1. zeta,eta  mu.nu - mu.nu ab gamma alpha mu.nu - gamma x supercalifragilistic  delta-epsilon beta  '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(3, 20)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1
let &flp = '[0-9]\+)'
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['12. 	- beta, theta;iota  zeta,eta theta;iota, ab alpha, alpha	theta;iota - beta  ab beta	theta;iota, kappa/lambda', 'B. 	- abcé-d-é abc😀 😀-d 日本語-😀 日本語-d-日本語d d 日本語 é 😀-é abc abc😀 abc-', '1. 1. beta	zeta,eta mu.nu gamma - zeta,eta  x, delta-epsilon x supercalifragilistic	alpha, zeta,eta x supercalifragilistic'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 40)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1,sbr
let &flp = '^\s*\%(-\|\d\+\.\)\s\+'
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x:   2) x	ab zeta,eta	beta, zeta,eta kappa/lambda alpha  mu.nu  kappa/lambda - beta ab x x ab x	ab  delta-epsilon, '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 40)
call add(g:r, Where())
call cursor(1, 60)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1,shift:2
let &flp = '^\s*\%(-\|\d\+\.\)\s\+'
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['12. 10: 😀 abc 日本語 日本語 😀-😀😀é-😀 dé abc ', 'x: 10: d-日本語 日本語 d é日本語 日本語 déabc 日本語é abcé é d😀 日本語dabc d😀d abc', 'B. 	- supercalifragilistic  beta zeta,eta	alpha  x, ab mu.nu  zeta,eta	alpha zeta,eta - supercalifragilistic,'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(3, 20)
call add(g:r, Where())
call cursor(1, 60)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1
let &flp = ''
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x: 	- kappa/lambda, zeta,eta	supercalifragilistic, ', '12. 	- delta-epsilon  alpha	x	delta-epsilon supercalifragilistic mu.nu - kappa/lambda	beta, theta;iota	gamma ', '5 1. dfcffaacdebccaabdcdadce eaaceef dacdeaceeedbaafdccdbcbfbadcb'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1
let &flp = ''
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
call setline(1, ['x: mu.nu beta - mu.nu zeta,eta beta - x ab - gamma  mu.nu	theta;iota, mu.nu - alpha	supercalifragilistic,'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1,sbr
let &flp = '^\s*\%(-\|\d\+\.\)\s\+'
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	4:   delta-epsilon	beta, ab  x - theta;iota theta;iota	kappa/lambda, alpha zeta,eta, ab, x gamma, supercalifragilistic', '7.8 * ab supercalifragilistic  zeta,eta  mu.nu, delta-epsilon - ', '7.8 😀 abc日本語 😀😀-abc 😀-d é😀日本語-abc 😀é 😀abc é-abc 😀 😀éé d-😀d 😀 日本語-é-édabc 日本語abc 😀 abc 😀 😀é-😀-abc 日本語 abc'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(3, 20)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1,shift:2
let &flp = '^\s*\d\+[\]:.)}\t ]\s*'
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['1. delta-epsilon, alpha	mu.nu  mu.nu', '(2)   2) abc abc é😀日本語 😀 😀 abc abc-abc abc-d-日本語 😀-abc 日本語-abc-é ', '5 cecbfefbabcbabbadfbadefbd aebbffbccdebfefedfee cbe!feadfcabdabaadeb!'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(1, 60)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:4,min:5
let &flp = '^\d\{1,2}\.\s'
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
call setline(1, ['x:         d-abc😀-d-abc 日本語日本語日本語', '7.8 	delta-epsilon - beta supercalifragilistic	', '(2) é éabc abcabc 😀-abc 日本語 d-😀 d 日本語日本語 é😀 日本語d abc-日本語dd abc-d abcabc日本語 é-d 日本語 😀日本語 abc-abc-d 日本語 é'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where())
call cursor(2, 20)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1,sbr
let &flp = '^\s*\%(-\|\d\+\.\)\s\+'
set sbr=NONE
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  -   bddc eeedfdbfccfbeddaef cebbc'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1
let &flp = '^\s*[-*+]\s\+'
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['B. 	cbcddbbacdfeefa faeaabafdccbee!affdddcacddeecedebebdcaaacec ecdfabbffdbdefbfcdbcad bb!dafbfaefdbcfe ', '1.         supercalifragilistic	alpha, x	alpha beta	gamma, mu.nu - kappa/lambda, zeta,eta	gamma zeta,eta  '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 40)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1
let &flp = '^\s*[-*+]\s\+'
set sbr=NONE
set ts=4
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
call setline(1, ['12.     x gamma ab - mu.nu, mu.nu '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 60)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:4,min:5
let &flp = '^\s*\*\s*'
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	4: * gamma, gamma  alpha	theta;iota', '  - 1. kappa/lambda alpha kappa/lambda zeta,eta  alpha gamma kappa/lambda - alpha mu.nu, theta;iota gamma, '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(2, 20)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1
let &flp = '^\s*\d\+[\]:.)}\t ]\s*'
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['1. 	- bdccaeceb cfedfdcaaedfdfdabbcdbadc ebbaeaefebdeefebddaceeebefacd', '-         alpha  x gamma  zeta,eta	beta, mu.nu delta-epsilon - delta-epsilon  x, x ab x ab ab, ab alpha,', '	4:   2) éé d😀-d-😀 d d-abc日本語😀é-😀abcdabc 日本語-日本語 😀 abc 日本語-😀 😀 é'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(3, 40)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
"---
set nonu noru nosc
set bri
set briopt=list:-1
let &flp = '^\s*[A-Z][.)]\s'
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
call setline(1, ['	4: ab kappa/lambda - zeta,eta	kappa/lambda gamma mu.nu  zeta,eta ', '5         kappa/lambda gamma delta-epsilon theta;iota	x supercalifragilistic theta;iota, gamma supercalifragilistic', 'a) 	- b cdbaecacdbaffedeedaddace dcacbecfaaaebfa effa bafeddcbbcedafccd '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
call cursor(2, 60)
call add(g:r, Where())
call cursor(2, 60)
call add(g:r, Where())
let g:d = Win()
echo getline(1, '$')
echo g:r
echo g:d
