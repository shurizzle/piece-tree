set nonu noru nosc
set rl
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
call setline(1, ['日bc本bc日😀ébc語😀a😀本語é本日語bc日aébc本本語😀aa日é日本bc本本本😀é😀bc語語bc日語語本a日日日本日語本aaa😀bcbc😀語語日本語bc'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("A\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<S-Left>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call feedkeys("e\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys(">>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['日	日日		日zzz 	zzz日zzz日x日yy日	 zzzzzz 	 xx日日x	yy	zzz yy日 zzzzzz	zzz日x	日xzzzzzz  		 '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 80)
call add(g:r, Where())
call feedkeys("gg\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 81)
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['beta		delta		', '😀本日', 'éa本'])
vsplit
vertical resize 12
wincmd w
let g:r = []
normal! gg0
silent! normal! gj
call add(g:r, Where())
call feedkeys("h\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A日\<Left>\<Left>X\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['afg', '	  ', '語😀😀日é語語語本😀😀bc😀é😀ébca'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call feedkeys("gk\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("gk\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zzz日 x	yyzzz日yy  日zzz	xzzz	日zzzzzzzzz 	日zzzzzzzzz 日 		  xyy	日zzzxxyyzzzxyyx日 xyy '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("$\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
call feedkeys("I\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['dhjhjebdfdj', 'cec', 'theta eta zeta lambd'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("3h\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
call cursor(2, 150)
call add(g:r, Where())
call feedkeys("w\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['beta	alpha beta	delta		delta	beta		delta	alpha		gamma	gamma	alpha	alpha	alpha	beta delta	beta alpha		beta	alpha	beta delta	alpha	gamma	delta	alpha	alpha beta gamma alpha		', 'lambda theta beta al'])
let g:r = []
normal! gg0
call feedkeys("gm\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("v\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['lambda epsilon eta g', 'é本😀😀😀aa本é本éaa😀😀bc本語😀é語日bcéaé語aa日日aé語😀語éé本語語日😀a本日é日日é本本😀日本😀ébc本abcbcbcbc本bcbc日bc日', 'jdhcaeggfhfehcfdihcgdeadffbbijgedgfidhaheejhfcbbgfijibddgifjhdbibdadcdejcgbbadajifjggifbchijgdgcefdifjjacggbjcbaijgbdiai'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("gm\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("2l\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("e\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("b\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bfijidhchjfhdcbejhehdfgdejhagcicfjgcadjjghhgeedbidaabcacfajcfcaeifcbdagihjhggehcjgbijibiji'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("\<Right>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("o\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("$\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("g$\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dceeifijcjjbfhbcbdieacfjiiaidjffacebjicjgbjbcaeciegdejfiffhababieabcageedjhdgji', '日x日zzz日zzz	zzz	x日zzz	zzzxyy	xzzz x		 	 日日 日	 zzzzzzxxzzz 日zzz			yy日 xyy 	日日 		日'])
let g:r = []
normal! gg0
call cursor(1, 40)
call add(g:r, Where())
call feedkeys("\<Left>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
call feedkeys("Ax\<S-Left>Y\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha	delta		delta beta	'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call cursor(1, 79)
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
call feedkeys("A日\<Left>\<Left>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<C-Left>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A\<CR>y\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['theta delta delta beta kappa beta gamma zeta zeta epsilon mu mu iota mu mu lambda theta delta gamma gamma epsilon kappa gamma eta eta kappa delta gamma theta delta kappa ', 'mu '])
let g:r = []
normal! gg0
call feedkeys("Ax\<S-Left>Y\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("e\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 79)
call add(g:r, Where())
call feedkeys("Aabc\<Home>X\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! 0
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta	alpha alpha	delta		delta beta		delta		delta		alpha	beta		alpha		delta	delta	', 'x yyyy日zzzzzzxzzz yy 日zzz 	yy zzz zzz	yyxyy	 zzzzzzzzz 	zzzzzzyyyy  		x 日xxxx日yy', 'gamma		alpha delta	beta		alpha		beta	beta	alpha	gamma gamma	alpha delta gamma	alpha		'])
let g:r = []
normal! gg0
call feedkeys("A\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("w\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A\<CR>y\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("0\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['iota gamma beta theta zeta delta lambda theta zeta eta lambda delta epsilon mu ', ' yyxyy x  日x日yyzzzx	', '  yy	 日x 	xx	日yyx  日日zzz	日yyx	日 zzzx	日x日zzzzzzzzzzzzzzzzzz zzzzzz日 zzz日日x 	日 xx日日 日 	x	x日yy'])
let g:r = []
normal! gg0
silent! normal! gg
call add(g:r, Where())
call cursor(3, 81)
call add(g:r, Where())
call feedkeys("gm\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aab\<BS>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("gg\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['xyy	日 yy日	日'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call feedkeys("A\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A\<CR>y\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call feedkeys("b\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aahgghjbdaedbaeagehfccbgidebfheedbabgbdbhigabhiiadehgdafgbfdcfchbcagbggeaafjieigceebjechba', 'beta iota gamma theta lambda beta iota gamma mu mu mu mu lambda gamma theta delta theta lambda eta eta iota theta delta ', 'fgdefjhiieifjjgidijg'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("h\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("h\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("3h\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("o\<Esc>", 'xt')
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
call feedkeys("g$\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['a本é', 'jcgfjfadgdb', 'egdjafddhcb'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("\<Left>\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
call feedkeys("Aabc\<Home>X\<Esc>", 'xt')
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['	yyzzz 日zzzx 日yy日yyzzzxzzzyyyyzzzyyyyzzzyy	zzz	日x日xx zzz	yyyy	yy  yy日 yyzzz			日日zzzzzz日  yy x	 日日	x日yy	x日日xzzz	日x日xyyyy 	zzz日x  	yyxzzz日x  		xyyzzzyy 日x 日日zzzzzzyyyyzzzx ', 'jaibdfaaibhbjgbcejhiafhdfgihgihebcfjicahaffcfffheabgjdhffgeagibgbihbdciifhgjgdcgdeajjhbgibehhfihihcgbhfjbdccahfcaicgibcc'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("gj\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
call feedkeys("x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['lambda delta eta gamma mu gamma epsilon alpha iota zeta zeta theta epsilon eta g', 'zzzyyyy日xx '])
let g:r = []
normal! gg0
call feedkeys("vh\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("g$\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aabc\<Home>X\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call feedkeys("A日\<Left>\<Left>X\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ifjbgdjecjegaaeebbdfbcbhbggfeiedjbfeagbhhefieaicfebbachhgbfjegcgccdebjafjcdacigj', ' zzz	yyyy	 zzz日	日zzzyy日xzzzyy	 	 zzz	日xx zzz		yyyyyy日日x yyyy		  yy日yyyy日日	日xzzz', 'epsilon gamma mu gamma gamma lambda epsilon delta delta delta zeta zeta mu zeta'])
let g:r = []
normal! gg0
call feedkeys("2l\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Ax\<S-Left>Y\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['xxxx	日zzzx zzz	 yy xzzzxxxxyy日 	yy日x日x日yy日yy日zzz  x x日  日日zzz日 yy	zzzyy zzzyy	x'])
let g:r = []
normal! gg0
call feedkeys("g$\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<C-Left>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 150)
call add(g:r, Where())
call cursor(1, 82)
call add(g:r, Where())
call feedkeys("Aab\<Right>X\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	yy日 yyyyyy  yyx	日yy	zzz	yy x日日yy 	xx	 x zzz日日		xxzzz	xx 			zzzzzz日 yyyyzzzzzz日', 'beta epsilon mu epsilon alpha eta alpha gamma iota theta epsilon gamma theta epsi'])
let g:r = []
normal! gg0
call feedkeys("\<S-Left>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("I\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("b\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("gm\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zzz日 zzzzzzyy  x	x日  日	zzzyyzzzyy 	日xyyyyzzzzzz	日zzzzzz	zzzyyzzzzzz	x yyyy yyzzzyyzzzzzz日zzz 	x日xyy日x 日zzzzzzyy xx	日x yy', 'iota lambda epsilon delta delta theta theta zeta epsilon delta alpha beta delta alpha kappa epsilon delta lambda alpha epsilon kappa iota theta mu zeta theta epsilon epsi', 'alpha gamma		beta		alpha	'])
wincmd w
let g:r = []
normal! gg0
call feedkeys("x\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aab\<Left>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("I\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['😀日a😀bc本語本abca日😀a本😀日a語bc日😀aabc日ébc日a本é本本aaé日語😀é日本語éé語😀a日bc😀😀日語a本本bc本a語a本本本日a日abc😀', 'delta	beta	delta		gamma ', 'alpha	alpha	beta delta	'])
vsplit
vertical resize 30
wincmd w
let g:r = []
normal! gg0
call feedkeys("g0\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A\<Right>\<Right>Z\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aab\<Right>X\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['本a日😀bc日本é本abc語😀語a語ébc語日😀bc本本bca😀bc日本😀日語bcéébcé日語語a語日本aé本日a語aaaaébc日本ébcéé😀éa語語bc', '		yy日xzzzzzzyy日 xzzz		yyx	 	x日x  日x 日yy xzzz日日x yyyy日 	 		xzzzxzzz 		x	x 	 zzz ', 'gamma		alpha	'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(3, 100)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
call cursor(2, 100)
call add(g:r, Where())
call feedkeys("Aabc\<End>X\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 81)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' 日x zzz	 zzz日日zzzzzzyyyy 日yy日yy	xx xzzz yy	x  日日  	x	日 	zzz xxzzzyyx	 yyzzzzzzx  ', 'alpha zeta epsilon alpha theta eta beta iota gamma iota mu delta epsilon iota zeta delta m'])
let g:r = []
normal! gg0
call feedkeys("A\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
call feedkeys("\<S-Right>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta delta mu alpha ', 'afc'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 80)
call add(g:r, Where())
call feedkeys("b\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 81)
call add(g:r, Where())
call feedkeys("gk\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("e\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aab\<Right>X\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['eta alpha gamma alph', 'epsilon lam'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("<<\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
call feedkeys("2l\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['yy	 yy yy  	日	日  yy ', 'ébc日語bc本😀éé'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call feedkeys("o\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta epsilon gamma zeta delta gamma zeta alpha mu gamma beta mu delta mu kappa theta iota', 'x 日	 yyzzz	 yy   日日  x日zzzx日日		 zzzzzzx日日xzzz日yy		zzz  日	yy zzz日 x  yy	zzz		  x '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
call feedkeys("vh\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['ehgdhajgdhbgjahcafcbcchiaiebfiajdefijjeifhfjaiiefcjedbhfahcafdbchbaceefeghifeided', 'a日a語本語日ébc本本😀本bc語語bc本aé日本😀bcbcbc日bc😀😀bcbc日😀語é日😀本bcbca本本é日bcbcbc日本日bc日😀本本a本😀abc日bc', '😀語本本日😀語語日é語語日bcaa語日語本本é本本😀語é日本語a😀bc😀aébc語aé本bc😀aa本a😀aé語aa日😀abcé😀a語語aa本a😀語aé😀😀bcbc本語本語bca😀語'])
let g:r = []
normal! gg0
call cursor(1, 100)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call feedkeys("vl\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zzz日 日日日x日zzz', 'alpha ', 'bc本語aé本日a語a'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call feedkeys("A\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vh\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['		 	x xxzzzyyyyxzzzx日zzzxyyyy	zzz日 	yyyyyyx日yy	  zzz zzzzzzyy日zzz日日x	 	yy	yy	 日xzzzyyx	yy	yy日日	 zzzzzz yy zzz日xx	zzzyy日yy日x	日日	xyyyyxxzzz日yyyy日xzzz日x 	x日zzz	日yy日  x日yyxx日', 'hhggbcbhgdjfjeedbjjgbjibfebhdeddfccfbaidgagfcjagadiaihiefajhdbebafagfgaahgfcbdigbggbjejgeahdciehhfdjiafccbhichbhfachfidd'])
let g:r = []
normal! gg0
call cursor(1, 79)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call feedkeys("<<\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Ax\<S-Left>Y\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! gg
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['yyyyyy 日yyyy', '日é日😀😀日bc語語a'])
vsplit
vertical resize 20
setlocal norl
let g:r = []
normal! gg0
call feedkeys("Ax\<S-Left>Y\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("I\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma	', 'cdc'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call cursor(1, 150)
call add(g:r, Where())
call feedkeys("\<S-Right>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aabc\<End>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("$\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys(">>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta	alpha alpha	alpha delta delta alpha gamma	beta	beta	beta delta		alpha gamma	alpha beta	'])
let g:r = []
normal! gg0
call feedkeys("gj\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aab\<Left>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("j\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aabc\<End>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("v\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vh\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha	', 'zeta epsilo'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 80)
call add(g:r, Where())
call feedkeys("Aab\<BS>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A日\<Left>\<Left>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aabc\<Home>X\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['iota lambda'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("\<Left>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("w\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
call feedkeys("gj\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aabc\<End>X\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ajcgcdgaidhfhecceecbdghadaeifhjjiaghhggaeacfjececbfjhhdgeheedjedihahhdaaaggdihbgc'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! 100l
call add(g:r, Where())
call feedkeys("vh\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['ihcfaciabihcgeagbejijhcgaacbbfjhfbdgijdegfjggigebgigeechcdhhdjbgbfgaadiacaibacgjhefbeagedf', 'yyyyzzzyy	yy  	yyx日  yyzzzyy  日yyyy zzz日xxzzz			zzzx	zzzzzzx  zzz zzzyy日yy日x日日日 x日x日 x		zzz 	yy	xzzzx zzzx 日zzz yy	yy yy日 xx  yy日x zzzzzz  zzz	   	zzzx   	 zzzxzzzzzzzzz '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("a\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("0\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("l\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['ccbifcaeecdddhgcheddedfgcagdjihhgfjdjigachagegfcdaiaficgfhigfiffbddabgcedaihiiihcigdhjefbgabhfgaeaiiiiiehhbjgeeidecebhga', 'edfajcjbeajghghbgibideiebchebdjhaafdhahgaddbdfjeegifdgfghgjfgdjhfceihhgbihhachcbcgbidehgejdecbjgbajbaibfeaddibccighaghjjceegcjjfiiadijggbidagaeabhfjcgdecdhbcagcjcecbdcjid', 'gamma	beta delta	alpha		alpha		delta delta	gamma	beta		gamma		beta alpha	gamma		delta		gamma '])
let g:r = []
normal! gg0
call feedkeys("gk\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<S-Right>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("w\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("w\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' yyxx	zzz日yy xzzz 	 yyzzz xxyy日zzzyyzzzx日x  		日日zzz 日  zzz	  yy	  zzzyy	yy	 			 		yyyyyyyy	x 日 日yyyy日xx	yyx日		yy日	yy	日	yyzzzx日zzzzzzx 	x x 	日zzz zzz	 yy  yyxxzzz日	 x  yy ', 'beta gamma		gamma	beta		beta		alpha	delta		gamma	alpha	beta	alpha		alpha	beta alpha		alpha gamma	alpha alpha delta gamma beta gamma	delta		alpha	gamma		gamma	delta alpha	'])
let g:r = []
normal! gg0
call feedkeys("v\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
call feedkeys("a\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	yy yy日  	 xx日		x x日zzz 日日日日 yy日yy  x	yy日日日zzz日 zzz	xzzz xyyyyyyxyy 日zzzzzz	zzzzzz', '日xx	yyzzzzzz	zzz 	日x日zzz日		yy	日	zzz日	zzz	zzz	 yyzzzx日 日yyyy日		 xyyzzzyyyyyyxxxyy		日yy yy	x', 'xxyy 	日zzz 	zzzzzz日yy'])
let g:r = []
normal! gg0
call feedkeys("Ax\<C-Right>Y\<Esc>", 'xt')
call add(g:r, Where())
call cursor(3, 80)
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
call feedkeys("g0\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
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
call setline(1, ['icghcbbcjigfhjchjfcfcdggjdfiehijiagchdcgjcjeidjfjaajaicebgjdbhjajbahhacedhaeeggd', '日bc語語😀本本😀😀日😀aé日日本日日語日😀日😀本本日é本é日ébc日ébc😀日éa語a😀本語bc😀語😀bc語a😀😀語é日語é本日😀a😀bc😀bca😀語日本日日😀語bc日a😀本bc😀a本日bc語日本é語日bc😀aé😀語bc語é😀bca本é😀'])
let g:r = []
normal! gg0
call feedkeys("x\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dja', 'cbc', 'é😀日日語😀a本本bc本bca日bcéa'])
vsplit
vertical resize 20
setlocal norl
let g:r = []
normal! gg0
call feedkeys("vl\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("g0\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("w\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 150)
call add(g:r, Where())
call feedkeys("\<S-Right>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma		delta		alpha	delta alpha gamma delta	alpha	alpha		alpha beta	beta		gamma	', 'é語語é😀éé😀éa日'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! e
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
call feedkeys("Aab\<BS>X\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 80)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['😀a日', 'gamma	'])
vsplit
vertical resize 20
setlocal norl
let g:r = []
normal! gg0
silent! normal! b
call add(g:r, Where())
call feedkeys("A日\<Left>\<Left>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("5|\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<Right>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("i\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日yyyy日	 x日x  	yy zzzzzzyy日zzzyyx	日yyyy yy	 xxyy日x日 xyy yy	日yy日 xzzz 	xzzz 	  	 	日', '本語語😀😀語日😀語日aéé語aaé日😀本a語😀日語😀aa本a日a😀日aé日é本a本bc😀bc😀語語bc😀a語a本😀bcbcaé本a😀ébc😀bc😀ébcaa本日', 'epsilon delta delta mu kappa iota delta beta mu eta gamma delta eta delta iota '])
setlocal norl
let g:r = []
normal! gg0
call cursor(2, 100)
call add(g:r, Where())
call cursor(3, 81)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['é本日', 'gamma		', 'gamma	'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call feedkeys("<<\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['語日ébc語😀a語bc日本aé本語aa日abcbcabc本ébc日本語bc日日本é日語語bc日bcé語é日本語abcbcabcbc本bc本a日aaaa語bc語bc日本本abcbc本é😀日本bc😀日a本bcabcé本日😀本語日😀a😀é日日é日', 'bciaaaagjgadeeffececgaediificadgciaidebejdhfjfefedfgfjffcchebigjfdijicjhhdefccfgaedggiaibjbgicgcidibjhhedacgifjjjjbdfejf', 'alpha	alpha alpha	beta alpha	delta	delta		beta		beta		alpha	delta	gamma	delta gamma		'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("I\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("g$\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['jjh', 'delta		gamma '])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call feedkeys("3h\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 81)
call add(g:r, Where())
call feedkeys("o\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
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
call setline(1, ['delta ', 'ahjfhfdegcjdgchahehe'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 82)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
call feedkeys("\<C-Left>\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
call feedkeys("3h\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("G\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['delta delta '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("x\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<S-Left>\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! 30l
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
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
call setline(1, ['ebfaeedefhj', '語日a', 'alpha beta gamma		gamma '])
vsplit
vertical resize 30
wincmd w
let g:r = []
normal! gg0
call feedkeys("A\<CR>y\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<C-Right>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<Right>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("G\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['本bcbc日語語😀日é本é本é本é😀語本語本本語語a本😀😀本a語本😀本日bcéa語語語😀abc😀本bcé語語😀a本bc日é日éé😀😀本aaa本bc😀日😀日日本é'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("Ax\<C-Right>Y\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
call feedkeys("Aabc\<Home>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A\<CR>y\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aab\<Right>X\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aaecgcgbhjghbeeffiihbihadaaghdjifdcbcgaajdfebiiagbghhgcghibcdehhfbgbjehadjjhdffceibhdfdidhficacgbjdhicdhebadajghedbchfab'])
let g:r = []
normal! gg0
call feedkeys("h\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("j\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("0\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['eciiajdjghjicfjdbgfcecjfejcjbhgijdegchiicbjhhfdefhbgcegjdicegijeiaiiahejahicebaiefgjfjbeajiajbjhbehbhfgibhbdgbccghecfeae', 'beta gamma		alpha	gamma		alpha	delta		delta	delta alpha	beta	gamma beta alpha	beta gamma		', '😀語😀😀aaa語😀😀語😀bca語😀bcaé本😀日bcbc日語aéé語日日a本bc本本日日é本日語😀😀😀bcé語ébc日a語語😀日bca😀日bcbcé語本é😀a日'])
let g:r = []
normal! gg0
call feedkeys("a\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! 0
call add(g:r, Where())
silent! normal! 30l
call add(g:r, Where())
call feedkeys("A\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zzz 	zzz日zzz'])
let g:r = []
normal! gg0
silent! normal! k
call add(g:r, Where())
call feedkeys("gg\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("G\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("x\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aab\<Left>X\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['本é😀語bc😀a😀a日'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 81)
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
call feedkeys("h\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ifgdihdfadhgaehacjcagddfbfecgiddcjhiaaifiedicfggfhhihefhdeihhgdggdbjhjgjjbabfgae', 'cffahchgeeeccgjhgjcdabbhcdcejejefcfbccdejddhbcacdeedhigcfdgacdjcccaahjihjbjheda'])
vsplit
vertical resize 40
wincmd w
let g:r = []
normal! gg0
silent! normal! gm
call add(g:r, Where())
call feedkeys("w\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aab\<BS>X\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['eejfjabgjaebhjbfgdcgjijidgfbgcbebdbebbdbfbeegcfcfafgaggjdcaheccbbbheaejgghbjhbb'])
let g:r = []
normal! gg0
silent! normal! gj
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
call feedkeys("x\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("l\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<S-Left>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['語語bc'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call cursor(1, 40)
call add(g:r, Where())
call feedkeys("A\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 82)
call add(g:r, Where())
call feedkeys("vl\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! gg
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日 日	日 yyxzzz', 'beta	beta	alpha	', 'bc本'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call feedkeys("Aab\<BS>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("5|\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aabc\<End>X\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
call cursor(1, 150)
call add(g:r, Where())
call feedkeys("o\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['jai', 'delta delta	', 'gamma	gamma	beta		alpha		delta		gamma		gamma delta	beta	beta		gamma		alpha		alpha		'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call feedkeys("gj\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("k\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("v\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gbbccfibhfjjdacjachejcbcfchjcceebgfdfdcchihdicffbdejabibgcjaehebfijcfbegeibhbiie', 'fcbgbeciihcbaejffgcdehgfcebjhhbbheccdihbfeciabhijcheejdijhdadahjgefjijcghdafijjf', 'ecbidhfiihfjhccccbif'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! 0
call add(g:r, Where())
call feedkeys("A日\<Left>\<Left>X\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['alpha	'])
let g:r = []
normal! gg0
call feedkeys("Aabc\<End>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("o\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("x\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("gk\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("gj\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['hfddbghajafjdgdiighaafhcdacjbchecdbbjabbgcgghdcedhaibbebdahbibdghcicdfcdhfjhfhbai', 'gamma iota eta kappa kappa theta delta theta alpha eta iota theta kappa theta eta epsilon theta mu zeta zeta mu theta eta gamma alpha iota eta epsilon gamma epsilon eta g'])
let g:r = []
normal! gg0
call feedkeys("<<\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Ax\<S-Left>Y\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("v\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gaejbebjjddgdfbeaajeihihfeghedgabfcegfejieiggbhfbbebdeaeicgjchgbdedhfbbjbcadeidf', ' 日xxx 		yy日yy	日  日  zzz	日	日	zzzyy yy日x日日yy yyyyxx  	xyy	zzz yy日x			zzzzzz日yyyy yyxyyyyxxzzz'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! 60l
call add(g:r, Where())
call cursor(2, 100)
call add(g:r, Where())
call feedkeys("Aab\<Right>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['beta '])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call cursor(1, 40)
call add(g:r, Where())
call feedkeys("I\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("G\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("G\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("gk\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['hgf', 'é日a本語日語é語本語語😀本a日aéaé日😀a本😀aé語bc本本😀本本本bc日a😀語本bcbc😀本日bc日日bc本é😀éaébc😀é😀😀日a本語abcbc本a😀éé語ééééé語語'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call feedkeys("<<\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aabc\<End>X\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gghjgfggdgeejiebddgb'])
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call feedkeys(">>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 150)
call add(g:r, Where())
call feedkeys("a\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 82)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' yyyyyy xzzzyyzzz xzzz', 'zzzyyxyy yy'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("\<C-Left>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<Left>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['eta eta del'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! G
call add(g:r, Where())
call feedkeys("gk\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma		gamma ', 'gamma epsil'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("vl\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cdidhigffae'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 79)
call add(g:r, Where())
call feedkeys("\<S-Right>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['alpha	delta delta	alpha	'])
let g:r = []
normal! gg0
call cursor(1, 79)
call add(g:r, Where())
call feedkeys("Ax\<C-Right>Y\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
silent! normal! 30l
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
call feedkeys("$\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta	delta	alpha	gamma		delta	gamma alpha	beta	beta beta beta	gamma	delta	delta ', 'iota theta eta alpha iota beta theta beta alpha delta iota mu delta zeta beta la'])
vsplit
vertical resize 40
setlocal norl
let g:r = []
normal! gg0
call feedkeys("gm\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("o\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
silent! normal! 30l
call add(g:r, Where())
call feedkeys("b\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['kappa epsil', '本éabcbcéa😀😀語😀a本本a本本é語bca😀éé本日aéaa語語é😀bc😀😀日本語日本日bcéé😀bcaééaé日é😀😀語bc語a語語a語本😀bc日a😀本', '本語日a😀語é本é😀😀bcbcé😀本bc'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call feedkeys("gj\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aab\<Left>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("k\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['idiggcccjhfaijaicihaihabeedaiaecbdigedbcfgbbcggiabieddgbehgajejdhgihehahfdhjfccbbdficdfide', 'jdehgebciggdedaccggiibbbehheddgahghfjhebbcegecjfgbjhdcjeeaafgjceajdigbddchhbgejdb'])
let g:r = []
normal! gg0
call feedkeys("g0\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
call cursor(2, 79)
call add(g:r, Where())
call feedkeys("gj\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dcggidibgaeddgajhjbdebiibhgbabjhbcjdcabcabcidahcagjfagdfhdaheififehcgbdfigiacjb'])
let g:r = []
normal! gg0
call feedkeys("j\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<C-Right>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aab\<Right>X\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gjf', 'x日	zzzzzzzzz', 'fgeadhchfhj'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call feedkeys("gk\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta gamma	gamma	beta		gamma	gamma		delta	delta	delta		gamma gamma gamma		alpha		gamma	alpha	delta beta		delta beta gamma		', 'bc日bc😀日a😀語bc😀bcé語bc😀bcé日😀😀a😀日本本本語é語語abc😀bc語aé本bc語😀bc日bcbcé本😀日😀bcbca😀本a😀aé語本本日bc', 'alpha alpha gamma delta alpha zeta alpha mu epsilon kappa theta epsilon mu lambda'])
vsplit
vertical resize 40
wincmd w
let g:r = []
normal! gg0
call feedkeys("A\<CR>y\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
call feedkeys("Aabc\<Home>X\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['		x	 			日日日zzz 	日zzzyyzzzzzzzzzzzzyyyyzzz日日yyxzzz			 	日日x 日zzz yy		zzzzzz 日zzzyyx	日zzzyyzzz'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("$\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
call cursor(1, 81)
call add(g:r, Where())
silent! normal! gg
call add(g:r, Where())
call feedkeys("Aabc\<Home>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("gm\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['dicddeaagdedaggiadgegfcabgihhjbhjeheaaafjeaddedhabcbjidfaedeejjiaggecfedciieihd', 'ibbdcggabfabgchabdac', 'alpha beta	gamma	delta		gamma	gamma		gamma gamma	delta gamma	alpha gamma beta	gamma	delta		'])
let g:r = []
normal! gg0
call cursor(1, 80)
call add(g:r, Where())
call feedkeys("Aab\<Right>X\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call feedkeys("h\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
call feedkeys("A\<CR>y\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['efhbaiihgig', '本bcé本😀本本aé語'])
vsplit
vertical resize 12
setlocal norl
let g:r = []
normal! gg0
call feedkeys("Ax\<S-Left>Y\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("x\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("w\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
call feedkeys("w\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['jegeibbbjgj'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
silent! normal! 3gk
call add(g:r, Where())
call feedkeys("h\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Ax\<S-Left>Y\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<Left>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 150)
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set cpo+=n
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
call setline(1, ['delta zeta '])
let g:r = []
normal! gg0
silent! normal! 10l
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
call feedkeys("Aabc\<End>X\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['hgbfajidgecdjdjibbei', 'zzzzzz日 yy '])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call feedkeys("A\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
call cursor(1, 81)
call add(g:r, Where())
call feedkeys("Aabc\<End>X\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cgbfcbcgaddiiigijeejhfjdbhfiaiiagceegijieggcabdcbfgjjfhhbfiadebhfbcegfcdgiddcdgf'])
vsplit
vertical resize 30
setlocal norl
let g:r = []
normal! gg0
call feedkeys("Aabc\<End>X\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
call feedkeys("Aab\<Right>X\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['ébc😀bcbc本😀bcé😀日語é😀😀bc語本bca日本bca日a日日aa語日aé語bc😀本😀語😀本本bc日a語a日日a日bcé本😀語本日ébc語a本本aé😀語', 'aigjhhajdgbdedgehidchadghgafhdhbcfacbhcdjihghcaihhidhagiadhdaghdhiecigegbgjahaaehbjgdbajhbgaebdecfcgeegbcefiibiabbjjhafgjjibebijcbfjgdcjejieciejdhgfadgieigccceccfdcbffade'])
let g:r = []
normal! gg0
call feedkeys("\<C-Right>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aab\<BS>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("gg\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<C-Left>\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
call feedkeys("gj\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ffdidjfcdgh', 'mu gamma mu alpha ga'])
vsplit
vertical resize 30
setlocal norl
let g:r = []
normal! gg0
call feedkeys("Ax\<C-Right>Y\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aabc\<Home>X\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
call feedkeys("vl\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['theta eta t', 'jib'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call feedkeys("A\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("x\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Ax\<S-Left>Y\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Ax\<S-Left>Y\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bhaigeghchgiejfdhjaf', 'delta	delta	gamma		delta		alpha		gamma	alpha	alpha delta	alpha	gamma	delta	gamma	delta	beta ', 'alpha gamma	gamma	alpha		'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! 60l
call add(g:r, Where())
call feedkeys("3h\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bjagacidhhajffhfdhbfchchbeadbhhaigdieiaihiigicaeegdafajiihbidiccbdhceccjiifigeghafjhfjhhfdjfbdifafdfgcaffdebdhbgabgabhfb', 'cidhghiaeda', 'lambda lambda zeta d'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("j\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 100)
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta	beta gamma	alpha ', 'bjfgchihhcfeifcjjhjchbgidafjgcjbbcaeiibaeghehefjcigcjiaigccbchgiahfghdjacbicdja'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 82)
call add(g:r, Where())
call feedkeys("A\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	 yy x日	xyy日yy日x日x	日	 		  yyzzzx  zzz 日	yyyy日 yy日 yyzzz日zzzzzz 日yyx yy日	 日日		 yy'])
let g:r = []
normal! gg0
silent! normal! j
call add(g:r, Where())
call feedkeys("Aab\<Left>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("k\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['efjhhjaicegbbbihdhijiiiehhgfajgcgfgaehecgciejdddbehjjeceeigccjiegaihjfdihgchjaff', 'ejacajjfeaddajacghdgdidafbhigbhjgaeigcefagdiddehaehfefhjjcegicbjjbbegfdhciehjefa', 'beta beta	gamma	beta delta	gamma delta		alpha	alpha		gamma	beta	gamma	delta gamma		'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 82)
call add(g:r, Where())
call feedkeys("Aab\<Left>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("G\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("G\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set cpo+=n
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
call setline(1, ['abj', 'fai', '😀ébc'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call feedkeys("g0\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['delta	', 'eta'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call feedkeys("3h\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
call feedkeys("A\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aab\<Left>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<Left>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日yy日日日 zzzx', 'efcefaaiiiijieiegejeabhggjfebdhaajaciejffdchachfjaieadigihfjddccccbahbjiacdaiafjh', 'gamma	alpha	gamma	beta	alpha		gamma		delta		gamma	delta	alpha		delta	gamma	delta	delta	delta	'])
let g:r = []
normal! gg0
call feedkeys("0\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("gm\<Esc>", 'xt')
call add(g:r, Where())
call cursor(3, 40)
call add(g:r, Where())
call feedkeys("k\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 100)
call add(g:r, Where())
call feedkeys("gk\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bca', 'ehcbjeacjbdehbbecbfeaedidfdgagcejcdebcehhfdgaafecafibhbfahhcabfbefdbgdiaeeegeiiegebgaijfeeeeehddffibhhbeibbfffagjifaehdg'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("Ax\<C-Right>Y\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['gam', 'beta		'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! $
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
call feedkeys("A\<Right>\<Right>Z\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("j\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['yyx', '日日日', '日本😀aé語日bcbc'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call feedkeys("Aabc\<Home>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("o\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['eai', 'aé😀', 'beta	gamma '])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call feedkeys(">>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aab\<BS>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("g$\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("G\<Esc>", 'xt')
call add(g:r, Where())
call cursor(3, 100)
call add(g:r, Where())
call feedkeys("Aab\<Left>X\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['epsilon zeta delta d', 'delta '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("3h\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
call feedkeys("3h\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['hjaacbfdcfhhbjeggjabhgaaceiifbigbgddbdjdefchjcgbhhbhdcggdhfhhchhgdjbadibidfibicbdfjcghbada'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call feedkeys("g$\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aab\<BS>X\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call feedkeys("A日\<Left>\<Left>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['ifbbhheddceheeebfehc', '😀bcé語本a日日😀😀é本bc語é😀😀本', '	x	'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("Aabc\<End>X\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['iota lambda beta zeta delta zeta iota eta kappa beta gamma theta mu kappa delta ', 'bdebjifcjibhbdheifcc'])
let g:r = []
normal! gg0
silent! normal! 60l
call add(g:r, Where())
call feedkeys("\<Left>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("e\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma delta'])
let g:r = []
normal! gg0
silent! normal! k
call add(g:r, Where())
call feedkeys("vl\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Ax\<S-Left>Y\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aabc\<End>X\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta alpha kappa eta mu alpha mu beta eta alpha iota alpha mu theta kappa eta lambda eta iota mu epsilon zeta mu kappa iota beta zeta eta iota lambda gamma lambda epsilon', 'zzzyyzzzzzzx 日xx日yyyy	日zzzyy yy	zzz xyyxx日yyxzzzyyzzzyy x	zzz  日	 yyzzz日 zzz 日	x	yyx  yyxyyzzz	yyyyzzz 	x日zzzzzz 	日xzzz zzzyyyy日zzz	yyyyx日zzz  zzzzzzzzzzzz 	xx日	zzzyyx日	zzz'])
vsplit
vertical resize 40
setlocal norl
let g:r = []
normal! gg0
silent! normal! g^
call add(g:r, Where())
call feedkeys("0\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("a\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 100)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['éé😀日a語😀bc😀本é語語語é語abca本😀ééébcbcaébcbcé😀aé😀本aéébc本語bc日bc語bc語語a😀😀日語語語😀日本éébc語語日é日é本bcbc語日語ébcabcbca語語日😀é日😀éa本日éa😀bcbc本😀abc日本本aéa語😀本本aaé😀本aa😀本😀日aaa語abc日bc本é😀😀bc本日a語本é本ééé😀bc語', 'gamma delta	gamma	alpha		alpha		gamma delta	gamma	delta gamma delta	beta delta		delta gamma	alpha	alpha		gamma	gamma		alpha		', 'iab'])
let g:r = []
normal! gg0
call cursor(3, 80)
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
call feedkeys("\<Right>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['yy日日yy  x x日yyx日yy	日'])
vsplit
vertical resize 30
setlocal norl
let g:r = []
normal! gg0
call feedkeys("G\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 81)
call add(g:r, Where())
call cursor(1, 81)
call add(g:r, Where())
call feedkeys("o\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("0\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma delta iota epsilon gamma kappa beta gamma gamma theta lambda eta epsilon ga'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("\<Right>\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! gg
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha alpha alpha	gamma beta		delta	beta	beta	delta		beta	gamma	alpha	beta		delta alpha		beta '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 150)
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
call feedkeys("b\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<Left>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本本bca日😀bc日', 'theta gamma'])
vsplit
vertical resize 40
setlocal norl
let g:r = []
normal! gg0
call feedkeys("\<S-Right>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 82)
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
call feedkeys("k\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha delta gamma	delta		', 'eajagabfhjdefahfibfg', 'bc日'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("A日\<Left>\<Left>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aab\<BS>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 150)
call add(g:r, Where())
call feedkeys("A\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma	alpha		delta	delta	delta	beta	gamma delta	delta	delta alpha	beta	alpha		gamma '])
let g:r = []
normal! gg0
call cursor(1, 81)
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
set cpo+=n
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
call setline(1, ['delta	'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call cursor(1, 79)
call add(g:r, Where())
call feedkeys("h\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A日\<Left>\<Left>X\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cijdcedfjefdifgifcbhjijeajebgfchcdejgbfbehefgbfgbejideccdbhefibgfbdjfhcbheddeeb', '日本bcbc本本本😀😀bcbcbc語😀a', 'hjjchjgedeiefjdfjafa'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("Aab\<Left>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vl\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x xyyyyyy	 ', '	 	', '日xyyx	日zzz x		日	x  yyxzzzyyyy日x x yyzzzyy日 	 zzz yyyy日日xzzz日 xyy zzzyyyyx  日日zzz'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(2, 150)
call add(g:r, Where())
call feedkeys("A日\<Left>\<Left>X\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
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
call setline(1, ['bieidjaiijfjifajcjideigchbbbeagifjgdjfaieecaabahfagdcbediabffdcehajeeibdfiddcbgdcgidhdhfigeaebagjgdhhjbgfhhfeeachcehdbgjfhgiggdfejfbcbjgggghagddbbfehfjdhicjfegbgaeffeabfg', 'alpha alpha kappa kappa theta theta lambda lambda beta delta theta lambda theta eta zeta d'])
let g:r = []
normal! gg0
silent! normal! 4gj
call add(g:r, Where())
call feedkeys("G\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['iijijfdedffiaeegdgaiichdfffegbhbjebbgbfdgadjebdhijffciccdbehgifegedjidbcfibgjdibfbjefefeif', 'kappa lambda delta zeta mu eta alpha iota theta theta beta alpha kappa lambda lambda theta'])
let g:r = []
normal! gg0
call feedkeys("j\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("2l\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
call feedkeys("Aab\<BS>X\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cidjhfbaegihcafgebhebfdfifcfiffejdffgbfegcicaebeggdbggejdhjcgjhicjfbgcdfjichbadi', 'bacfidgbcaffjgjggfgcifhhjddgbahebghehiefhjbcihdhaefdjjhdgfhefcaaccbjjhbgeebbjgdfbebcegdedf'])
let g:r = []
normal! gg0
silent! normal! G
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
call feedkeys("Aab\<BS>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("gm\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['idj', 'delta		', '	日日	yy 	zzz'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("i\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("5|\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
call feedkeys(">>\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
call feedkeys("k\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['kappa lambda kappa zeta eta kappa alpha epsilon zeta delta mu theta alpha epsilon'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call feedkeys("\<C-Right>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("k\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("x\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aab\<BS>X\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['éé日本é日😀😀bcbc本bc本a日aé日語日é本本語abcaé語日日é日語éé😀😀aébca本本本日本日😀a語日é本a語é本ébcé😀a😀本😀😀語aé語é語日本😀aa本本aé本日本😀日日bc本éé語😀本語語éé😀😀本語本bcbc日a😀日日', '語é😀'])
setlocal norl
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call feedkeys(">>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A\<Right>\<Right>Z\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha gamma		gamma alpha		delta	delta		delta		gamma	gamma	beta	delta delta delta	beta delta		beta	gamma	gamma delta	beta		', '😀bc語本本a語ébc本本語😀本本語é日a本日bc日😀本😀本本本日bc😀日a😀é語ébc語bcbcé語本a😀語日本語abc😀bca本日a本bcéa日本bca日😀日本日éa本éé😀bcbc日本bc😀é語bcbcéé日😀ébcbc日a😀aé😀é'])
let g:r = []
normal! gg0
call feedkeys("gm\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<C-Left>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 81)
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alp'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 80)
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
silent! normal! 0
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['iota epsilon iota gamma gamma eta gamma alpha eta lambda eta delta lambda delta a'])
vsplit
vertical resize 20
wincmd w
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call feedkeys("vh\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("g$\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['日日日x yy  zzz'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call feedkeys("Ax\<S-Left>Y\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("0\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A日\<Left>\<Left>X\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
call feedkeys("gj\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bcbcé語語bc😀😀', 'acb', 'gamma delta'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call feedkeys("\<Left>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(3, 80)
call add(g:r, Where())
call feedkeys("Aab\<Right>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vl\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("g$\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['lam', 'delta delta	'])
let g:r = []
normal! gg0
call feedkeys("<<\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vl\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("l\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("v\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<S-Left>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 79)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bccdjjhfghcfjfhgdgjfffigiahcbbhfbdcgjfbajhicdddjgejfhifehacicajeicicbdghgdgfcibghjfjggabggiejeghcgiigcaicbjbeeadfdbbgfcdihcdaiacdfighcaiddhiccdfhjcbhgeccigahjcdbigjcbjaid', 'zzz'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("Aabc\<Home>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Ax\<C-Right>Y\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['habegchjbhcfbdfggagcgfbghfjagdacabddhbjdgededgaadfcebecgeefcegjfebchfjihaciaigdffhigajeahe'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("j\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("3h\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("g0\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
call feedkeys("o\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha		delta		gamma	beta alpha	beta	alpha		beta	beta alpha		gamma		gamma	gamma	delta gamma	alpha alpha	beta	alpha beta		', 'fgfbhjebihgbjjdaiefibfjcehhchagejhcggiidhfjijjecdcchcaahiejfcehhifadfdcfbdfgddagjeecjbigabdiehjccgegaihbcdgibeghigfiibgj', '本é語語bcabcébcéé日日😀語😀é'])
let g:r = []
normal! gg0
call feedkeys("G\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A\<Right>\<Right>Z\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("gk\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['	zzzzzz 日xx yyzzz 日	', 'delta ', 'cdjigdgdgdcjafcjifcd'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! b
call add(g:r, Where())
call feedkeys("l\<Esc>", 'xt')
call add(g:r, Where())
call cursor(3, 40)
call add(g:r, Where())
call feedkeys("\<S-Right>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(3, 79)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['lambda mu alpha zeta', 'gdcebjbagdbbbjcihcjhdjebjdgbfbhefegehggeaegdabbgigggdhifhfhfhedidggfcbbadfhiccgjjdjjficfbaheiehadfiibhhecbbbcdgejeijadjhadaghfbajchfhehidhbdeeajcccgifeadfcaagjjdaghccigea'])
let g:r = []
normal! gg0
silent! normal! e
call add(g:r, Where())
call feedkeys("e\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 80)
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
call cursor(2, 80)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['afdecaicibjccgcggeeicdgiedcdbaedeeajiehagjdaegbcjbaehhjegigfdjecgjcdbgdedhhcddf', 'delta epsilon eta epsilon epsilon alpha gamma iota eta alpha kappa epsilon zeta '])
let g:r = []
normal! gg0
call cursor(2, 100)
call add(g:r, Where())
call feedkeys("A\<Right>\<Right>Z\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aabc\<Home>X\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! 30l
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
call feedkeys("\<S-Right>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x日 日日yyyyzzz', 'gam'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! 4gj
call add(g:r, Where())
call feedkeys("Aabc\<End>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vl\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' zzz	zzz	 xyyzzz	x 	zzz 日yy zzz yyxyyx	yyyyx日x日	xyy日yyyy x日日zzz 日zzz日日xyy yy   yy	  日x	yyyy  zzzx xzzz日zzzzzz xxx zzzyyyy 		日yyyyzzz日yy	zzzxyyyy  zzz日	   yyx	日		zzz日日yy日日'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 82)
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta		', 'ehdchjgjdhggebacjajhdddhaajidfdhfbjighecchfceiaebdachdfhcjceiihfiichcabeffbjedbb'])
let g:r = []
normal! gg0
call feedkeys("Aab\<Right>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<Right>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['語日日😀bc😀本日😀本bcbc日本abc', 'zzz'])
let g:r = []
normal! gg0
call cursor(1, 82)
call add(g:r, Where())
call feedkeys("A日\<Left>\<Left>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aabc\<End>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("i\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 81)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x日日', 'jcafgjfhagdccaacheee'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call feedkeys("w\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("x\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
call feedkeys("A\<CR>y\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
call feedkeys("Ax\<S-Left>Y\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['jde', '日aé'])
vsplit
vertical resize 20
wincmd w
let g:r = []
normal! gg0
call feedkeys("g0\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("g$\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("i\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Ax\<C-Right>Y\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['yy	xyy 	yyyy	 日x日x zzz		zzz		xzzz	yyzzzzzz	xxyy 	xzzz zzz  yy	zzzx x		xx	yy zzz ', 'yyzzz日 		日 xxx  yy	 ', 'gamma kappa zeta lambda eta epsilon iota theta beta kappa iota theta lambda beta '])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(3, 80)
call add(g:r, Where())
call cursor(2, 150)
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
call feedkeys("A\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("h\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Ax\<C-Right>Y\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta	alpha alpha		alpha ', 'lambda iota'])
let g:r = []
normal! gg0
call feedkeys("<<\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<S-Left>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("<<\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("$\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dji', 'beta iota zeta zeta ', 'gamma beta gamma mu theta lambda lambda alpha lambda kappa lambda mu lambda gamma'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! 100l
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
call feedkeys("A\<CR>y\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 82)
call add(g:r, Where())
call feedkeys("3h\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['zzzzzz	x 日zzz日x		日xzzz', 'feb', 'eps'])
vsplit
vertical resize 20
setlocal norl
let g:r = []
normal! gg0
call feedkeys("A日\<Left>\<Left>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aabc\<End>X\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
call feedkeys("A\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma		', 'yyyy', 'ggibdiacgdfdjifeajhffddeiehcgcfgjdcbdgehfaecegjbfifbiajecejjjhffghjegifjhfiagiddg'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call feedkeys("gj\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("gk\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("5|\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['語本本日ébc日😀語😀語a語ééa語😀é日日本bc語bc😀本日é😀本本日a本語本bc日本日😀語bcbc😀éé😀日😀abca語語a語語aébc本日日日日bc語a語', 'alpha		beta alpha	beta ', 'epsilon delta beta z'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call feedkeys("$\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
silent! normal! 0
call add(g:r, Where())
call feedkeys("l\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gfgcadicjhg', 'a日本', 'beta epsilo'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
silent! normal! ge
call add(g:r, Where())
call cursor(1, 81)
call add(g:r, Where())
call feedkeys("gm\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alp', 'heecgfgegff', '	zzz'])
vsplit
vertical resize 12
wincmd w
let g:r = []
normal! gg0
silent! normal! 10l
call add(g:r, Where())
call feedkeys("\<S-Right>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日yy日zzzyyx	x zzzzzz yy 日 x zzzzzz	日zzzzzzxx	日 日x xzzzzzzzzzzzz	yy   xzzzxx	yyx ', 'iota alpha zeta epsilon gamma iota beta kappa kappa delta eta epsilon theta beta delta lam', 'beta	gamma	gamma	alpha	beta		delta		delta beta		beta	beta	alpha		beta	delta		delta	beta		beta		alpha delta	alpha	beta		beta	'])
let g:r = []
normal! gg0
silent! normal! 3gk
call add(g:r, Where())
call feedkeys("i\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['icidgegcghgifafciaiedgafddhiefgdbjdababbfhfhfaghbjhcadcdebcgjcbebhheaigafaaihfbfjbhhjgcjdjdcfdhgfegaeghabbhejajbhjdcbhbgafgajijfhbdcaiieadggffheifccaidfhefadhiahcbdbjjccj'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("o\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("$\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 82)
call add(g:r, Where())
call feedkeys("A\<CR>y\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dajejchadfffciecebeb', 'yyzzz'])
vsplit
vertical resize 12
wincmd w
let g:r = []
normal! gg0
call feedkeys("a\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("j\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 150)
call add(g:r, Where())
silent! normal! gg
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gha', 'gagcehiiegdbbdhcjjjebefhiaeffdfdeggacgaadedidgddabcadiggeecacgeejibhagbcicgbggjhe', 'ébca😀é本a本é😀本bc日bcé語é日a本bc日bc日日語aa😀語a語語aé語bcabc語本日日é語a日語本日bcbcbc本本日語語😀a😀éé語日bc😀bc'])
vsplit
vertical resize 40
setlocal norl
let g:r = []
normal! gg0
call feedkeys("A\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("I\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aab\<Right>X\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['iota lambda', 'gamma beta		alpha alpha	'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call cursor(2, 40)
call add(g:r, Where())
call feedkeys("5|\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aab\<Left>X\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 82)
call add(g:r, Where())
call feedkeys("Aab\<Left>X\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['gefdeieeccfejbafifcb', 'é語bc日本ébcbc', '日日xyyyy x  yy 			zzz 	x日 zzz日	 xzzzx日日 zzz	日zzz日日		zzzzzz日日zzz	yyyy	 zzz日yy日 	yy'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call feedkeys("A\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("l\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("a\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zet'])
vsplit
vertical resize 12
wincmd w
let g:r = []
normal! gg0
call feedkeys("\<C-Right>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aabc\<End>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aabc\<End>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("2l\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
call feedkeys("Aabc\<Home>X\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['lambda zeta gamma epsilon eta beta kappa kappa zeta zeta kappa epsilon iota zeta', 'abdhhbhggda'])
let g:r = []
normal! gg0
call cursor(1, 79)
call add(g:r, Where())
call feedkeys("Aabc\<End>X\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['a😀語é本😀語bc😀😀本日日a本bcé日', ' 日xzzzzzzyy'])
vsplit
vertical resize 12
setlocal norl
let g:r = []
normal! gg0
silent! normal! 10l
call add(g:r, Where())
call feedkeys("\<S-Right>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Ax\<S-Left>Y\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['eggijfagjbcajafighhiebgibjhcdiicfgfdcfgcffbifediicdejjbeeddgbijaaabgabcjciajeiahbdfjefahigbbadjdfdcajfaeibeidjghiahijbjdibjjaiefjhfhdibdeadicgbcgahibaibifgdbgiibiecfdbicd', 'delta '])
let g:r = []
normal! gg0
call feedkeys("h\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aab\<Right>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aab\<Left>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<Left>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 82)
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['yyyyx xyy	zzz	xyy	yy', 'efdciacigiafeageiejagheafjajeefeigfdgegfihcacbhcdifgdceaibgeeiiadciefjijeigfjhe'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 80)
call add(g:r, Where())
call feedkeys("\<S-Left>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['gamma	'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
silent! normal! ge
call add(g:r, Where())
call feedkeys("Aab\<Right>X\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bfjhfejjajagefbfdbjd', 'lambda lamb', 'zeta lambda'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("l\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 82)
call add(g:r, Where())
call feedkeys("Aabc\<Home>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("g$\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A\<CR>y\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("I\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['日bcbc日語aé本本', 'gdj'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call cursor(2, 80)
call add(g:r, Where())
call feedkeys("\<S-Right>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<C-Right>\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['hjgfhbecbgaibjejbcfafhjjfgjhaabhfebacihdbiiggeccddcdjcgedhbegehcedebccifhjbfheegedjcbafhifcjaijbdgjcdbedebfaibjfjgbhcfgd', 'fdjbdjegcea', 'jhifbhjcjachdjijideicicdiehbegfjabhcehhhgjdiijfhhgfeiaidefcjhbcafegbbgadajdefbfdahgfcbaffbgbjdgecefhacidbcfdagabbgffhdfj'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("5|\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 150)
call add(g:r, Where())
call feedkeys("Aab\<BS>X\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['a本日é語本abc語😀日語é語語日本日bcé語ébc日😀a語日語😀a本語日本😀語日bcaébcé本日😀é語語語日é本😀a日bcaa語a日語a本a本本bc日本😀本bc', 'gamma	beta		alpha	gamma	delta		alpha	gamma beta		delta		delta	alpha	gamma		alpha	', 'beta delta gamma alpha	delta	gamma	beta beta	alpha	gamma		alpha delta		delta		alpha '])
let g:r = []
normal! gg0
call feedkeys("i\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aab\<Left>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aab\<BS>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A日\<Left>\<Left>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("g0\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['baj', 'beta	delta		'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("Aabc\<End>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("x\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aabc\<Home>X\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 150)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['日x日', 'alpha kappa kappa ga', 'hfbhaihgiebfdddheahfgdeieciiibjiegebjhjfaceebihfjhbjbjgcgbadijhafhjggbebegbiaiadegaffeeddgdfehbdffcbafedfffefhgddfaafbfejegdedicfddaaifgabbhfaeaachjfifbdijjjidgihffjaicef'])
let g:r = []
normal! gg0
call feedkeys("j\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("k\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日zzzyyyyyyyy日x日zzzzzz日	yy  yyxyyxyy	yy	yyyyzzzyyzzz日	日  日		zzz 日yyzzz	x日yy	x日x yy'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! g0
call add(g:r, Where())
call feedkeys("\<S-Right>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma	gamma	delta beta	'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call feedkeys("\<S-Left>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zeta lambda theta theta zeta theta mu delta mu epsilon theta zeta alpha eta gamma zeta theta gamma delta zeta mu iota mu'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("gm\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! gg
call add(g:r, Where())
call feedkeys("A\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
call feedkeys("l\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	zzzx日	xxzzzyyxyyxxxzzzyy日zzzyy		zzz   xxyy日yyzzzyyx	xxx	 日zzzyy	 日日yyxxzzz	x日zzz', 'delta delta	delta		alpha	beta	beta		gamma	gamma beta	beta	alpha delta	beta	alpha	'])
let g:r = []
normal! gg0
call feedkeys("gm\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("0\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("gg\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("g0\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['本語語本😀bcaé日éé日日日日日😀日bc'])
let g:r = []
normal! gg0
call feedkeys("2l\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call feedkeys("a\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gam', '😀bc'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! 60l
call add(g:r, Where())
call feedkeys("A\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A\<CR>y\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aab\<Right>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("0\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A\<Right>\<Right>Z\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['mu '])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call feedkeys("v\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("0\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
call feedkeys("g0\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['igd', 'beta	', 'iot'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call cursor(1, 40)
call add(g:r, Where())
call feedkeys("\<C-Left>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['hhgaaabdjhgcacffcefi', 'jbjagjhicafeegjjjifa'])
vsplit
vertical resize 12
wincmd w
let g:r = []
normal! gg0
silent! normal! b
call add(g:r, Where())
call feedkeys("vl\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("G\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A日\<Left>\<Left>X\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['gamma	gamma ', 'bet'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 40)
call add(g:r, Where())
call cursor(1, 150)
call add(g:r, Where())
call feedkeys("Ax\<C-Right>Y\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("<<\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("<<\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 80)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['delta eta t', 'kappa alpha theta ga'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("\<S-Right>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
call feedkeys("A\<Right>\<Right>Z\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['beta	beta		alpha	alpha		delta delta	beta beta	gamma beta		delta		gamma	delta	beta	'])
let g:r = []
normal! gg0
call feedkeys("A日\<Left>\<Left>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("a\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("v\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['lam', 'hddfaiaggiabdbhcfjijaahadbebceafbiadcfecdijbdaibbgfhabaaccejfajigbjdaejicihcgdhghhajifdbeg'])
let g:r = []
normal! gg0
call cursor(2, 80)
call add(g:r, Where())
silent! normal! gg
call add(g:r, Where())
call feedkeys("A日\<Left>\<Left>X\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['本é語'])
let g:r = []
normal! gg0
call cursor(1, 80)
call add(g:r, Where())
call feedkeys("vh\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['xx x  yy日   日 x 日yy日zzzx	xzzzzzz 日日zzzyyyy	日zzz xxyy 	zzzx日yyzzzx日yyzzzyyyyyyx日xyy zzz日yyzzz'])
let g:r = []
normal! gg0
silent! normal! 60l
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
call feedkeys("x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aiccebcdbbj', 'éé😀é本aé😀é😀本bcbcbc😀a本'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("g0\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aabc\<End>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("h\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("a\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['haj', 'kappa zeta ', 'ccc'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call feedkeys("h\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<Right>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['a語😀語é日bca😀本é😀a本bc本本é本é本語語bc語日😀本ééaé😀😀bcé😀bcé本é日😀😀bcé語日😀a😀bcéaaé本a本本日日本bcbc日bcé日', 'ifhcdfhjdfffjbihfhhdiahdifbfhgajbighejcegjieacjghfefgeihbaaicidabhefigbhbehgjhead', 'jhegbdjhihjecchiaafhddjgfbadaidejjhfiddbigbbacijhgggghahbfgdgaccaeajgfdiehjbgjd'])
vsplit
vertical resize 30
setlocal norl
let g:r = []
normal! gg0
call feedkeys("Ax\<S-Left>Y\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("2l\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 150)
call add(g:r, Where())
call cursor(2, 80)
call add(g:r, Where())
call feedkeys("Aab\<Right>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("b\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta	delta		delta	alpha	alpha		delta	gamma	delta	beta		delta	beta	beta	beta	gamma	', 'alpha zeta iota eta ', 'delta gamma	delta	delta	'])
let g:r = []
normal! gg0
call feedkeys("\<C-Left>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(3, 150)
call add(g:r, Where())
call feedkeys("vh\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Ax\<C-Right>Y\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("G\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['hhf', 'del', 'geh'])
vsplit
vertical resize 12
setlocal norl
let g:r = []
normal! gg0
call cursor(2, 81)
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
call feedkeys("v\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha	alpha gamma		delta	'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call feedkeys("b\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['語語bc語語a日😀日本語本語日語é語語本本aa😀本日abc😀é本本本本本bc語本bc本éé語😀語bc😀日é😀😀語語😀語本😀語é😀日本語😀日日語語aé😀語é😀本bcbcaa語日語bcéé😀é😀日語abc語日bc語😀日語日日é語語a日語😀😀本本', '語é😀語aaa語😀本bca語a😀語a本本😀日日日😀語日a😀語本😀語bcé本本語éé😀日aaaaéaa本本bca本bcbc本abc本😀日本語ébcabc日😀本bcéa日本語éa日éébc語a語本日éaaé日日😀aa日日éé本é本語é本本aaa本é本日😀本日éaaaa語語本a日本bc本é語日語bcaaaa😀é😀ébc日bc😀語本語日日日本éa'])
wincmd w
let g:r = []
normal! gg0
call feedkeys("2l\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['fgcdcijhcbe'])
let g:r = []
normal! gg0
call feedkeys("\<C-Right>\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
call feedkeys("e\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bca本a本日éa本日'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 40)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call feedkeys("k\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['eia', 'éa語😀日😀bc語語本'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
call feedkeys("\<Right>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma	', 'hhc', 'a日é'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call feedkeys("I\<Esc>", 'xt')
call add(g:r, Where())
call cursor(3, 40)
call add(g:r, Where())
call feedkeys("\<Right>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aab\<Right>X\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha ', 'ddf', 'zzz'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call feedkeys("gm\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 100)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
set cpo+=n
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
call setline(1, ['bet', 'gjhfaecfbhabbchdedggehfjggghjjeffeeeebcjdahaebacciebiajbcejgddchffjahcgehbaeficheadaejbeafddabgbgcjibidfaejigafdafciicha'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call feedkeys("A日\<Left>\<Left>X\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
call feedkeys("x\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("gm\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['abhceeaahddhecdhfhhc', 'gamma gamma	delta		alpha		', 'giaajdhhhhhaifbhcggidbefgfcaeficebbjeedfcihhfidegjbcjidhgbdeiehjeaihhcahgjchhieid'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call feedkeys("\<Left>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 82)
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
call feedkeys("vh\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bfe', 'yyyyxzzzyyxyy日 x 日x日'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
silent! normal! 10l
call add(g:r, Where())
call cursor(1, 150)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bgehbdijddghfbcddhcdhcjhfihagbcjfcffgfbjbibdeheaehbfdgdjfgjabbajiagfiabfccebcjfb', 'gamma beta	alpha	gamma	gamma gamma	beta	delta alpha beta	beta		delta	alpha		alpha	delta	beta	alpha beta	alpha gamma		delta		', 'zzzyyzzz	yyyyyy  zzzyy日yy日zzzzzz xxzzzyyx  zzzx zzzyyx 	xxzzzzzz	日x	zzz日日 zzz	zzz'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! j
call add(g:r, Where())
call feedkeys("v\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbaidbfjiiafbcjcahjfbgdadbjigaeacdjghaejjgbiedagjgdchhddgaddbechbegebeeighijhihdcgchhdegccaefdddeebbjfheeabfgfafaeehecde'])
let g:r = []
normal! gg0
call cursor(1, 150)
call add(g:r, Where())
call cursor(1, 82)
call add(g:r, Where())
call feedkeys("<<\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
call feedkeys("A日\<Left>\<Left>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A\<CR>y\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['kappa alpha', 'alpha	beta gamma		alpha '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 82)
call add(g:r, Where())
call feedkeys("Ax\<C-Right>Y\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Ax\<C-Right>Y\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
call feedkeys("w\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta	delta	alpha delta	alpha gamma		beta		alpha	gamma alpha	delta	gamma	beta	gamma	'])
let g:r = []
normal! gg0
call cursor(1, 100)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ifbjfeebabdcjhcidggjgfdafbeegjcggcajfhhcggdbebafihacfcccadbfeiiiibhedfidbaejidbjeeeiefjaigjaiejfdfgdbbbccheffeajgifccfic'])
let g:r = []
normal! gg0
call feedkeys("\<C-Left>\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
call feedkeys("A\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha		gamma beta delta	alpha gamma delta	gamma	delta		beta alpha	gamma beta gamma	'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! j
call add(g:r, Where())
call feedkeys("b\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aab\<BS>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("G\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['yy		yy	zzzxzzzyyx 	  	yy 日xx日yyx	日 yy yyyyzzzzzzyy日日日	zzz zzzzzz 	日xyy	xxx 		 日	zzz日x zzz日yy日zzz日 x xzzz	yy 日x	x日 日yy	xzzz'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("A\<CR>y\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("l\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("3h\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha	beta		gamma		alpha ', 'é本語aaabc日é日', 'dbf'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("G\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
call feedkeys("0\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("g0\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
call feedkeys("A\<Right>\<Right>Z\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['yy	日日	 yyx x	xyy yy日yyxyyxxzzzyy日xx	日	xyy	yyx日	x日yy	xzzz 	 zzz	zzz日zzzxx 日日 xx	', '語éabc語bcbcbcé語é本語本bc本本😀日😀bcéé本aa語bcaa😀bc日日本éaa日日日本😀語語bc😀日日bcbc😀é本éé日a😀bc本a日ébc語'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! e
call add(g:r, Where())
call feedkeys("Aab\<Right>X\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['a語a本bc語ébc日bcé語ébc語é'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call feedkeys("j\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("b\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma gamma	delta		delta		beta	gamma	beta	gamma	gamma		delta		gamma		beta		delta		delta		delta beta beta delta	beta	delta	alpha		gamma	gamma gamma	alpha	delta	delta		alpha	', 'é語é'])
wincmd w
let g:r = []
normal! gg0
call feedkeys("b\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Ax\<C-Right>Y\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("h\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['mu beta alpha kappa delta iota zeta zeta mu zeta mu gamma mu zeta gamma beta et', 'delta	delta beta beta beta		delta gamma		gamma		alpha	beta	beta		delta	gamma delta		delta beta	beta	beta	alpha		alpha	delta		alpha	beta	delta alpha	beta gamma beta	alpha		', 'gfjifjhbabjcccdcbdbbbebffjbiahfgjdeiejiechdbihibfiehhbffcjccdgbcfbfiffcichcbfagigbbaidaaacdccgabiadgefaeahjagegedhgifhjg'])
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where())
call feedkeys("gm\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
call feedkeys("A\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['😀語日本日éé😀日bcbcaa語é日bcbca日😀語本a日😀é語é😀😀本本😀本😀😀abc😀語語é日é日😀aa語a日日é😀本a語aaé日a😀語語bcé日日語bc本bcbc😀a語é日本本日😀本語abc本éééaébc😀😀a本abc日😀本😀日😀é語本a本日bcé日😀bcébc本本日本語a😀éa😀日bc😀a語語a語語bcé日a日😀ébcbcéé語'])
let g:r = []
normal! gg0
call feedkeys("o\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
call feedkeys("I\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha	beta alpha alpha beta		gamma alpha		gamma gamma	alpha		alpha	delta gamma		beta	'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("A日\<Left>\<Left>X\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
call feedkeys("A日\<Left>\<Left>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("2l\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
call feedkeys("Aabc\<End>X\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zzz', 'jigegdfcdhdadiaddjbj'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call feedkeys("A\<CR>y\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A\<CR>y\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['beta	'])
wincmd w
let g:r = []
normal! gg0
silent! normal! gM
call add(g:r, Where())
call feedkeys("2l\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
call feedkeys("v\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("$\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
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
call setline(1, ['zeta iota lambda mu beta mu zeta lambda iota iota beta iota theta zeta alpha alp'])
let g:r = []
normal! gg0
call feedkeys("gk\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A\<CR>y\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("0\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta gamma alpha		delta gamma	beta		delta		beta	delta	gamma	beta		gamma	delta		', 'jeedhgghcibjfchdcbdejhfhddhbbabfejbieefgeiabebjdjhccfcdajaedfafbdcdbjhghfijjhhd', 'ébc語é日😀a日éé本😀bcbc日bc日éa日éaa日bc語😀日a😀😀😀日é本語aa語éaa語bcaaa😀bcbc日日abc本語é😀日bcabcé本日😀éa😀'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys(">>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("5|\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 81)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日éaé語本bcaé😀😀bc語日abc語', 'delta alpha	delta		beta	'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! 60l
call add(g:r, Where())
call feedkeys("Aabc\<Home>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("5|\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma kappa delta gamma eta iota kappa delta lambda alpha iota iota iota zeta del', '日	 x日x	x	xyy'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call feedkeys("Ax\<S-Left>Y\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! gg
call add(g:r, Where())
silent! normal! 0
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
call feedkeys("e\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['本本語本語abc😀aa😀bcé日日é😀😀', 'beta	delta delta	delta		beta alpha		gamma	beta	alpha	beta	gamma		delta		delta		alpha	', ' 	 	zzzx	日xyyyyx		xxzzzzzzyy日x	日日zzz	yy	zzzxxxyyyyzzz日zzzx	zzzxzzz日 x	x	zzzx zzzxzzzxzzzzzz 日yy	xzzz	 xzzzx日zzz日x	yy 		yy yy日日   x			yyyy zzz日xx	 日 yyx	yyzzzyy yy yy xyy	'])
let g:r = []
normal! gg0
silent! normal! 3gk
call add(g:r, Where())
call feedkeys("b\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vh\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<C-Right>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cjjfaaiejhe', 'theta zeta delta epsilon zeta epsilon alpha eta kappa theta zeta mu iota lambda delta delta kappa iota alpha lambda lamb'])
let g:r = []
normal! gg0
call feedkeys("i\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aaaabbafjfh', '日x	zzzzzz		', 'yyxzzz	日 zzz'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
silent! normal! G
call add(g:r, Where())
call feedkeys("A\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vl\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! 30l
call add(g:r, Where())
call feedkeys("\<C-Right>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("l\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['cjedjgebdhe'])
let g:r = []
normal! gg0
call feedkeys("2l\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<S-Left>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aab\<Left>X\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['x日yyyy日	x zzz	yy yy  xxyy yy	日yy 日x zzz 		yy日zzzxzzzzzzyy日x	日	zzz	yyyy	x	zzzyy yyzzzxzzzxx'])
vsplit
vertical resize 30
setlocal norl
let g:r = []
normal! gg0
silent! normal! b
call add(g:r, Where())
call feedkeys("<<\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vh\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Ax\<C-Right>Y\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zzz', 'zzz日	yy	yyyyzzzyy日 yy', 'a本a本日本aa語本é本bc日語本aabc日😀abcbcé語bc日本a語語日éa😀é日日語bca本a語éaéabca😀😀é😀bc本語語語bc日日é語é語é本語日'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("Ax\<S-Left>Y\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aab\<Left>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aab\<Right>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("j\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['gdggbfheidfcbejacjjggdfhgcffbfeaddbigibdccfafafggjjicdahcifjjhabeibbhbhidjhfahjfbafaafjfddgdhgcbjiifijahgdbjfgfdigbhhfjdbfaieccijjhjaiacjgheefdfieibaeeajiafaeghgjfjddjiea', 'delta	alpha	beta	alpha	'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("vh\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aab\<Right>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aab\<BS>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("h\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("gm\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['eta gamma theta mu g', 'lambda mu kappa mu t'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
call feedkeys("h\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['gamma delta beta	alpha delta	delta		gamma gamma	gamma	delta		gamma		delta	delta	delta	', '	yy	 zzzx	zzzyy	zzz '])
vsplit
vertical resize 40
wincmd w
let g:r = []
normal! gg0
call cursor(1, 79)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
call feedkeys("5|\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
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
call setline(1, ['	xzzz'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call feedkeys("gj\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aab\<Right>X\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ébc😀本😀日😀a日日日a😀本a語bca'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call feedkeys("Aab\<Right>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<Left>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<Right>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vl\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['bjeiaaiaigh', '	zzzyy zzzxzzzxxxzzz日 日yyx	 zzzyy zzz日yyx	zzzyyyyxzzzzzz日 zzz  zzz	x	yy	zzzx日yy日日日zzzx日xzzz'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call feedkeys("\<S-Left>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("gg\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("g0\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("0\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['zeta beta epsilon theta delta epsilon alpha kappa beta kappa theta delta epsilo', 'hhaaacjjabjchaciegajjiagdeaeaaidhcaddabifijjacghababcciicbghhefhjgfibaaffhhbcaijc'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("Ax\<C-Right>Y\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
call feedkeys("\<C-Left>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['icfahfejcai', ' yy	 日yy yy	zzzyyzzz'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call feedkeys("vh\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("o\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aab\<Right>X\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' xyyzzzyyzzz	yyzzzzzz	日yyxyyyyx 	 xzzzxyy日 yy	日zzz  yy日日x	yy日yyzzz	 yyyy	xyyyy	yy日yyzzzzzz', 'alpha		beta		delta delta	gamma	gamma	beta		delta		beta	delta		gamma	alpha	alpha	delta		'])
let g:r = []
normal! gg0
silent! normal! 30l
call add(g:r, Where())
call cursor(2, 81)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['xyy xyyzzzyyzzzx yy	xzzz日zzz 日	zzzzzz 日		日	xxyy日	日 zzz	x	xzzzzzzyyxzzzxzzz		zzzyy', 'beta beta	delta	gamma beta	delta beta		alpha	alpha	alpha		gamma alpha		delta alpha '])
wincmd w
let g:r = []
normal! gg0
silent! normal! g^
call add(g:r, Where())
call feedkeys("A日\<Left>\<Left>X\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ffcegjdfedafjhighfdi'])
vsplit
vertical resize 20
setlocal norl
let g:r = []
normal! gg0
call feedkeys("Aab\<BS>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("g0\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aabc\<Home>X\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 150)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set cpo+=n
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
call setline(1, ['日zzzx	yy	   		xzzzyy', 'effjfefejcg'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("2l\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("x\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("v\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("l\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
call feedkeys("<<\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['yy日zzz 日 yy日	yyzzz日x	日日 	xzzz日xyyyy	 zzz zzz xxzzzyy  	x	 zzz日日 	  	x yyzzz日日 x	日x	zzz日yyzzz	zzz日yyyyzzzx日zzz	yy  yy 	zzz yy x zzz日	  yy日x		x	yyxzzz		 日	  yyzzzyyx zzz x ', 'eps', 'mu delta theta eta alpha beta eta theta iota eta alpha eta lambda alpha zeta mu '])
let g:r = []
normal! gg0
call feedkeys("Aab\<BS>X\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(2, 81)
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
call feedkeys("g0\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['iicbefihjgcgjehbffhdbhafbdheddcedhdijhdgjgjadjjhhagcbcccjfidcjieahidjjeddeedhhbgd'])
wincmd w
let g:r = []
normal! gg0
silent! normal! 60l
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
call feedkeys("o\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A\<Right>\<Right>Z\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zzz	 yyzzz	zzz日 	  日 zzz 日日yy日 日zzzyyxzzzyy x日zzz		xx 日		  zzz日yy	yy	 		 yy日日   ', 'cdiabieecfg', 'bbgbfgffdcihbbbeaicajggidicgiicgbcbdbefcjdghhgbjgeciehchddcbjaejcdcbdcbebecaehibj'])
vsplit
vertical resize 30
wincmd w
let g:r = []
normal! gg0
call feedkeys("A\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
call cursor(2, 150)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cgabeichaaj'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("j\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("o\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
call feedkeys("b\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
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
call setline(1, ['jdebihbhgfahefhjeaac'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! gj
call add(g:r, Where())
call feedkeys("\<C-Right>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aabc\<Home>X\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日zzz 		zzzyyzzzx	 zzzzzz日zzz x	x日 zzz x日yyyy	yy		zzzxzzzzzzyy日yy x	日x  zzzyy			yy日zzzxyy 		zzz	xzzzzzz 	 xzzzxyyzzzxxzzz'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! G
call add(g:r, Where())
call cursor(1, 82)
call add(g:r, Where())
call feedkeys("a\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aabc\<End>X\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['bcegigffjhc', 'agbagdegdjeajijdceag', ' 	 yy 	 日 日	zzzx zzzyyzzzx日	xyyzzz 日日x	 yyzzz日zzz  日  	yy日日zzzzzzzzz  zzzx日xyyyy'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("5|\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aab\<Left>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("I\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha	alpha	alpha		beta	delta delta beta beta	beta gamma	beta		beta	delta	alpha		delta beta	alpha	alpha gamma	alpha		alpha	'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! 30l
call add(g:r, Where())
call feedkeys("g$\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['gfgidjeifddffhabcffiaihbffjgfijaaffhbfiigfjhhadfefijeacaeigdjgejjchjgdcjajddiddgbieaaahggg'])
setlocal norl
let g:r = []
normal! gg0
call cursor(1, 150)
call add(g:r, Where())
call feedkeys("\<Left>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aabc\<Home>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['jcageagbbeigfejfcjhhfecjdicaccfhbdbeihidhgdfgfafhjcacibehbbgjjacihgbfaieggieheicbaaajaedja', 'eps', 'xyy日 zzzx日x日zzzzzz	   日 yy xyyx	日	日zzzzzz 日	xxyy日xxzzz		yy		日	yy	  yy	日zzz	xx	xzzz'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! G
call add(g:r, Where())
call feedkeys("gg\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Ax\<C-Right>Y\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['hcgjihjfbghabccffeigjbhidaecbfhdfbfiggiaffejcbeeibhbgdecbdafbgjhhejdaeejdghbcabgeijdhjidci'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call feedkeys("A\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta	delta		', '語語😀語😀日é😀😀a本語ééébcbc日', 'é日😀本😀本bca本😀本本本é本本本bc'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where())
call feedkeys("g$\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
call feedkeys("k\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['bdb', '日a😀bca語éaa日😀語日a語本😀語😀a日日bc日abcbc本bc語é語bc😀日😀日😀aé日a語😀語😀é😀bcébc語😀😀本日😀本é😀本😀語本bc語😀😀本a語bcbc本本日a語bc本本ééé語😀語a本bcbc本aéé語é本語語日é日a語éé😀語éé語本日語語本bcbc本本語😀😀😀a本é語😀日語日日a本bc日ébcabc日語éé日語本日é', 'gamma gamma	gamma	alpha	delta	gamma		alpha	alpha	beta	alpha	beta		gamma		delta gamma beta	alpha gamma beta	beta	alpha		alpha	delta		beta	beta alpha		alpha		gamma	delta alpha	'])
let g:r = []
normal! gg0
silent! normal! gk
call add(g:r, Where())
call feedkeys("v\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
call cursor(3, 40)
call add(g:r, Where())
call feedkeys("2l\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 100)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['fgafbhffjehdfaajibdhbibbdhehhdhbaaficaigifadghidcjfdhbiadddcdjijaaadjhegecacjeccibcfabhhgidegfdjbideibjebeajhcfeegajhhjd'])
let g:r = []
normal! gg0
call cursor(1, 80)
call add(g:r, Where())
call feedkeys("vl\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("G\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("w\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A日\<Left>\<Left>X\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['feadaggdehbebcigejbh', 'dif', 'ébcéé😀本本bc本本日aé日é日😀日'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("w\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("e\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['😀a😀本語日😀日😀bc語本語本a😀日語é', 'mu mu zeta '])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call feedkeys("A\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A\<CR>y\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aab\<BS>X\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['eta theta theta mu g', '日yyxzzz	日 	  日zzz zzz', 'dfb'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! 3gk
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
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
call setline(1, ['alpha	beta	'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call feedkeys("\<S-Left>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vh\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("g0\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("gm\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aabc\<End>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A\<Right>\<Right>Z\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['😀😀語本語本日本bc語本aé語bc本😀a', 'aha'])
vsplit
vertical resize 20
wincmd w
let g:r = []
normal! gg0
call cursor(2, 80)
call add(g:r, Where())
call feedkeys(">>\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
call feedkeys("e\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("b\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma delta	beta	delta		', 'x日zzz'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 100)
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
call feedkeys("l\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bdifhgdaghfffiichjhgbifagfjfahhjiidgiaafddibjficgfjajaeecebhbbfcejgiiihbeceiedjcagffcjiebfijehjbabecdfdgiadffbaiajhijcdf', 'xx ', ' 日日zzzx	 xyy	日x日zzzzzzzzz	x	yyx日日	zzzzzzxzzz	zzz zzzyy	 xyyx日yy日日yyxx	yyx	  yyzzz'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("\<S-Right>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("o\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
call feedkeys("\<S-Left>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['😀語本bc日bcééaa本😀😀日語bcbc語本語a語bca本😀日日語bc😀bc😀本bcé😀😀😀本本bc語本日aaé日語bc日ébc語😀本aéaa語語語aa本語本bcé本é本語aaa語bc日本bcébc本語日a日a語éa日éé語é語é日😀aa'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("a\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 150)
call add(g:r, Where())
call feedkeys("l\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aab\<BS>X\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['yyyyyy日 xyy yyyy  zzz 	yy   zzzyyx	zzz x日	日xyyxx日	zzz x日x			zzz   yy zzzzzzxzzz', 'delta gamma	alpha alpha	gamma beta alpha		gamma	alpha	gamma delta	gamma		gamma		', 'zeta theta alpha delta eta kappa gamma theta eta eta eta gamma zeta delta gamma'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 40)
call add(g:r, Where())
call cursor(3, 2)
call add(g:r, Where())
call feedkeys("\<S-Right>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aabc\<Home>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("o\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['iota gamma theta lambda gamma delta delta zeta alpha iota alpha epsilon mu kappa '])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call feedkeys("0\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Ax\<C-Right>Y\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['beta	beta		delta	beta	delta	gamma		alpha beta	delta	beta	delta	delta	delta delta	alpha	alpha	'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("Ax\<S-Left>Y\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("e\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("i\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['語😀a😀😀bc日😀a日日a本日bcé本a日日😀本é語語語bc語ébc日é😀語日本日bc語bc本bc本😀aébc語a語bc語a日本本bc本語bc語語😀é語本bc語😀語本日😀aa語😀語bcbc日😀😀é日本aabc語語語語😀é語語é語é語😀本bc😀語😀😀😀bcbc本語éa😀abc😀本語aé日a本本語😀日😀本a日bc😀語😀本日語日本本本日本bca', 'epsilon kappa alpha ', 'alpha	alpha	beta	gamma		gamma	delta	gamma alpha		gamma	beta	gamma	beta		gamma	beta		'])
let g:r = []
normal! gg0
call feedkeys("j\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
call feedkeys("Aab\<BS>X\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	zzzyy日			yyxyy	 yyx', 'é本bc語ébcaébc本bcébca日'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 79)
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['alp', 'abd'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call feedkeys("\<S-Left>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aab\<BS>X\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
call cursor(2, 150)
call add(g:r, Where())
call feedkeys("\<S-Right>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['efadhjafafjghhhfadbccfcfbacdfiidcdgeebiddccegbjhjficehecgcabdhahaeajhbbfjebebdfdcibbfajgifhigghhedggjfdcefffjgjjijabgibj'])
let g:r = []
normal! gg0
call feedkeys("Aabc\<Home>X\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 81)
call add(g:r, Where())
call feedkeys("e\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['alpha epsilon theta iota kappa alpha delta kappa gamma zeta theta mu zeta lambd', 'hjhihhfjfhgjfhachjcjbcdfjigdfdcgegfhbbaffffddddaigehjbbjifigidfacfghegbiggecdghd', 'fci'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("\<C-Right>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vl\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta		delta		alpha ', 'lambda delta alpha t', 'theta delta epsilon beta lambda eta kappa epsilon alpha mu kappa mu lambda mu e'])
vsplit
vertical resize 40
setlocal norl
let g:r = []
normal! gg0
call cursor(1, 100)
call add(g:r, Where())
call feedkeys("3h\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
call feedkeys("g0\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("5|\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bcbc語語日本日本é本日日😀日bcabc日語😀本bc日bcé😀bc本本語本😀😀😀é語本語éé日abc日bcaé語日日本本日日😀bcbc語aéé語bc本éaéaa本本ébca日語a日é本abc😀a本é語本語語bcé語bcbc語語本abc日😀a本本語本ébc語😀日本😀a😀aa😀é語a本ééaé本aaéa日日bcaaéa本本a語日aa語😀aa', '日語本😀ébc語é😀語語bcabcaé😀ébcabc語本語本bc日😀日é本abcaa😀bcbc語本本本a日😀日a😀本bc語é語本本本本日bcéa😀語é😀日bc'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! k
call add(g:r, Where())
call feedkeys("gk\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
call feedkeys("3h\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['iota mu kappa delta mu mu beta delta lambda zeta gamma lambda epsilon iota kappa '])
let g:r = []
normal! gg0
call feedkeys("A日\<Left>\<Left>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("gj\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['語語日bc日bcé😀日日語日本bc😀abcaa日😀a語😀日é日語本日ébc😀😀語日bc本日a語é😀本é語日é日語é語本bc日bc本本éé日😀語語éa語bc😀日', 'gfaccghhaahicececaijaedahadcagfdjecgigidigdedidhbbfhfeggjbhciehbhiijbgbjfffheie'])
let g:r = []
normal! gg0
call feedkeys("A\<Right>\<Right>Z\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("g0\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['delta	delta	', 'bdajecbeacbfdhcfibecejdiedigibjideajiaafiahccahjcagdegfcaedhgjgdfjidghjeghcefhghdgjiacaghhachjigijdhgaeebhfiicddigeheeef'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
call cursor(2, 100)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['jcehbghgjcbjegbdfeffgdcgjhejfjbbddjahbjcaiaebbhidjdeaedagegjfddahadjahibgiafhdajh', '  yyyyzzzyyyyxzzzx	     x日 zzz日yy	yyyyxzzzzzz	 日x xxzzz	zzzzzzyy 	zzz 	日	日 x x日	yy   yyx zzz'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call feedkeys("gj\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 82)
call add(g:r, Where())
call feedkeys("j\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aabc\<End>X\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['語ébc日日😀日aé日é本a日😀é語bc', 'hjbhijhhdihbecgbjbie'])
setlocal norl
let g:r = []
normal! gg0
call feedkeys("g0\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys(">>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['	日日yyyyxx 	'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call feedkeys("A日\<Left>\<Left>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 150)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha alpha theta mu', 'delta	beta		delta		beta	'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call feedkeys("G\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aabc\<End>X\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
call feedkeys("\<S-Left>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aab\<BS>X\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cgdgjegcfjdifjccehhhjfcfhhhjaddafafaadfcjcdeefediedgbihgiajbddjijbaccihfbeegghdbhfijbgbfbd', '😀語日語語日語日a日bc'])
let g:r = []
normal! gg0
call feedkeys("vh\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("k\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aab\<Right>X\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 82)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['lambda delta kappa iota alpha beta kappa alpha mu beta eta alpha zeta mu eta gam', 'gamma		gamma		beta	delta	alpha	alpha		alpha		gamma		delta	delta gamma beta		delta		'])
let g:r = []
normal! gg0
silent! normal! e
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
call feedkeys("3h\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 150)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  x 日zzz	zzzyy 	zzzxzzz日yy	zzz	yy	yyzzzzzzyy	x日 x日x 日zzz	 yy日 xx日yy日zzz日日	xyy zzz', 'delta theta mu epsilon mu gamma delta alpha iota kappa gamma alpha zeta zeta gamm'])
let g:r = []
normal! gg0
call feedkeys("A\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("j\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("h\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("b\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys(">>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['iot', 'gcjghjciagihhgecbccd'])
vsplit
vertical resize 12
setlocal norl
let g:r = []
normal! gg0
silent! normal! G
call add(g:r, Where())
call feedkeys("5|\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['é語😀éa本語bca語bc😀a本a😀😀é語bc😀a本日a😀日a😀😀語a本語本😀😀éé本aé😀😀😀aé本aaé日本a語a😀語aé日日本本éa本日語😀本日bc語本日'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("A\<Right>\<Right>Z\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<Right>\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['iota theta delta theta lambda lambda beta beta delta kappa eta alpha alpha iota iota delta', '	zzzxx xzzz'])
vsplit
vertical resize 30
setlocal norl
let g:r = []
normal! gg0
call feedkeys("Ax\<C-Right>Y\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("<<\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['本😀本é😀aaé😀語語bc😀é日本😀a本é本日a本日日😀本ébcbcé日語本本éa本日日bc😀a語bcé😀😀bc日éaaé日é日日本aébc語語日本bc日a本本é😀bcbc本a日abc本日😀本日bcbc本é日😀😀éé語😀日語😀é😀本😀語bc😀😀aé本語本日語a日😀abcé日é本bcbcbc本本é日ééé日😀a😀a日ébca日日語a語a本é', 'lambda eta mu lambda beta delta theta gamma theta epsilon iota delta eta mu zet'])
let g:r = []
normal! gg0
call feedkeys("o\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("i\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("e\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['zet', 'zzz 	  			yy日zzzyyzzz'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys(">>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 79)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  x	zzzzzzx	 yy xyy	xyy zzzxx日xzzzzzz日  zzzzzzxx日	yyyyyy zzzyyyy	 xzzz日yy zzzyy', 'a😀ééa語a語語日日本😀😀éabc本a日bcé語bcbc本語bc日ébc😀日é😀😀ébcbc語語語日ébcéé😀bc😀語bc本日語a😀😀😀本本éé本é語語bc', 'lambda gamma beta ze'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call feedkeys("g$\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! 0
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
call cursor(3, 40)
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
set cpo+=n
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
call setline(1, ['dfcffhiceachhccbhiagdeiahbciabaabfhebejddgeehfecdbejfbdbgbihihffigjabhjhcagffgc'])
let g:r = []
normal! gg0
call feedkeys("Aab\<BS>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<Left>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("o\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
call feedkeys("\<S-Left>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("j\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['fhhcgieehfdgfahchjidcjjejcdagdchgbhbcjfgacgcedcadihbhhffbfidjbbedjhcdfiibdihgha', 'é本😀é😀😀😀bca😀日日語本é😀é日bcbcé日語本日é😀日日語abc日語本é語😀aébc日a日é語😀bcabcébcbc本😀bcbc😀a語😀本ébc日語本bc', 'alpha	gamma	gamma	gamma		gamma delta	gamma	gamma		delta	alpha alpha	delta	beta		'])
wincmd w
let g:r = []
normal! gg0
call feedkeys("o\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vh\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aab\<BS>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("g0\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['beta	alpha	gamma alpha	delta		gamma	beta delta		gamma	gamma		delta		beta		delta	', '	zzz日	xyyzzz xyy日日zzz 日zzzyy日zzz 	 		日yyyyyyyy	 x日zzzzzz	  日	  yy	xyyxx日日yyzzzyyyy zzzx	zzz', 'zzz	xyyxzzz日xx yy日x日yyzzz zzz zzzx日日	x xx日x 	yyzzz日x日 日x	xyyzzzyy日zzzyyyy yy x日	x 	日	日yy yy x yy日yy	zzzx 	xyyyyzzz日 x日yyyy			yyyy日	 日日xyyyyzzz xxx		日日zzz日zzz  yy xzzz 	日 '])
let g:r = []
normal! gg0
call feedkeys("G\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("0\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vl\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ééébca語😀a語😀é語語é😀日😀😀本本語aa😀a語ébca日日bcbcéa日日bcbcabcaaé語本bc語a本bcbc日語語語本a本é本語bcé😀éa😀本', 'aeabidcdhbgfecdhegadiciafdiheccifgibdcefadbdedijchjeaafeeijdhdbjdebfhgdfjfdjbgiefgfgbdjfgh'])
let g:r = []
normal! gg0
silent! normal! g^
call add(g:r, Where())
call feedkeys("a\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("i\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 82)
call add(g:r, Where())
call feedkeys("gg\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
let g:r = []
normal! gg0
call feedkeys("Aab\<Right>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Ax\<C-Right>Y\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vl\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<C-Left>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aab\<BS>X\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! gg
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日日本語語本😀語日bc本bc😀bc語語本éaa😀😀本本語本aa😀éa日日語語本bca日éé😀bca語日aé😀bc😀ébc日本本ébc本ébc本😀😀bca語語語', 'aejgfcjbgdjefcghdadf', 'delta		delta	delta		gamma		gamma		alpha gamma		delta	delta	beta		gamma	delta beta	'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call feedkeys("gm\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aabc\<End>X\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aéa語bcaééa😀éa日日a語日a本日日😀日😀本bcé本日語語é日😀本😀語a語bcbc語a日本bc本本本a語日日😀日ébca😀日bc本語😀日本a日😀本😀本本😀', 'dhefcheifeeciffdggiedecedbhbfddcbjfdgbjdeefgghfghjeaiegajagcheggfjghcjcdhaijbjh', 'lam'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("w\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A日\<Left>\<Left>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<S-Left>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbahcbgiihfdagdibdcchfacedgafciibdeeefffbeebegdhbihciffefdhehjiaiddechahgfcighb', 'zzz'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call feedkeys("Ax\<S-Left>Y\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<S-Left>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("gj\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta epsilon iota beta theta eta zeta delta gamma epsilon epsilon theta theta kappa kappa mu epsilon zeta kappa beta delta gamma theta iota iota epsilon eta delta delta ', ' 日xzzzyyyy x	 zzz日zzzyy 	yyzzz	日zzzx  日zzz yyyy	xxxzzz	zzzyyzzz日	日  xxzzzxzzz日xx'])
let g:r = []
normal! gg0
call feedkeys("G\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aab\<BS>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日é語😀日é😀a日日aébc語日aé😀bc日本a語語é日bc😀日本é本aé本語bc語本bc日😀éé😀é日語é日本本語😀é😀語本日😀語bc語日本aa日本bcé😀😀éa本éé😀語本a日', 'fdcjggjejgdfdiaifbiefdfhebfieegjefcehaghecfefjheibbcgiecehjagfhabhcgcgjfcdacfgjda'])
setlocal norl
let g:r = []
normal! gg0
call feedkeys("l\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['chd', 'yy日x	zzz日x日'])
vsplit
vertical resize 20
wincmd w
let g:r = []
normal! gg0
call cursor(2, 80)
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['xyy', 'hibddhcafdfhecjcefejgfhdccdjacgjfcijfafiifejehfdfeghdhbddiacghicdhdcijdfiedgbedadhadcfejefiacccejfidbbhcijjhecgajbjfaaje'])
wincmd w
let g:r = []
normal! gg0
call feedkeys("k\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
call feedkeys("vh\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("0\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['theta mu alpha delta zeta delta epsilon delta kappa lambda alpha lambda zeta delt', 'djghdhhfiec', '😀語é😀語日語日日é😀bca😀語ébcbc😀é本bc日bc😀語a😀aéaé日é本😀本日日日語本日😀😀語語日語語bc本語😀😀日😀a😀bcaaé語本日bc😀aé本é'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 100)
call add(g:r, Where())
silent! normal! 30l
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta	beta alpha	alpha		gamma		delta delta	alpha	beta		delta		delta	delta	delta	gamma		'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("x\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A日\<Left>\<Left>X\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
call cursor(1, 82)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bc本日😀日é本éé日éaa😀ébcé日本a😀éa語日bca日語bcéaa😀本é語😀日a日本é語bca語😀日😀😀本日語bc本😀😀日a本bc語é😀bcaa語bcaéa😀a日本😀日a😀é日a本bc😀😀aa😀本bc😀語日本bcébc本語bcbc日', 'alpha	delta alpha		gamma delta beta delta	beta		beta	alpha		delta	alpha	beta		delta	'])
setlocal norl
let g:r = []
normal! gg0
call feedkeys("Aabc\<Home>X\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
call cursor(2, 79)
call add(g:r, Where())
call cursor(2, 81)
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
call cursor(2, 150)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zzz日yyyy日yy'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call feedkeys("<<\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("a\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aabc\<End>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("i\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("v\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gjf', 'alpha beta		alpha	alpha delta		alpha gamma	alpha		gamma		beta	alpha	delta	delta	alpha		delta	delta		alpha	gamma	delta	beta		delta	beta	gamma		beta		gamma beta beta alpha	'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("Ax\<C-Right>Y\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['baeggfecdgbffcbfbcdgchjchhecjibdfchhjjbjajddjjdjiedidbieaieaehdhhidigihabigaedheagfgfabbadedgefjcfbijbddfacdbhddebfijieafigggfhacfdjgagibgcaaacbgccifcfaejebcaigjicigcgcfa'])
wincmd w
let g:r = []
normal! gg0
call feedkeys("5|\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
call feedkeys("e\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("j\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aab\<Left>X\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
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
call setline(1, ['zzzxyyyy 日zzz', 'beta	beta delta		', 'zzz'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("j\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vh\<Esc>", 'xt')
call add(g:r, Where())
call cursor(3, 79)
call add(g:r, Where())
call feedkeys("A\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("o\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dggdebjdcjjdhidafefa'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 82)
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta	gamma	', 'zzzx	 		日日日'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("b\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("b\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("0\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aabc\<Home>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<Right>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['yy日xyy zzz   yyyy xzzz'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("\<S-Right>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys(">>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<Left>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
call feedkeys("w\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['fdfcdchdecejfgheabeiiggbghjifijcibadebfcbcjddhdaecaaacjdfgagfcaeaijhagiidafgcehfibehggjhbebechaaghchifjbcbjbddebihcbadhf', 'yyzzz'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! b
call add(g:r, Where())
call feedkeys("gg\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
call feedkeys("<<\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta alpha beta eta', 'ijj'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! gg
call add(g:r, Where())
call feedkeys("3h\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("gj\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("gj\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['é語bc語😀本😀😀😀😀abc語語語😀日語日bcé語日本a本bcé日😀😀😀😀a語bcbc日bc😀😀a😀abc語é語語本bca語😀ébcé本é語😀a本日a本日日éa本'])
let g:r = []
normal! gg0
call feedkeys("\<Right>\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
call feedkeys(">>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("G\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("2l\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aab\<Left>X\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['fjdajibadgaiijddhbdh', 'gamma '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! 30l
call add(g:r, Where())
call feedkeys("A\<CR>y\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("gm\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("k\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aabc\<End>X\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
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
call setline(1, ['gamma epsilon lambda kappa lambda alpha eta beta alpha beta gamma epsilon gamma eta gamma theta alpha kappa eta beta zeta gamma kappa alpha iota delta delta delta epsilon', 'delta	', 'cdgfgdgajbdfiehbicibcfjjgehcjhefbbeccddghaiagfafeiggfjaibaafhidehjbiabgdcgdhggab'])
let g:r = []
normal! gg0
call feedkeys("gk\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("o\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
call feedkeys("gm\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
call feedkeys("Aabc\<End>X\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['iagddgibach', 'delta	gamma	', '日 	zzzyy	zzz'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("gk\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
call feedkeys("$\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ggfjgdiejia', 'bc😀語😀😀bcbcbc😀bca😀日a😀a語abc日本本abcé😀本éa語😀abcéa語😀a😀bcbcabcé😀語語日日日a語本bc😀aa😀bcbc語bc日日本😀é語日日😀é😀語bc'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call feedkeys("Aabc\<End>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("j\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta eta alpha alpha delta gamma eta theta theta eta delta eta alpha kappa zeta ', 'beta gamma	beta	delta gamma	delta		delta alpha	gamma	alpha	alpha	alpha	delta	alpha ', 'bc日日日日語語本語本日a語aa本日bcéé日bca語éaé語😀a日abc語日😀é本日abc本ébca日bcé本語日bcbc😀語語a語bc😀ébcé日bc本ébc'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("Aabc\<End>X\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
call feedkeys("\<S-Right>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['zzzxzzzxx	xyyyyzzzzzzzzz  x日日yyyyzzz	日日日yy日zzzzzzxyyx xzzzxyyzzzzzzx 	  日  xzzz	yy', '😀語日abcéé😀é日bca本a日本😀語日本bcbc語本bc本😀本😀日bcbcbcé語bc日é本日😀語bcbcaé日本😀日a語語é😀語本😀語本本語日本aééé'])
let g:r = []
normal! gg0
call feedkeys("A\<CR>y\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
call feedkeys("3h\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Ax\<C-Right>Y\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aceggdeejebcdhhbeadjiefcfhhhfchieefedcjhgfjahcjgeafeefjdeijdjfgjedbbefdiiaedbdeeiiigccdfjbjjifhcgajhddeceeihffdfegaaeieg'])
setlocal norl
let g:r = []
normal! gg0
call feedkeys("gk\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("k\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
call feedkeys("3h\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['xyy	zzz xyy日x 日xzzzxzzzyy	日日 yyyyyy	yy日xyyzzz日zzz x	xxxyy  yy日 日 zzzzzz	日yy	yy	日yyxx	日	  x xzzz日yyyyx	yyzzzyyxxzzz日日		zzz'])
wincmd w
let g:r = []
normal! gg0
call feedkeys("3h\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("I\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<Right>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<Left>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A日\<Left>\<Left>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("g0\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['eta gamma z', 'eps', 'alpha gamma		gamma		gamma	beta	gamma	delta	alpha beta	alpha		delta	delta gamma gamma beta	alpha		gamma	beta delta	gamma	gamma delta	beta alpha	gamma	gamma		beta beta	gamma '])
let g:r = []
normal! gg0
call feedkeys("g$\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<C-Left>\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
call feedkeys("vl\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("h\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x 		x		日x	日', 'gamma beta	alpha	alpha	alpha		beta	delta	alpha	alpha	gamma alpha		beta	beta	beta		gamma		alpha	beta delta		gamma	alpha delta		beta		delta	delta	alpha	beta alpha	delta		beta		'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 81)
call add(g:r, Where())
call cursor(2, 150)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dicibchbahegfeegbgfegjhgdbcbjffdgdcbaacdciibgijfgggeieagdhfjhecighcbdfcabefegda'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call feedkeys("Ax\<C-Right>Y\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("gg\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("i\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ghdagciifbajjbbighiihbecjdcchdjbihfjcfhgddghbagcfgcghbcdigcajbbifgdgibffiijjafi', 'dhcbidbfgaa'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call feedkeys("$\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['a本本😀日日語bc本bcbcé😀語bcbcbc😀a日bc本😀本😀日😀日bcbc本aé日éé😀bc日bcébc語語本日é日bc😀本a語日本語本日é本aa語語本é', 'yy	  yy 日zzz', 'beta	beta	beta	gamma		beta		delta	alpha	alpha	beta	alpha	gamma	alpha beta		beta	beta		'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call feedkeys("gg\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 100)
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['a本語abc日a語本ébc本é😀😀😀a語語語日語abc語bcé語日😀日日a本abcé語bc😀日é日bcé語é日é本日日ébc本本😀ébc語éa日日bcbcbc'])
let g:r = []
normal! gg0
call feedkeys("<<\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("i\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("k\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma		beta	', 'fddhbbbbedb'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call feedkeys("\<Right>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 80)
call add(g:r, Where())
call feedkeys("5|\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("gj\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['caajaehjifcgbahehegf'])
let g:r = []
normal! gg0
call feedkeys("I\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日a日abca本😀ébc日語本本語😀日日é本語abc本a語é😀éaabc本é日😀日bcaé本日aé本é語😀bc本😀bc日é本abcé日aé本bc😀éa語本aééé'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! 0
call add(g:r, Where())
call feedkeys("A\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta	gamma	alpha	beta	', 'dhaebeibhjajbefdgfadbiiddgjdjgchhffdejehijjijgihejhacabdjecihdcecdfaajjahgdddijgibbcicedih', 'bebbbaabhdggcdfbbcgjjeaeciiacfgcafediaejgcbihdabidccfjcjddeigfeececejijhfjdjhejj'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 79)
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alp', 'gamma zeta theta the'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call feedkeys("j\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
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
call setline(1, [' zzzx 日yy	日日日	zzz日日yyyyyyxzzz 		yy 	日yyyy	日	yy yy   yyzzz	yy yy日zzzzzzx日zzz日	日zzzyy	yyzzz	xyy	日 yyxyyzzzzzz日zzz	zzzx	日	 ', 'delta ', 'iabbfbfaehhbfabicjcgfhjbiieajbhibfcieiaiieibabcgfbfiebifhedieaigcbdiehiibbhdgfgaiahjdacgjh'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("h\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<Left>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vl\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['ajjieecahcbhddhgbdge', 'gamma epsilon mu del', '日日bcaéé語本bcaébc日😀abc'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("gj\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aabc\<Home>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vl\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Ax\<S-Left>Y\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
call feedkeys("vh\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zzzzzz	日	xx'])
let g:r = []
normal! gg0
call feedkeys("3h\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<Right>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['hheiaaciadfgajjgigdidfbbifgigbhiiggjbcaiibghgdfbieadagaeagiiaddcfejgebffbfaejcj', ' 		yy	zzz		zzzxxzzz日			日 yyzzzxzzzyyx		zzzzzz	yyx日yyxyy	 	yyzzz  日 zzz日xzzz zzz'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call feedkeys("\<C-Right>\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
call feedkeys("Aabc\<Home>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<S-Right>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ibdhchdihigfeebjddjiffegcfdiigaacebdgjbiebcbjagihddhfbgjdcjjffhdbbehbighcajajbh', '日		xzzz		x日'])
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call feedkeys("A\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A\<CR>y\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("gj\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['jhcgdechdjifgjghcibahdifefciahcebiigafajeddhccgbedejgicbcbcdhdjjebfiabdjgaadadhid', 'gachigjiefjgdfibbfbdeiffedgdfbhbcidhibiachabaehcedgcjacjegbihcifejchedffiacdgjh', '  	x日yy zzz 		zzz 日yy x日zzzxyy zzzxyyyy日	日日 x日	yy 	xxzzz	日日  日yy 日zzzyy日x日xyyxxzzz'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 40)
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
call feedkeys("A\<Right>\<Right>Z\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A日\<Left>\<Left>X\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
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
call setline(1, ['日bcé本日語😀😀bc語bc本bc語é😀'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call feedkeys("gm\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("<<\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("i\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zzzyyyy		zzz', 'bc本', ' 日x'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! gM
call add(g:r, Where())
call feedkeys("A\<Right>\<Right>Z\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("gg\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['fiijhhjgjdahaifefaacagjciighbjbahgggjahbcddhiccgfifghdfgdbbejajcegddeibgifccjbdh', 'theta zeta theta the'])
let g:r = []
normal! gg0
call feedkeys("2l\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("G\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta	alpha	beta		alpha	gamma	beta alpha		beta	alpha delta		delta alpha	beta	gamma	alpha		alpha	delta	beta beta	beta	gamma	', 'eta lambda epsilon iota mu iota delta alpha lambda lambda epsilon mu gamma lamb'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call feedkeys("G\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 80)
call add(g:r, Where())
call feedkeys("w\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("l\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("o\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta		delta alpha	delta	alpha		beta	gamma	alpha	beta	beta	gamma alpha alpha gamma	gamma gamma delta	delta	delta delta	gamma ', 'iot'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call feedkeys("<<\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta alpha		delta		delta	delta		gamma		gamma	delta		beta		delta alpha	alpha	gamma	'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call feedkeys("i\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<S-Left>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aab\<Right>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("G\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<S-Left>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['afbaebeccehiedgcggecdihjjfjcchjieifchhahaaaafdiaifiaejjfhidaffjgadihhgehjecjcehff', 'alpha	delta	delta	alpha gamma	alpha		delta		alpha		alpha	delta		alpha alpha		alpha	'])
let g:r = []
normal! gg0
call cursor(2, 81)
call add(g:r, Where())
call feedkeys("a\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
call feedkeys("vh\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	日zzz yyx	 '])
let g:r = []
normal! gg0
call feedkeys("v\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aab\<BS>X\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ébc語語bc😀a😀bc本語日a本語abc'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 79)
call add(g:r, Where())
call feedkeys("Aabc\<Home>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<S-Right>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<Left>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta	alpha		gamma	alpha	delta	alpha	alpha gamma	gamma	alpha		alpha	beta	alpha	delta		'])
wincmd w
let g:r = []
normal! gg0
call feedkeys(">>\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cea', 'jjfiecgicbecdheahciebddgjcibbfjdjgjbaeedjigheaigbgjjghichehedefjahiafhccadfjccb'])
vsplit
vertical resize 30
wincmd w
let g:r = []
normal! gg0
call feedkeys("5|\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['lambda mu gamma iota'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call feedkeys("5|\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['jgigbiaggjj', 'fafjceajegbfhhffafcf', 'bc語é語日語本本😀本日語bc語éa日語日日aaaabca日😀本語本日a語本é本本😀a😀本😀😀語bc日a日é😀bc本é日日本日bc語é日本語😀本語aa日a日語日é'])
let g:r = []
normal! gg0
call feedkeys("Ax\<C-Right>Y\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("v\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("b\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta		delta	', 'mu '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! 100l
call add(g:r, Where())
call feedkeys("l\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<S-Right>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A\<CR>y\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['hjjhgbjghjcgdjebichbfifjgdgecdgabbbfbdgegfaccgjdhifehcgbghefhhjbgcfadbcaebhhdbcfg'])
let g:r = []
normal! gg0
call cursor(1, 79)
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zzz', 'zzz yy日日	日yy', 'gamma	delta	beta gamma	'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(3, 79)
call add(g:r, Where())
call feedkeys("Ax\<S-Left>Y\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['fjfafgciiaf', 'dccfaadidjh'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call feedkeys("x\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("i\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("h\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<C-Right>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gjehfjdddighahdahhiadcfbgacgaajgehbahbghagghechbbdeidbfejgggejhicbidieieacfhchj'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 82)
call add(g:r, Where())
call feedkeys("A\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['	x日', 'dhejfeigeeaafabicdgb'])
let g:r = []
normal! gg0
call feedkeys("x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日😀aéa日本😀日é日bc語語a日😀日aé語é😀éébc語本日語é語éa本本bc日本本語éé本bcébca本abcé語語abc語bc本😀本😀bc😀語😀本語aa', 'a語ébcaa😀😀😀本本日é😀a日😀a語😀日é日日é日éa日bc語é😀😀aé😀bc日bcbcbcbc語bc語語abc語a本éabcbcaé語😀a😀😀語bcé語😀語日😀a日😀日é日日日é😀語本aa語😀😀a語語é日語本😀😀a😀bca😀😀bc本bc本本語😀é本bc😀bcé日bc本bc😀日aa語😀日語本éa😀😀日本語😀日日本😀日bcbc本a語語本', 'gbhagbibcefadaddggijchcbdigabaeicibidagjbfhfgdhjgaedhefbicigjhcbgadfggdjjibagheie'])
let g:r = []
normal! gg0
call feedkeys("v\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! 0
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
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
call setline(1, ['		zzzx日日	zzz日zzz日 日	 yy zzzyyzzzxyy日yy	xxyyyy日 zzzyyyy日zzzyy xxyy	xzzzzzz日xyy日日'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call feedkeys("G\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 82)
call add(g:r, Where())
call feedkeys("A日\<Left>\<Left>X\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
call feedkeys("\<C-Left>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<S-Left>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['febjhdafafdahjccfigijihecjeiifgbahhedehjbbhjfbgjceecjdbhgefgjjaafhfbhfdbbeibdcbffeihjfachecgcdjagccdghdidjbefjjagichffgj', 'epsilon alpha eta alpha mu theta alpha alpha beta eta iota theta zeta mu eta beta', 'xxyy'])
let g:r = []
normal! gg0
silent! normal! gk
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
call feedkeys("o\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("2l\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("k\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("v\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['éééa語é日語é日本本é本本日語😀a😀', '	xzzz		zzz日		x	 zzzzzzxzzzzzzzzzzzz    	日 yy 日zzzzzzzzzzzz	 xyy	zzzyyx	 xzzz日yy', 'é😀語語語日本😀本bc本ébcbc本語é'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! $
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zeta mu lambda zeta zeta lambda beta delta eta eta zeta gamma gamma gamma zeta '])
let g:r = []
normal! gg0
silent! normal! 3gk
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
call feedkeys("Aabc\<Home>X\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bcé😀語bc本日語本日bc😀a語a😀😀bc語語bc語語本bcéé語日😀bca😀a😀日éa😀bc日語éaaé日😀本a本😀éa日語日éé日é本é😀日é語é本ébca語語bcaéaa語', 'ghb'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call feedkeys("\<S-Left>\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
call feedkeys("vh\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	x ', 'bdegfgachib'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
silent! normal! 0
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
call feedkeys("gg\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cji', 'jbj'])
vsplit
vertical resize 12
wincmd w
let g:r = []
normal! gg0
call feedkeys("Ax\<S-Left>Y\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! 0
call add(g:r, Where())
call feedkeys("2l\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x 日', 'alpha		', '  x日zzzyy zzz'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 81)
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aa日', 'alpha gamma ', 'iji'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call feedkeys("\<C-Right>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 150)
call add(g:r, Where())
call feedkeys("\<S-Left>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys(">>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['iagjhddagdfjifjhcajiijhaigfdajgggjbbaabaddjejccdhiicchcadhedfjjaceeebcfbeciiiijij', 'jjdjgdbjfbebhbciheah', 'delta beta gamma	gamma	beta		beta	gamma	alpha	beta	alpha		gamma	beta	beta	alpha	'])
let g:r = []
normal! gg0
silent! normal! gm
call add(g:r, Where())
call feedkeys(">>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
set cpo+=n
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
call setline(1, ['ecdfjjjehefbibghhcacbcdgecifdcdiibdjhjgjchjdjhcchdjgchebgfggedebbcejdibiafcgadbfc', 'delta delta gamma be', 'hhdifgbffjdibgiabcchgfjbdgfeejhficibiccffbgjffcjfhghegibdibcfhcaiifjafeaiiegdggig'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(3, 2)
call add(g:r, Where())
call feedkeys("\<S-Right>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("2l\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
call feedkeys("i\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['yy日'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 80)
call add(g:r, Where())
call feedkeys("\<S-Right>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['gamma	alpha alpha delta	gamma	beta	delta	beta	alpha	delta	beta gamma	beta	beta	', 'ibcidgefcebcficfhhhbhiacgdbdfghfefhgegfiifhfeagecifdhgaaiiedfdifficebhjecjdcaicb', 'bc本日bc語語éabc'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! 3gk
call add(g:r, Where())
call cursor(3, 40)
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	zzz'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 150)
call add(g:r, Where())
call feedkeys("\<S-Right>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("i\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
call feedkeys("$\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['jbe', 'beta	alpha	'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("i\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("gk\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['jicahggbfgfbcejbaeaiciihbfgieeebdgcajfaaggieghaebhddebaifbeghbajdbghfjijegddifiiaaeccciiia', 'ihcigjgfbbhjebhcggjjegjbcjgcegcicdihhggdfdfdgefaddffbjifajahaffchjbbbhheabjbiijic', 'cihgbaahgfajcjdfbhgbicfejbgheggcghdabhacfejjicejdfabbgjicaigcciaefcjagbcbghbaiabccebafbddh'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! b
call add(g:r, Where())
call feedkeys("A日\<Left>\<Left>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A日\<Left>\<Left>X\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
call feedkeys("2l\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['yy  zzzyy	zzz日日yyxx日zzzzzz日	x日zzzyy	日 xyyzzzyyx日yyyyyy日yyzzzzzzx日日xzzz	x日  	 xzzzyyzzz日 zzz   日日	 	日 zzz  	yy	日日	yy	日yy	xzzzyy 日日	日	x日日zzzxyy日	x x	日yy  yy yy日	  yyzzzyy x', 'kappa delta epsilon '])
let g:r = []
normal! gg0
call feedkeys("gk\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<Left>\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
silent! normal! gg
call add(g:r, Where())
call feedkeys("w\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['lambda beta gamma kappa gamma mu mu lambda eta delta iota eta zeta gamma kappa z', 'ecejhdfecbgiibeecjhafgihhjdafcjfihejfjfbebjbdhbciieffdjaaagdhhhfdbidgicbhffbjce', 'zeta eta delta eta alpha epsilon gamma gamma mu eta delta iota delta lambda kappa'])
vsplit
vertical resize 30
wincmd w
let g:r = []
normal! gg0
call feedkeys("A日\<Left>\<Left>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aab\<Right>X\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ffhdadghefhijeabfbajhfbieecjficdabfjhaaeicadhecgfabbicbaffijjgfabedfcheejadciji', 'kappa lambd', 'beta delta gamma gamma		'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! g0
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
call feedkeys("A\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("<<\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("k\<Esc>", 'xt')
call add(g:r, Where())
call cursor(3, 79)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['alpha	delta ', 'delta	delta		gamma gamma beta		delta	delta	gamma	alpha		alpha	gamma	alpha beta	beta		delta delta		gamma	delta alpha		alpha	', 'alpha	delta		gamma	gamma	alpha	delta	gamma alpha	alpha	alpha		alpha		alpha		gamma		'])
let g:r = []
normal! gg0
call feedkeys(">>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("i\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
set cpo+=n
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
call setline(1, ['die', 'jdifdbdgbbbddfgcjciafdjeibfjjhiifaeaaiifgbchcgghcbjhgfjjedcaddacbgeddhjbdeaicgacc', 'gamma eta alpha beta epsilon beta epsilon kappa lambda lambda lambda alpha gamma '])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(3, 79)
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
call feedkeys("Aab\<BS>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vh\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['jbdgdiajibj'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call feedkeys("i\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
call feedkeys("\<S-Right>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("5|\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
call feedkeys("\<S-Left>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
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
call setline(1, ['hjbagccebfaiddigaecdihijfibjedagiehfceahbhijcjfjiiecjgbdejeadhfcafijcgdagfgjifjhbgddibggjdifdijbijdcjgggbfbgdedachjefbigffidedjhfdfbgfjeidaadcddijgehfjeccajiiifjhadbgichc'])
let g:r = []
normal! gg0
call feedkeys("a\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['xx   xzzz日zzz日xyyx日	 日yyxzzzzzz		zzzzzzx	 zzz	日zzzyy	yyzzzyyzzz	 xyy日 	xzzz日xyy日  日	x 日yy日'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! g$
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
call feedkeys("\<Left>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aabc\<End>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aabc\<Home>X\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ifjhgaajfbgajjdiedbg', 'aeg'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
silent! normal! 30l
call add(g:r, Where())
call feedkeys("k\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['epsilon iota zeta io'])
let g:r = []
normal! gg0
call cursor(1, 81)
call add(g:r, Where())
call feedkeys("\<C-Left>\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
call feedkeys("A\<CR>y\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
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
call setline(1, ['igchhdeffbg'])
setlocal norl
let g:r = []
normal! gg0
call cursor(1, 80)
call add(g:r, Where())
call cursor(1, 150)
call add(g:r, Where())
call feedkeys("A日\<Left>\<Left>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("h\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aabc\<Home>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("I\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma alpha		alpha beta	beta		gamma	delta		beta		delta	delta delta		alpha	gamma	'])
let g:r = []
normal! gg0
call cursor(1, 150)
call add(g:r, Where())
call feedkeys("gk\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['delta gamma	delta	delta delta	gamma	alpha gamma		delta alpha		delta	delta		beta		'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call feedkeys("2l\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aab\<BS>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("gg\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aab\<Right>X\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
call cursor(1, 150)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['hfj', '日本日', 'eta lambda '])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call feedkeys("l\<Esc>", 'xt')
call add(g:r, Where())
call cursor(3, 79)
call add(g:r, Where())
call feedkeys("b\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("0\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("<<\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 82)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha alpha	'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
silent! normal! b
call add(g:r, Where())
call feedkeys("Ax\<S-Left>Y\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
call feedkeys("g$\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("gm\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zzzx日日 zzzzzz日xyyyy yy	zzz x xx zzz	yy zzzyy 	日	yyyy日 zzzyy xzzzzzzyy			 	日zzz '])
let g:r = []
normal! gg0
call feedkeys("2l\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("I\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("g0\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['é日語😀😀abc日é語', 'x	x 	zzzzzzyyx	zzz yyyy日x 日日 x日日日yyzzzyy	zzzxx日zzz 日yyxzzzyy日xzzzzzz	yyxx	x	日		zzzzzz	x日日zzz 	zzzzzz日zzz 日xyy 日x	x	yy yy 日 x日zzz	xxyy 日日x zzzxyy 日zzzzzzyyzzz  zzz日x yyyyyy'])
let g:r = []
normal! gg0
call cursor(2, 100)
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['fiejhcgehjd', 'alpha		delta	gamma	beta '])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call feedkeys("Aab\<Left>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("g0\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
call feedkeys("Aab\<Right>X\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['	 	'])
let g:r = []
normal! gg0
call cursor(1, 100)
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call feedkeys("A\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call feedkeys("Aab\<Left>X\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['epsilon kappa kappa lambda eta iota kappa theta epsilon mu iota iota alpha kappa delta del'])
let g:r = []
normal! gg0
call feedkeys("\<S-Left>\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
call feedkeys("Aabc\<End>X\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bc語'])
vsplit
vertical resize 12
setlocal norl
let g:r = []
normal! gg0
silent! normal! w
call add(g:r, Where())
call feedkeys("I\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['alpha	delta		', '日日😀語日a日😀本😀語', 'hacbhfiidaj'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call feedkeys("I\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<S-Left>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("5|\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aabc\<Home>X\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['ede', 'mu ', '本éé😀日éé日本日😀'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call feedkeys("Aabc\<Home>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("o\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<S-Right>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gccdjdafibggeagfgjad'])
wincmd w
let g:r = []
normal! gg0
call feedkeys("A\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x  '])
vsplit
vertical resize 12
let g:r = []
normal! gg0
silent! normal! gm
call add(g:r, Where())
call feedkeys("Ax\<S-Left>Y\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("v\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
call feedkeys("\<S-Right>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("j\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ffgefhhdahc'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call feedkeys("vh\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Aab\<Left>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("v\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("h\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['defhdehiahhbgbedaccfcdjiffceejeccbbcbcaaagebcbciabfeeigafbffbefhbbhaacehijjffba', 'éé日é日😀é語aé語bc本😀bc本bca語a日a😀日語é語😀😀語ébcééa語bc😀日a本abc本本bca語日本😀本bcbc日日日本本本😀本é😀語bc日😀ébc'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! b
call add(g:r, Where())
call feedkeys("gk\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! 0
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ejefghbbjjchjhcaehjjidabdadhdicjeefaaicfbcceaagjaggijgbciegbhhhbcccgbfaeeeechef'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("\<Right>\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
call feedkeys("Ax\<S-Left>Y\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 81)
call add(g:r, Where())
call feedkeys("Ax\<S-Left>Y\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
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
call setline(1, ['ccc', 'xyyzzz	 x x	xyy	yy日zzz 日日日zzzyy	zzz	zzz			日	zzz日yy		x zzzzzzzzz	yyzzzzzzyy日xzzzxyy', 'iota eta iota alpha mu alpha gamma eta alpha alpha kappa gamma lambda lambda epsilon mu alpha theta mu epsilon zeta alpha eta iota zeta delta iota theta mu beta iota gamm'])
let g:r = []
normal! gg0
call feedkeys("A\<Right>\<Right>Z\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
silent! normal! gg
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['lambda alpha mu iota gamma epsilon lambda lambda kappa kappa delta lambda alpha gamma epsilon delta iota zeta gamma delta lambda epsilon kappa eta epsilon gamma epsilon e', 'alpha		beta beta delta		gamma	delta alpha gamma	alpha	delta	delta beta beta	beta	'])
let g:r = []
normal! gg0
call cursor(1, 79)
call add(g:r, Where())
call feedkeys("0\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
call feedkeys("Aab\<BS>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("g0\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['iggchgbegdi', 'gcdbfeihgbc', 'ahdfdieidje'])
vsplit
vertical resize 12
wincmd w
let g:r = []
normal! gg0
call feedkeys("gm\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(3, 100)
call add(g:r, Where())
call feedkeys("A\<CR>y\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['jhaadfhegfeeejhcgafa'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call feedkeys("gg\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("I\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['gamma alpha	'])
vsplit
vertical resize 12
setlocal norl
let g:r = []
normal! gg0
call feedkeys("Ax\<S-Left>Y\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("g0\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<S-Left>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys(">>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['lam', 'fdeagebfaiibbedhhiaegfiecgbdfdjgbjhcjchjfaahjbjdeifhbhicdhdgcehigfceghifefacfiiefjibgibfcafjdgbfjbebihaaefddbcahbcechajchgdfghcecadgdebgfcjheidjdcahbcbciecbfccefcaaghhgdg'])
setlocal norl
let g:r = []
normal! gg0
call feedkeys("gk\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<S-Right>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A\<Right>\<Right>Z\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma	delta	alpha	gamma		gamma gamma		delta	beta alpha beta	beta delta		beta gamma		', 'yyzzz yyxxyyyy yy日日	zzz yy	x	zzzzzzx		yy	 yy	zzz yy	zzzyy 日 	日 yyyy xzzz zzzx日		日', 'delta eta delta iota kappa zeta mu alpha lambda mu kappa delta alpha delta kappa zeta iota'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("Ax\<C-Right>Y\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("e\<Esc>", 'xt')
call add(g:r, Where())
call cursor(3, 100)
call add(g:r, Where())
call feedkeys("5|\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x	x	 xyyyyzzz	yyyy日日', 'zzzzzz	yyyy'])
vsplit
vertical resize 12
wincmd w
let g:r = []
normal! gg0
call feedkeys("\<Left>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 82)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['alpha zeta epsilon gamma delta alpha mu kappa mu alpha alpha epsilon mu beta eta', 'jgafccccedaeifdagibjibiehcfbcabcaaedjgfjjefjgicbdgbajceaddcjifhdfdeidffacccfbgfaacdeehcdjcbgfdfecddidhabjhiahaajajbcgbea'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! 0
call add(g:r, Where())
call feedkeys("\<Right>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
call feedkeys("Ax\<C-Right>Y\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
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
call setline(1, ['delta	delta		alpha	alpha	'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call feedkeys("j\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 82)
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
call feedkeys("i\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("gg\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ébc語😀a本é😀語本é日本a日é本😀a', 'edidiidgajgjiadjfhca'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 80)
call add(g:r, Where())
call feedkeys("Aabc\<Home>X\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A\<Right>\<Right>Z\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("l\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['jiidagghbajhhadjhefhgcjhafjedfedjeiahiaibfajebgjbiddhechjdfbeifibaagdhdcbdjjaaijihgggfghdgjhajgeaaaaihghjgchjijajadcghfj', 'hjegagicgad'])
let g:r = []
normal! gg0
silent! normal! g0
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
silent! normal! 0
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['mu epsilon mu zeta iota gamma theta beta eta beta alpha eta mu eta mu zeta kappa gamma kappa kappa mu lambda beta lambda delta kappa delta iota kappa gamma mu alpha gamma', '日日日x	日	zzzx日日zzz日x  zzzx		 	yyyyx yyyy日yyyyxyy  日 	日yyzzzx	xzzz	xx日xxyy日 	日yyyy 日yyyyxyyxx 	 日xx	  zzz日	x	xyy日yy 日 zzz yy'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("A\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A\<Right>\<Right>Z\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['😀本é本a😀本éééé', 'zzz', 'delta	alpha		'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call feedkeys("I\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
call feedkeys("gk\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A\<Tab>x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['eps', 'beta ', 'jdfhjcgiifchaigifdjeccjhgcghijhffbjcefiahjecchedbcfajeaaafabdcffeihihadjhfgaihfe'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! 4gj
call add(g:r, Where())
call cursor(2, 80)
call add(g:r, Where())
call feedkeys("\<Right>\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
call feedkeys("\<S-Left>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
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
call setline(1, ['a日😀ééa語本😀語bc😀語語bc日😀日', '語😀é本abc語bc😀本😀abc日語a語'])
vsplit
vertical resize 12
setlocal norl
let g:r = []
normal! gg0
call feedkeys("A\<Right>\<Right>Z\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Ax\<S-Left>Y\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("G\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日yy yyyyxyy', 'bc日', 'fjejdigiijfhbcfgfida'])
setlocal norl
let g:r = []
normal! gg0
silent! normal! gg
call add(g:r, Where())
call cursor(2, 150)
call add(g:r, Where())
call cursor(2, 81)
call add(g:r, Where())
call feedkeys("3h\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("I\<Esc>", 'xt')
call add(g:r, Where())
call cursor(3, 100)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['	zzz日yy x	yyzzzzzzzzzzzz yyxx日x	xxx日yyyy yyzzz日日yyx 日日x zzzyyyyyy日 x xzzz	日yyxzzz 日zzz日zzz日x日日xzzz yyzzzx  日x 日 yyzzz	x ', '	yyx日yy日yy	yy xyy zzzzzzxzzzyy		zzz日 日yyx日	xyyx日xyy日xxxzzz日	xzzz yyyyyy	zzz 	 yy'])
wincmd w
let g:r = []
normal! gg0
call feedkeys("A\<CR>y\<Esc>", 'xt')
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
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
call setline(1, ['mu mu eta beta gamma eta beta lambda gamma zeta kappa epsilon kappa eta mu eta iota theta epsilon mu theta delta eta theta epsilon eta theta gamma delta eta iota theta ze', 'dgfdfjebcbjabbffdabeighjeddgdjhchbbhcceihidjgiihfecaaedifafjedjidjddbadcghdghafejcejefhfaa', 'ccbfedieaaa'])
setlocal norl
let g:r = []
normal! gg0
call feedkeys("Ax\<S-Left>Y\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("k\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['eta', 'iota del', 'ghe', 'jge', 'delta  ', 'ebfabjieabi', 'delta zeta ', 'beta alpha  ', 'gba', 'x  x  yyx zzz', 'hid', 'zzz'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call feedkeys("vhhd\<Esc>", 'xt')
call add(g:r, Where())
call cursor(9, 20)
call add(g:r, Where())
call feedkeys("x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu nuw=6
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bcaa😀éxa', 'dej', 'gamma gamma ', 'delta beta ', 'x  x xxxxx '])
let g:r = []
normal! gg0
call feedkeys("dw\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("<h\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("dw\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['iota kap', '  x zzzzzz', 'x本x', 'del', ' yy   yy'])
let g:r = []
normal! gg0
call feedkeys("o\<Esc>", 'xt')
call add(g:r, Where())
call cursor(4, 20)
call add(g:r, Where())
call feedkeys("<h\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call feedkeys("w\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['xx ', 'zzzxzzz ', 'mu zeta ', 'x語語bca😀😀éxé', 'zeta iota a', 'eghaaddgbei', 'lam', 'aé本', 'icjjahia', 'dce', 'aed', 'ébcbc語語é', 'yy zzzzzz', 'idacdahi', 'bhc', 'beta ', 'zzz  xx  zzz', ' xx  zzzzzz', 'jggccebd', 'yy ', 'axbcé語本語', '  xyy   ', 'feejabagicf', 'eeifhcfe', 'delta gamma  ', 'zet', 'eta beta', 'bc😀', 'iihjacgbcei', 'xx😀ébcxx', '語bca😀😀ax', 'gamma ze', 'yy x   zzzx', 'x本bca本語bc', 'x本語ébc語語x😀😀', 'alpha  beta ', 'bcébcxé本bcx', 'ééx語xabcbc本', 'iibihjib', 'yy ', 'bcc', 'eje', 'bcx😀本😀😀bcéé', 'x x', 'bca語語bcé', 'eta lambda ', 'ifbdhjgbhdi', 'agjabjcf', 'diadeafdbha', 'mu ', 'ggf', ' xzzz', ' xx', 'bhfaiadhbbi', 'efdhjeig', 'beta ', 'epsilon ', 'del', 'theta la', 'ibe', 'bjh', 'zzz  yyxxyy', '語語a', 'aihfejic', 'djjhajbbacj', 'yyzzzyyyy', 'x  xxxx ', 'zzz  x xzzz', 'lambda thet', 'mu lambda t', 'bca', '本😀xaxxbcxxx', 'bcé本a本éx語bc', 'gamma ', 'kappa de', '本éé😀bc語本', 'zeta zet', 'x本a', ' xxxxzzzx  ', 'alpha  alpha  ', 'x yyzzzyy', 'bc語xé語axbc本', 'éé本aéxé本', '  yy  yyyy ', 'x  xx yyyyx', 'bet', 'gbaaggbbdbd', 'ccb', 'fgdbfbajjfb', 'bet', '本本😀bc😀bc', 'bet', 'gamma ', '  x x zzz x', 'eps', 'alpha alpha ', 'eaa', 'gfaigehbfjg', 'gamma gamma  ', 'eta beta et', 'delta zeta ', 'zzz zzz ', 'zzzxxzzzxx ', 'alpha theta', 'xzzz', 'dgc', 'gamma ', 'x x yyx zzz', 'theta iota ', '語xbc', 'hhdidgaa', 'xx  x  zzz', '😀a本', 'zzzzzzzzzxzzz', 'cchabjcc', 'zzzx yyx  x', 'dieeggci', 'lambda delt', '😀bc本😀é語😀', ' x  xxyyxyy'])
let g:r = []
normal! gg0
call feedkeys("2l\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("a\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("dw\<Esc>", 'xt')
call add(g:r, Where())
call cursor(48, 20)
call add(g:r, Where())
call feedkeys("vl<\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zzz', 'gamma ze', 'hcjejhgb', '😀éa', 'aé語x😀a本😀'])
let g:r = []
normal! gg0
call feedkeys("d3l\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("c2l\<Esc>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['é本x', 'x語😀本本x本語語éx', 'xa😀bcbcbc', 'zzz', '😀xaxébcé', 'beta gamma  ', 'xxyy xzzz', 'adddfafi', 'icdcfhij', 'the', 'delta la', 'mu epsilon ', 'cdgjjbigiic', '語bc', 'beta eps', 'cdbiffaecbf', 'hdf', 'yy xyyxxx x', 'x yy', 'gamma ', 'delta beta  ', 'alpha alpha ', 'mu alpha et', 'yyyy  yyyyyy', 'gamma alpha ', 'jeehcfaf', 'fidibacc', 'gja', 'bc語', 'alpha ', 'alpha ', 'zzz', 'alpha  beta ', 'gbjgfihg', 'é語bc', 'xxa本a語xa', 'jff', '本語x', 'delta gamma ', 'afi', 'cfh', 'bc😀bc😀本a本é語', 'bfe', 'hgabijdj', 'theta epsil', 'beta ', 'dadgaffc', 'lambda k', 'xxx', 'edbacjhj', 'bc本', 'fbadhheegdh', '  x', 'delta ka', 'gfaeefdj', 'gamma gamma ', 'alpha alpha  ', 'xyy', 'éx本本bcbc', 'gdidfccd', 'gamma  gamma  ', 'gamma delta ', 'ecbhhggf', ' zzz', 'gigeaiejcej', 'dih', ' xyy', 'ebjbfbfehag', 'alpha  gamma ', 'iota alpha ', 'ccghccffcgf', 'gam', 'delta delta ', 'x本語', 'hcfaiiefcbc', 'chdgjaia', 'bahagjff', '本é語bc語😀bc本語', 'addffjiebgi', 'jfeedeafifj', 'eta mu kapp', 'edbfedaf', 'jdcfbiecebe', 'fgihjecd', 'hgi', 'eibdidajhee', 'cjg', 'alpha delta ', 'feaidbajgbj', 'ahaabfcedaj', 'dib', 'ciebeiieicg', 'bjidgbdj', 'bcé😀本😀😀x', 'jebgibgjadh', 'abgjjidb', 'del', 'fgf', ' yy', 'ggh', 'agf', 'a語xa本abc語😀a', ' xzzzyy ', 'beta ', 'delta alpha ', 'ahi', 'delta beta ', 'epsilon ', 'aeg', 'bc本bca本bc', 'bc本', 'beta ', 'didjjhbaeee', '😀bcaxbcbc😀本', 'alpha alpha ', 'delta ep', 'bbfjedha', 'xx   xx ', 'zet', 'haeachba'])
let g:r = []
normal! gg0
call feedkeys("xp\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vl<\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vh>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("c2l\<Esc>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<S-Left>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta ', 'cfi', 'yy ', 'adc', 'bc語本ééax'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("d3l\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("3<<\<Esc>", 'xt')
call add(g:r, Where())
call cursor(5, 20)
call add(g:r, Where())
call feedkeys("Vjd\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("g$\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cfiegbcj', 'jibdejfgajg', '😀本語', 'delta al', 'gamma epsil'])
let g:r = []
normal! gg0
call cursor(3, 20)
call add(g:r, Where())
call cursor(5, 5)
call add(g:r, Where())
call cursor(4, 1)
call add(g:r, Where())
call feedkeys("5|\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['agd', 'bet', 'beta alpha  ', 'xyy', 'gamma gamma '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("<h\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("db\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta beta ', 'delta beta ', 'hifdccgiade', 'gamma  gamma ', 'dcjijedhiie'])
let g:r = []
normal! gg0
call cursor(5, 2)
call add(g:r, Where())
call feedkeys("o\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['本😀語xa😀語語😀語é', 'ffi', 'gam', 'dcfjecbf', 'gabceafc', 'xbc', 'hdf', 'iota theta ', '😀😀本本語本x語', 'lambda eta ', 'dffjbebadca', 'gamma '])
let g:r = []
normal! gg0
call feedkeys("g0\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("3<<\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("b\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys(">>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("d3l\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['jiabjhec', ' xx', 'gjd', 'bet', 'mu eta thet'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("I\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("3>>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("2dl\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("3<<\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['xbcaabcé', 'gamma  alpha ', 'bcx', 'yyyy', 'lambda lamb', 'dbd', '語本bc😀語aé', 'xa本é😀a語bcxé', 'jiajghbe', 'zzz  xyy', 'ibbjgfje', 'xyyx  xx', 'eefddbbjdgg', 'ddafafdbfbc', 'alpha gamma ', 'lambda i', 'bhd', 'jibibife', 'jdiccihjfaj', 'yyzzz yyzzz', 'kappa alpha', 'beta ', 'x語bc', '本語a', 'xyy zzzx', 'fijfjeagcih', 'jjgcfjbgbdf', 'bdeegjhg', ' xx', '語a😀', 'x語abc語aa', 'bdeafbjcchj', 'eta delta m', 'delta la', 'cgaaieeijdd', 'beta ', 'mu ', 'yyyy  yyzzz', 'a語xabcaxaaa', '本a😀語本本本bcéx', 'gamma delta  ', 'jhgdbhefhdg', 'bae', 'iota del', 'agdjbieaaha', 'éx😀', 'mu zeta ', 'alpha ep', 'delta beta ', ' x yyyy ', 'ibefefcbbhc', 'zzz', 'gam', 'gamma la', 'delta  ', ' zzzxx yy x', 'hbdffbfd', '本xx', 'yyyyyyzzz', 'delta lambd', 'kappa kappa', 'bca', 'zet', 'dcgigdbihjf', 'hcccbbjg', 'gejfhaffcib', 'xxx', 'xx😀', '語xééaa本a', 'lambda lamb', '本aébc語bc', 'eta kapp', 'eta', 'iaa', 'bfgfidhgbdc', 'jgbbfdahdcd', 'gamma  delta ', 'beta  ', 'zzzyyzzzyyx', ' xxx zzz zzz', 'theta alpha', 'yyzzz', '😀😀é語本a😀本', 'alpha  gamma ', 'xxx x zzz', 'ddebhfbdgbe', 'a本本xbc語bcbc', 'alpha delta ', 'zzzyyxxzzzyy', 'bet', 'kap', ' zzzx x zzz', '本本本', 'agb', 'delta  alpha ', 'yyyyxyyzzz ', 'bahhdbecife', 'iot', 'delta ep', '😀xébcéabc', 'gam', 'cgj', 'jgicjdac', 'x xx  yyx yy', 'xxxzzz yy', 'alpha gamma ', 'gamma  alpha ', 'zzzzzzx xx ', 'xxxx yyzzz', 'mu kappa et', ' x  yyx yy ', 'beta ', 'alpha  gamma ', 'zeta mu bet', 'kap', '本bc', 'yyyy', '語本語bcé語😀本bc', 'bffihjiefcg', 'cabeaffb'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("2dl\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("xp\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("l\<Esc>", 'xt')
call add(g:r, Where())
call cursor(21, 2)
call add(g:r, Where())
call feedkeys("3h\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['mu gamma', 'yy ', 'eta eta ', 'gam', 'delta '])
let g:r = []
normal! gg0
call feedkeys("y2l\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("3<<\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dbf', 'yyyyyyxyy  ', 'beta ', '   xzzzzzz', 'bciaabafaif', 'kappa iota ', 'gfadehbaijj', 'bbi', 'xx😀', '  yy   yyxyy', '😀😀é本本bc本😀語本', 'yy ', 'beta mu ', 'delta  delta ', 'theta th', 'a😀😀本bc語a', 'hdh', 'gamma delta ', 'hfeaihff', 'lambda beta', 'bc😀ébca語', '😀éx', 'jhcchejefbi', 'aigdggej', 'kappa io', 'dee', 'hibjehda', 'x zzzxyy', 'geahafgj', 'yy yy  x', 'zzz', 'xbc', 'gamma beta  ', 'mu ', 'jfadjaaibbc', 'gamma beta ', 'kap', 'alpha iota ', 'xyy yyzzzzzz', 'hgijjcbjfge', 'igg', ' zzzxx yy', 'cjfdifejecb', 'iota beta i', 'delta ', 'dfejcejeedc', 'zzz', 'jfe', 'yy ', 'bcbc😀語語本', 'dhecdecc', ' xx', 'delta  ', 'dcahcgga', 'epsilon ', '語本語', 'dhffaegf', '  zzz', 'gjd', 'alpha  beta ', 'gcadbhdgbaj', 'hcdbgeibgja', 'lambda b', 'lambda eta ', 'beta gamma ', 'zzzxyy yyx ', 'jehibeejhcg', 'lambda gamm', 'bfh', 'xbc', 'fficchdg', '😀a語', 'iedaejde', 'epsilon del', 'zzz', 'ejf', '語語abcéé本', '語😀語😀a本本a', 'xxx', 'zzzzzzx ', 'yyzzz', 'eceffifficj', 'bhc', 'gehgjdjdifh', 'gdfiebfb', 'beta ', '😀語bc😀aa😀', 'bheaccgjcdb', 'ehi', 'fhijacaeejj', 'zzzzzz yy', '語bc😀x語é語', 'alpha lambd', 'gam', 'ajcadeccdjb', 'ghc', '😀😀xax😀bc本aa', 'theta iota ', 'beta gamma ', 'theta de', 'beta  ', 'bgadjbhbegf', 'bfifjjib', 'feabgcia', 'eta kapp', 'heeaijjj', 'gaajheei', '本x本éax語😀', 'theta iota ', 'axax😀é😀a', 'zzzx yy ', '😀本éé😀本😀😀本éx', 'xxxxyyzzz', 'alpha ', 'a本xaaxé本語a本', '😀x本本bca😀x語😀', ' xyyxxzzz x', 'gamma ', 'ebeafhgfhfd', 'zzz  x x x '])
let g:r = []
normal! gg0
call cursor(105, 2)
call add(g:r, Where())
call feedkeys("dw\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("c2l\<Esc>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['😀xbc', 'fhicddeh', 'ggiiaeig', 'bidhjgcf', 'alpha ', '😀x語', 'kap', 'delta beta ', 'gamma  alpha ', ' x ', 'djb', '😀a😀ébcé語bca', 'beta ', 'hid', '語éa', ' xyy x  ', 'gagebefdade', 'x x  xxyyyy', '本語本', 'xxxyyxzzz', 'fejfaigbagc', 'gam', 'dfbibiai', 'dechegeg', 'ehh', 'beta  gamma  ', 'delta  ', 'gfhhdgha', 'zzz', 'hedjehdafgb', 'gamma delta  ', 'kappa ga', 'delta ', 'a😀bc', 'a本éaxxa本', 'gamma ep', 'alpha gamma ', 'cjd', 'ffj', 'bge', 'jbi', '😀語x😀x本bcaé語', 'gadgieha', 'afcfhaibggi', 'jbg', 'zet', 'lambda kapp', 'yyx yyxzzz', 'gamma  ', '語abc', 'x x x xx', 'xyy yy zzz ', 'alpha ', 'x本bcé本aa', 'é本本本本😀éébca', 'zzz', 'dej', 'cbb', 'aéé', 'jahjidhf', 'xxxxyyxzzz ', 'gamma ', 'delta la', 'yyzzz', 'haf', '  x', 'alpha  alpha ', 'bc😀ééx本ax本bc', 'é本😀', 'beta  beta  ', 'kappa th', '  zzzx     ', '語aa', 'bc本😀x本😀😀語xé', 'cbfgigif', 'yy ', 'beta beta  ', 'djhichha', 'mu gamma io', 'bej', '本x本本bc本a😀xx', '   ', 'aéax😀本😀a', 'yyyyzzz xxx', 'iot', 'epsilon alp', ' zzz', 'yyzzz', 'beta ', 'ajhdihedehc', 'iiedfcbgdcf', 'feg', 'gamma  gamma ', 'aaa😀語xbc', '   zzzxyy', 'zeta zet', 'bagghiagfca', 'djefaifc', 'bet', 'ébcééx語語', 'yy ', ' yyxx yyyyx', 'gamma  gamma ', 'aha', 'zzzx zzz', 'ccghijhgabj', 'jgecfafjgfi', 'dhg', 'diehfhcc', 'theta delta', 'xx xx  xx zzz', 'beta beta  ', 'iec', 'cbabhegf', 'hfdebcfa', 'iaefgeacbgc', 'beta ', 'beta kappa ', 'degehcbh', '本aé'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("gm\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("3<<\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("y2l\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("d3l\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<C-Left>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha  alpha ', 'bcbciegiaib', 'xx😀a😀bc語', 'alpha gamma ', '本bc😀é語a語'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("db\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("0\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("g$\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha ', 'yyxx    ', 'jbhggije', 'ihjfhacj', '😀本x', 'agigbfgjidc', 'gam', 'x本abc本😀😀', 'delta gamma  ', 'dajdgdcd', 'gah', 'gcb', 'iota eta mu', 'alpha de', 'del', 'ffcjfgeb', 'alpha  alpha  ', 'dfc', 'éé語bcabc', 'gamma beta ', 'a本a本é😀bca😀bc', 'eta delt', 'delta delta ', 'zet', 'cjh', 'fdbebgejahi', 'bjhjghdf', 'jegaddjf', 'iota beta l', 'x😀bcbcxx', 'zet', 'jgafigabiag', 'x zzz', 'jfebbbhd', 'xx ', 'eta beta ep', 'yyzzz', 'dbf', 'gamma  delta ', 'gamma alpha  ', 'alpha delta  ', 'alpha  beta ', 'zzz', 'alpha alpha ', 'alpha et', 'bcé', 'jddfghef', 'delta ', 'xa語ééébc', '本xéa語xbcxx語', 'bc本aa語本é語é😀', 'beta  beta ', 'beta epsilo', 'xyy', 'jgfcdjjc', 'bcgffhaecgb', 'zzz', ' zzz', 'alp', 'alpha gamma ', 'hie', 'zzz xx xyyx', ' x ', 'chi', 'bcafhgge', 'gamma beta ', 'hciifbag', 'beta beta ', 'beta ', ' xx xyyx', 'xéx', 'xabc', 'ahjgjjecibf', 'del', 'gje', 'xxx', 'fci', '  zzz x ', ' xx', ' zzzxx  zzz', 'cjc', 'dhgecbadjcb', 'beta ', 'gamma  gamma  ', 'zzzyyxx ', 'alpha ', 'x  ', 'bga', 'x x zzzx', 'jjeihije', '本bca語bc語', 'lambda e', 'bcaé語a本😀é語x', 'é😀é😀abc本', 'hiabcdchfai', 'delta  alpha ', 'hcgegcghafh', 'zeta zet', 'alp', '語é😀bcbc本😀é😀', 'cef', 'aegjfjhiibe', '語本本', '😀ax', 'acfgdhebdge', 'beedageejga', 'dajdffic', 'eta alph', 'abb', 'hdc', 'yy ', 'add', 'gjcifijj', 'gfi', 'daf', 'hahdgdhh', 'bcx本x😀éa', 'iifijfbjaja', '😀a本bcé語bcx語', 'bet'])
let g:r = []
normal! gg0
call cursor(8, 2)
call add(g:r, Where())
call feedkeys("vlld\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("3<<\<Esc>", 'xt')
call add(g:r, Where())
call cursor(25, 20)
call add(g:r, Where())
call feedkeys("x\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ehfbhicb', 'yyxyyzzz xzzz', 'epsilon zet', '😀a😀éax語é', 'ead'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("b\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<C-Left>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['xzzzx  yy', 'kap', 'alpha gamma ', 'dbd', 'aab', 'xyy zzzzzz', 'jfa', ' yy', 'adjigihb', 'dij', 'ahfbbbeg', 'éaébcbc😀', 'eta beta mu', 'alpha alpha ', 'efajdfjbfee', 'yyyy', 'beta  beta ', 'jhahicij', 'zzzx xxyy', 'gamma beta ', '語😀bc😀本😀a😀bc', 'beta delta ', 'zeta bet', '本本本', 'ecbcbhfi', 'cgf', '   ', 'mu delta', 'dgi', 'edb', 'eta gamm', '語😀a本a語bc語aé', '😀語😀😀ax語本', 'beta alpha ', 'alp', 'cjaddbgg', 'fibieigh', '  yyzzz ', ' xyyzzzzzz ', 'hjfbbhicjij', 'gfb', '   ', 'facdhhdd', 'djiajjicdhc', ' yyxxzzz', 'bji', 'bidcicdbcfi', 'eta', 'delta ', '😀a😀', ' yy x zzzxx', 'zzzxxx  xxzzz', 'hgcajceadec', 'jabebajcgbc', '😀語x本本😀本語', '語x😀', 'eheddcjiefg', 'ddciciea', 'fgfgjbig', 'beta gamma ', 'ébc', '語bcé😀bcx本é😀', 'xx xx yy  x', 'zet', 'gamma beta  ', 'zzz  yy  yy', 'yyx', 'aa語a本bcbcbc', 'hbeeehde', 'afbeaacd', 'yy zzzxx', 'beta beta ', 'abc', '本éa語ax本a', 'cgghiaei', 'epsilon del', 'x x', 'alp', 'eta delta d', 'bet', ' xx zzzx', 'ehahgijhbab', 'icdigeca', 'yy ', 'alp', 'jieaiibf', 'cfadcgafija', 'eps', 'beta ', 'hbjhcgcccfh', 'jbhheieb', 'eiffdgefaia', 'fie', 'hjfjfahfgaj', 'jii', 'gcficjja', 'eibbdebfbfb', 'bgh', 'é😀本', 'gcidcjfi', 'cib', 'lambda m', 'aaé😀axbc', 'alpha ', 'eijgfgfb', 'jgbghjcjhfg', 'a😀😀bcbcaxa😀', 'alpha delta  ', ' xx', 'lambda e', 'ceggihda', 'gamma al', 'ddchaide', '本x😀', 'dgg', 'gamma beta  ', 'kappa be', 'bca', 'alpha gamma', 'dhg'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("vh>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(83, 40)
call add(g:r, Where())
call cursor(87, 40)
call add(g:r, Where())
call feedkeys("j\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("y2l\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta la', 'beta  ', 'zeta zeta e', 'iccjggaddhf', 'hficdddhfge', 'a本本bcbc語', 'jgafigdd', 'delta  beta ', 'fjegdcec', 'delta delta ', '語aéxé語a本本xx', 'dij'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("vlld\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vhhd\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys(">l\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("c2l\<Esc>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("d3l\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu nuw=6
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ahdiegihjha', 'ghdjefgj', 'jgfabgfdgaf', '😀x語x語語本ébcbc', 'abc😀é語語x', 'fce', 'gamma alpha ', 'beta gamma ', '語😀😀', 'fafhiaad', 'fhahfddg', 'geg'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("xp\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("b\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("y2l\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu nuw=6
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gehbhaiaadj', ' xx', 'lambda iota', 'gamma ', 'eta', 'iota epsilo', ' xxxyyx ', 'delta  gamma  ', 'beta kap', 'dce', 'kap', 'gamma delta ', 'jgjggdii', 'é本aé本ébc', 'alpha ', 'abc😀abc語', '  yyx xyy x', 'bea', 'delta  delta ', 'kappa epsil', 'bficddhb', 'yyzzzyyxxzzz', 'xyy', 'jfd', 'hgabgihi', 'gam', 'kap', 'egd', 'delta alpha ', 'aah', 'yyzzzx zzzyy', 'beta gamma ', 'alpha ', 'delta alpha', 'jddhbgga', 'cbbdehbhcfg', 'fighaffgfgi', 'hga', 'beta  gamma ', 'zzz xyyxx  ', 'xyy yyxx yy', 'iddhjecf', 'bfeibibfcde', 'xbc', 'cgghhbhi', 'jce', 'zeta kappa ', 'yyxyyyyx', 'kappa th', 'hdchideehch', 'iciiifah', 'gamma ', 'x xxyyyy', 'x😀éa本bc語', 'bcx', 'xé語語éx😀語', 'fji', 'eadhadchefc', 'xzzz  zzzyy', 'beta beta delta  ', 'bcéx😀bc本', 'xx xyyxxzzz', 'x yy', ' yy zzz ', 'the', 'ejj', 'hgh', 'xxx  yyzzz', 'jdg', 'beta kap', 'gamma gamma ', 'bhb', 'beta  ', 'daehhbah', 'gamma de', 'eta eta zet', 'ddijbffa', 'bdh', 'gamma gamma  ', 'bihjahdcdcb', 'theta lambd', 'bc語', 'ibgcbcidcib', 'yyyyxyyxzzz', 'jbh', 'bfjhbiaajhg', 'gamma gamma ', 'beta delta ', '語bc', 'beta eta al', 'idejgdegbbf', 'ejjbcdgc', 'yy ', 'ffjgjcaf', 'gamma gamma ', '本aéx😀語xé', 'lam', 'gamma ka', 'bjh', 'gamma delta ', 'éxé', 'zzzxxxx zzz', 'fdbddbbegae', 'theta io', 'ibc', 'dabgaggjddc', 'ccj', 'ageiebjgdee', '本ébcé😀aa😀語é', 'delta delta ', 'beta theta ', 'zzz', 'gamma  alpha ', '    xxxx', '  zzz yy xx', ' zzzxyyyy', 'gamma alpha ', 'x zzzzzz', 'afgjhdje', '本語😀bca😀😀'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("<<\<Esc>", 'xt')
call add(g:r, Where())
call cursor(16, 40)
call add(g:r, Where())
call feedkeys("Vjd\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu nuw=6
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gdbeefjg', 'gamma mu', 'fibafiajihc', '本bc語xxxa😀aé', 'xzzz  zzz', 'theta be', ' yy', 'éa本x本aéa', '😀😀abca本bc', 'dgh', 'ehddghiaibd', 'é語😀'])
let g:r = []
normal! gg0
call cursor(8, 40)
call add(g:r, Where())
call feedkeys("i\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("dw\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['mu zeta ', 'cefcdhef', 'dbaaiaicfcd', 'edc', 'xx    x yyx', 'dbidggee', 'a本語', '😀aa本x語bc本😀a', 'alpha ep', 'ghddchij', 'cicegjdfjhj', 'alpha  delta ', 'ebeceehbbhi', 'bcaébc😀bc', 'beta  beta ', 'eps', '語bc本😀a😀本', 'mu theta', 'bgdeabdeead', 'hcahihca', 'ecbiffga', 'gamma alpha ', '  xzzz  ', 'ajj', '語本語', '本xé語bcxééaé', 'x😀x', 'cif', '本本ébcbcbc', 'zeta iota m', 'kappa delta', 'beta ', 'gamma  gamma ', 'kappa theta', 'beta eps', 'lambda z', 'yyxyyx   x ', 'hcj', 'delta gamma ', 'delta alpha ', 'lambda i', 'alpha  delta  ', 'abc😀x😀語x本bc', 'alpha la', 'daehacgb', 'beta ', 'delta beta  ', 'zzzzzz  ', 'agbjaajbjbi', 'gijeihjiiig', 'caichbbeijc', 'yy ', 'fidbfbff', 'bahgbffcgfd', '本ééaxxbc', 'jdiddahf', 'eiefgjjfhfg', 'kappa epsil', 'kappa eta g', 'ajadhjgg', 'alpha delta ', 'alpha  delta  ', 'gam', 'edj', 'beta beta delta ', 'zzz xxxyy yy', '本aé', 'xéax語語😀x', '本éébcéxx', 'bebcbehe', 'dcgeegfcfhj', 'beta iot', 'beta ', 'x x zzzx yy', 'bhjbbjdjcdi', 'ddbdcaiaada', 'jgi', 'hhahbgihagd', 'delta ', 'beta lam', 'bet', 'icfehiid', 'cdcdciie', '語abc', '語a😀語é本xx本本é', 'alpha gamma ', 'abc本éé本é', '  yyxxx  yy', 'gamma  beta ', 'cdjgjfih', 'x zzzxzzzyy', 'iot', 'dbhaghfefae', 'alpha ', 'iota iota z', 'mu iota iot', 'beta  alpha ', 'éxaabc本aé😀é', 'beta alpha ', 'gamma  gamma ', 'zzz x xxzzz', 'egedafbc', 'delta  ', 'bcg', 'gamma beta ', 'x語bcxbc本語a本', '語😀xbc語x😀', 'bcxéé本本語', 'aaaaejeejig', 'gecebcjh', 'fjaeaije', 'ababjfhe', 'gamma alpha', 'cig', 'é語bc', 'lam', 'delta delta ', 'zeta lam', 'lambda a', 'éaé本bc本é本語é'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("dw\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vlld\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("3>>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("gm\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta alpha ', 'epsilon ', ' yyxyyyy yy', 'ihfdedbg', 'a語é語bcbc', 'fabhhage', 'gamma iota ', 'egiiieff', 'gamma alpha  ', 'ddc', 'gamma delta  ', 'yy yyyyx', 'delta la', 'adedbjccegd', 'xx yyx xyy ', 'é本bc😀😀xx', 'éxxabcaa', '本😀bc', 'yy  yy yyyy', 'jabdbfdhbhj', 'beta alpha ', 'ajjcgciihah', 'gam', 'cdbegcee', 'gamma gamma ', 'alpha alpha ', 'x  ', 'alpha alpha  ', 'delta ', 'jgehifjabja', 'beta ', 'del', '語x語éé本ébc', 'theta la', 'dcj', 'jjcdeegi', 'alpha beta ', 'zzz', 'xyy', 'gam', 'kappa la', 'xx  zzzx', 'fbgficghdbi', 'x xyyx  ', 'xyy   xx', 'gbjehcgegag', '   ', 'yy x zzz x ', 'bc本語bcx😀語本bc', 'bc本語a語😀😀aaé', 'igedagcgced', 'bc本', 'x xx   zzz', 'alpha ', 'xzzz', 'xxxyyzzz', 'beta beta ', 'alpha  delta  ', 'iota gamma ', 'a😀x', 'jdhifjdj', 'jbbeadce', 'zzzzzzzzz', 'delta delta ', 'dcaichfa', 'gjg', 'ggg', 'delta ka', '  zzzxxzzz ', 'xyyyy yy', 'bcéa語é本語', 'fiddcihgbhd', 'alpha gamma ', 'daa', 'alpha delta ', 'fag', '本xé本ééa😀', 'bcdadjif', 'éa😀', '語本xbc本éa', 'cefcbghh', 'biahbjed', 'abcbc語x😀xbc', 'gjjcbgbi', 'alpha ', '語x本', 'x zzz zzzyy', 'xyy yy  ', 'fie', 'é😀語éx😀ax', 'x語é', 'alpha beta ', 'bgjihffe', 'beta  gamma ', 'fdadhigg', 'jjgcceic', 'gehibaha', 'alp', 'ééx語aa語aa😀本', '語a語é本語語😀', 'jfagbeggffc', 'jch', 'ddgiiiegegc', 'é語éa語😀é語ax語', 'beta ', 'alpha ', 'aecihjbb', 'hgj', ' yyxzzz ', 'xxyyxyy ', 'igaacjcgbfj', 'bc😀bc本語本', 'iga', '😀xéx本😀本xéaa', 'zzz zzzx xyy', 'zzz yyyy zzz', 'zet', ' xyyzzzyy zzz', 'xxx', 'idijjggf'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("3<<\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("db\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("3<<\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['mu theta al', 'yy ', 'xx  xxxxxxx', 'eps', 'fcb'])
let g:r = []
normal! gg0
call feedkeys("c2l\<Esc>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("3>>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu nuw=6
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['iiagjeec', 'yyzzz zzz', 'bcax😀😀😀é', 'fca', 'kappa iota ', ' yyxxxxx', 'x😀bc本xéé', 'ébcaa😀é本é語本', 'alpha ', 'chdddbge', 'yy ', 'iafeajjjbgi', 'alp', '  x', 'fjg', 'é本a語bcé😀', 'gamma et', 'éxaé本aa😀', 'ejaejbhbccf', 'beaghffcjie', 'beta alpha ', 'gamma ', 'aa語😀x😀😀bcéé', 'alpha ', 'alpha delta ', 'gam', 'x本語', 'iahigcbghed', 'beta eta', 'yyxxxxx ', '😀😀語語a😀語aa本語', 'ecejecjcbfa', 'eps', 'hae', 'bet', 'lam', ' x ', '本aéaé語語éaxa', 'cbbhjhjcddh', 'gamma alpha  ', 'aabdfdjeice', 'ehg', 'mu alpha', 'alpha  beta ', 'fijdjbehhjj', 'cbb', 'gamma delta ', 'eps', 'alpha alpha ', 'alpha beta ', 'ibfhddefefj', 'bgafdccj', 'cdg', 'djc', 'beta delta ', 'jjdaabga', 'alpha ', 'beta  delta ', 'ggdejhjicig', 'ax語bcbcéx本bc', 'x本bc', 'gamma alpha ', 'zeta epsilo', 'alpha delta  ', '本x語', ' xx', 'dfhfjdgh', 'a語é', 'iota beta i', 'agcbgfecfbb', 'eci', 'hif', 'jcg', 'zzzyyxx  xx', 'ifg', 'bc😀本😀a😀é本ébc', 'jgg', 'eih', 'xx xzzz xxzzz', 'fhfbbfagbie', 'cjf', 'chddhifbfja', 'afiigage', 'ieacbdfchgc', 'zzzyyx x', 'a😀語', 'cebecaacjea', 'yyx', '😀本x😀x😀語本', 'bhh', '本本bcéx😀bcé本', 'hadhgcji', 'yyzzz yyzzz', 'delta  ', ' zzz', 'efggedfjffb', 'alpha lambd', 'ffb', 'ajgcfafacfa', 'zzzyyxx  xx', 'hga', 'alpha ka', '本😀é本本bc😀本bc', 'bjf', 'hajifhbi', 'zzz', 'bfcddjfi', 'bc本', '本bc😀a語語é', 'alpha gamma ', 'gcg', 'x zzz  x xzzz', 'mu iota eta', 'iota kappa ', 'jjj', 'gamma beta ', 'bjd', 'bet', 'alp', 'alpha alpha  '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys(">>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("a\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("y2l\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma th', 'zzz', '本a語', 'iicadbbf', 'beta ', 'ebdiheifcgg', 'igh', 'eta', 'alpha  alpha  ', 'the', '本語é', 'delta  alpha '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys(">l\<Esc>", 'xt')
call add(g:r, Where())
call cursor(7, 40)
call add(g:r, Where())
call feedkeys("3<<\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<C-Right>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("l\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gfgffddbgef', 'idd', 'gec', 'kappa la', 'dbdgdeba', '語😀語本a本😀x', 'gifejeebbej', 'gij', '本bcéé本😀ébcx', 'beta ', 'jfchhcgfjaf', 'zzz', 'bcébca語ébc本', 'ajbffhih', 'lam', 'aa本', 'bdg', 'é語bcbc語xbca', 'kap', 'adh', 'bcbc', '    yy   zzz', 'fdeadbda', 'cbegicfedbg', 'xyy x yy', 'edcchhchjch', 'x x yyxyyxx', 'cfihjjjeahc', 'beta alpha ', '語語abcé本語😀😀a', 'xxyy  xzzz', '  x', 'delta ', 'ajiacica', 'hfh', 'gam', 'aidhadhcghb', 'gedibihjjdh', 'jcbcibij', 'alpha gamma ', 'lambda thet', 'alpha ', 'x zzz', 'alpha beta ', 'xx yyzzz', 'ébcaa語語語語a語', 'zzz xyy xxzzz', 'yyzzz', 'alpha delta ', 'djcfafecdab', 'gamma ', 'icd', '本xa😀aa語語', 'xxyy x x', '語本xx本語語😀x語bc', ' yyyy yyxyy', 'hfa', 'iota lambda', 'xyyzzzxx', 'x zzz', '😀😀x', 'ebb', 'hdbjghbaccc', 'gamma gamma ', 'yyzzz zzzzzz', 'mu ', 'theta alpha', 'abjecccdedd', 'lambda m', 'ahffebggihi', 'gamma alpha ', 'axéxbcxx本bc', 'hefcgffjgeb', 'theta gamma', 'epsilon ', 'fcg', 'fgigceeb', 'bcx', 'lam', 'gamma delta ', 'x x xxx  xzzz', 'xxx xyyx', 'gcd', 'bge', 'cec', 'jigfiadabih', 'gam', 'bc本語😀😀本é語😀é', 'a😀a😀bc語xbcé', 'the', 'delta ', 'ddi', 'lam', ' zzzxyy xxx', 'é語abc😀a語aa本', 'x  x xxx yy', 'hef', 'aa語', ' zzz zzz   ', 'jje', 'yyzzz', '  zzz xx', '😀bc😀語é本語本語é', '語éxbcbc語語本é', 'dfgdagajeaj', 'iaeagheccei', 'jegiahgccga', 'alpha  alpha  ', 'delta ', 'x xyyxyyxzzz', 'eps', '本本é', 'gfd', 'the', 'iota alpha ', 'fjehbdhiifg', 'jdjcgibejdc', 'é本本語本bc語語本本', 'gfidgdcaacb', '  zzz'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("w\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<S-Left>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vl<\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("h\<Esc>", 'xt')
call add(g:r, Where())
call cursor(80, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['yy ', 'iota the', 'ecj', 'iota lambda', 'delta ', 'jdiadhfb', 'iddcggii', 'zzzxxx  zzz', 'kap', 'beta beta  ', 'yyxzzz xxx ', 'gjh'])
let g:r = []
normal! gg0
call feedkeys("vl\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vhhd\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['digbjhdh', '😀a語', 'alp', 'alpha gamma ', '語😀bcbc本éa本語', 'edg', 'alpha delta  ', 'bcé', 'bdacibch', 'kappa ep', 'bee', 'hgicdcdb', 'cbiihiff', 'x😀😀', 'cagehhcg', 'zzz', 'gamma gamma  ', 'ébc', 'beta beta  ', 'yyyy x  ', 'gij', 'lambda lamb', 'lam', 'alp', 'yyzzz', '語本本本語本x語', 'alpha ', 'zzzzzz yy  ', 'bfg', 'mu zeta del', '😀本é語語語xaébc', 'dfajbhae', '😀é本a語xé語', 'x yyx   ', '😀😀x', 'zeta gam', 'beta gamma ', 'ceh', 'xzzz', 'gamma  gamma ', 'dbibdeeddbd', 'xxyy', 'xxzzzyyxyyzzz', 'beta  beta ', 'xzzz', 'alpha alpha  ', 'beta ', 'eta', 'ebbbhjie', 'gamma  ', 'yyxzzz zzz', 'beta  ', 'yyxxxzzz', 'cig', 'alpha  ', 'yyzzz', ' x xzzz zzz', 'x😀é語xa本x語😀a', 'yyzzz  xxx ', 'delta delta ', 'kappa iota ', 'efighjbd', 'cgahdabeibd', 'bcfhaijaedf', 'ecg', '😀éxbc本😀x', 'hcaijjiegfg', 'iei', 'gci', 'eda', 'alpha alpha ', 'delta ', 'xé語ax本xbc語bc', 'ijd', 'a語é😀ééa😀本本a', 'hfb', 'dfb', 'gamma alpha ', 'beta delta  ', 'delta  gamma ', 'dij', 'jaebcdgejhe', ' zzzxzzz', 'bji', 'delta  ', 'fdifgibdgij', 'xzzzzzzxx yy', ' xyy  zzz', '😀éé', 'adh', ' yyx    ', 'yyzzzzzzyyx', 'igejgaabbei', 'bcé語éa本本', '本a😀😀bc本語', 'beta beta  ', 'bcéa語x😀axa語', 'mu zeta del', 'bc本bcé語x', '語a😀x本xaé', 'dechbiijhce', 'beta delta ', 'ijichadfgeh', '語é😀語bca本本bc', 'agc', 'eps', 'delta alpha  ', 'lambda kapp', 'x x', 'gamma et', '語bcbc😀😀é', 'alpha gamma ', 'beta kap', 'xyy', 'bc本', 'gamma ', 'jhb', 'bcabc語bcéxé', '   ', 'alpha  alpha '])
let g:r = []
normal! gg0
call feedkeys("\<Right>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vhhd\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Vjd\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("2l\<Esc>", 'xt')
call add(g:r, Where())
call cursor(86, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['hfdjddagddi', 'xzzz yyx', 'fhfdeiga', 'x語語', 'xyyzzzyyx yy', 'jihfcdaa', 'x😀éxbca語', 'gjc', 'bcx', 'delta  beta ', 'delta ', 'zeta mu kap'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("3<<\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("<h\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("e\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vlld\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu nuw=6
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['eacdaicg', '語x本', 'x😀é語😀😀bc', 'a😀x語a本xaa語bc', 'hgd', 'lam', '語本a😀xé😀😀本ébc', 'lambda thet', 'dca', '語x語éxx本😀本bc', 'beta beta delta ', 'alpha eta t', ' xzzzx x', 'xéa本😀本😀語本語😀', 'ifb', '本xbc', '  zzzxzzz', 'ehe', '  yy', 'alpha ', 'gamma ', 'kappa epsil', '😀bc本本本é語本😀é', 'gam', 'mu kappa', 'hheifeajdaa', 'xxx yy   yy', 'jbf', 'gamma ', 'x xxx   ', 'bae', 'éx語xbca😀', 'yyzzz x yyx', 'gamma gamma ', ' zzzx  xxxyy', 'mu theta th', 'gamma gamma ', 'beta ', 'beta alpha ', 'dfadbifb', 'yyyyxxx ', 'eta', '😀ééxbcbc', 'dgeaicjahda', 'jbf', 'alpha gamma ', 'cadhghje', 'xx x zzzx x', 'x語本x語bca', 'gamma ', 'fcg', 'eta theta l', '  xzzzyyyyzzz', 'x  xyy x', 'xxxyyxzzzyy', 'beta ', 'jec', 'bc本', 'dddbdagcecf', 'gamma  ', 'delta ', 'beta ', 'iota kappa ', 'iot', 'beta lambda', 'cba', 'beta beta  ', '語bc', 'bcx本本語語本語😀語', 'fdi', 'a😀bc😀本😀語', 'ija', 'x xzzzyy', ' x  xyy ', 'epsilon kap', 'beta delta ', 'delta  ', 'xyy  yyx', 'yyzzz  x', ' yy', '本本本aébc😀', 'feghbbahbei', '語a本😀a本bc', 'x語語本xxbcbc本', 'ééxbcbc😀', 'gggigeeidcc', 'jih', 'kap', 'alpha gamma ', 'eta alph', '  yyxyy ', 'xzzz zzz', 'ddd', 'kappa alpha', 'egjhdebajia', 'xzzzyyzzz', 'gamma ga', 'delta  beta  ', 'yy x zzz', 'bcéébc本本', 'zeta bet', 'fbbebedi', 'delta alpha ', '😀😀😀x語本本aaxx', 'theta et', 'cdidcbigiga', 'jeihbbgg', 'egagbfbbafj', 'beta  gamma ', 'x   yyyy', 'bcaéa語ax😀本bc', 'beta  ', 'lambda lamb', 'ébc😀語本bc', 'delta gamma ', 'abcéxaxé', 'x本😀本é本éa', 'chbjhhda', 'yy ', 'fff'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("vl<\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("x\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("db\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vh>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['egjffijeijd', 'x       ', 'x yyyyyyxzzz', 'aéxxéxxbc', 'gamma  ', 'a語語éaébc😀abc', 'mu mu lambd', 'bc語', 'alpha  ', 'eag', 'iaaadffi', 'bbiieaia', 'xzzzyy  ', '語ax本ax本本', 'x   xzzz zzz', 'beehhjjghfa', 'ahhgcbab', 'axé', 'zzz', 'lambda delt', 'hegajhbijda', 'delta ', 'gamma gamma ', '語😀😀aéxbcabc', '語語bc', 'the', 'iota epsilo', 'zzz', 'mu epsil', 'gam', 'gecgcaabbbg', 'alp', 'kappa th', '本語語語本x本a', 'hjhheffa', 'bifiahjbchi', 'mu ', 'gamma alpha ', 'ajdhcabe', 'hafgcbai', 'lam', ' xx zzzx', 'delta ', '語本本語本xéx本本😀', 'alpha  gamma ', 'delta ', 'alpha  ', 'iiffeehc', 'yyyy', '本本bc', 'delta lambd', 'x x', 'yyxxzzzx', ' zzz zzzyyx', 'epsilon ', 'affgeiaa', '   xyy yy', 'djf', 'alpha delta ', 'iota theta ', 'delta la', 'beta  beta  ', 'zzz xxx ', 'jdaajehadbb', 'éé😀😀xbc語語bc', 'beta beta alpha ', 'beta delta ', '   yyxyy x ', 'fhggfdbc', 'hijhiifd', 'beta ', 'delta ', 'zzz  x zzz ', 'fibacchdhca', '語本bcbcxabcé', 'xxx', 'beta ', 'alpha delta  ', 'iiifcgfghde', '😀bcéxa本a', 'gamma ', 'gamma  ', '本😀語本x語😀本語aa', 'a😀é😀ébc本', 'alp', 'delta ', 'iot', 'icciccgeebg', 'hdgbjiie', 'eta iota de', 'yyxzzzyy', 'theta theta', 'zet', 'eghdagdg', 'iecacbeb', 'alpha delta ', 'fgababigdij', 'cge', '     zzz xyy', 'bcbcé語bc', 'eha', 'beta del', '語本本abc語語', 'eta eta ', 'a😀é本éxa本éxa', 'x yy  xzzz', 'iaa', 'iota epsilo', 'alpha beta ', 'aa本', 'eta theta d', ' xxyyyyx', 'gamma beta ', 'iota kap', 'aic', 'efgcdigchjj', 'fibgaidcfih', 'bc本', ' x xzzzx', '本x語bcx本é'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("c2l\<Esc>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("v$d\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("g$\<Esc>", 'xt')
call add(g:r, Where())
call cursor(57, 1)
call add(g:r, Where())
call feedkeys("xp\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha ', '😀😀aa語bc語語本本', 'beta gamma  ', 'delta ', 'egjfjhfcgfh', 'iota alp', 'bebfdchb', 'bfd', '😀語本', 'hjfdgjcf', 'xbcaxé語bc', ' yy'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("vh>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("k\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma ', 'mu mu lambd', 'hijbfdjcbae', 'éaé', 'x本本', 'delta delta ', 'éxééa本é😀', 'edg', 'iagbceaf', 'gamma et', 'lam', 'efadaide', '  xx yyxyy ', 'zzzxx zzzzzz', 'x本a本語é語bc', 'hij', 'lambda e', 'zzz zzzx xx', 'kappa lambd', '  yy', ' xx', ' zzz', 'yyx', 'jfjajfgc', 'bcbc本😀本x😀xbc', 'delta delta ', 'eps', 'afe', 'iot', 'beta ', 'gamma ', 'delta ', '語語x', 'beta alpha ', 'x yy', 'alpha ep', 'dfi', 'alpha delta ', 'theta beta ', 'gjf', 'epsilon zet', 'beta  ', 'aafdaahbacf', 'delta  ', 'icg', 'iif', 'gfhadicg', 'hcf', 'cdchjbcb', 'xxx xyyx   ', 'iota delta ', 'the', 'bdfjhgjd', 'beta  delta ', '本aé', 'gamma  alpha ', 'beta ', 'hbegfdhjgac', 'aae', 'xbc', 'zet', 'jhejhgia', 'zzzxyy  ', 'kappa be', 'bcx', 'beta  alpha ', 'zzz', 'zeta kappa ', 'epsilon the', 'zzz', 'ahg', '語aa😀bcbc', 'cdc', ' xxxyy xxx ', ' zzzxzzz  x', 'gamma gamma ', 'mu kappa', 'yyzzz', 'zzzyy  x  zzz', 'é語aaéx😀語', ' xzzz xx', '語語é😀語bcé語xx', 'aed', ' xzzzxxzzz', 'eps', 'alpha  beta  ', 'eta kapp', 'abddgchi', 'xyy', 'zzzxyyx ', 'kap', 'dhi', 'ecbgbbhbccj', 'alpha  ', 'beta delta  ', 'djcfcbhfihd', 'eta eta eps', 'zet', 'beta delta ', 'ejc', 'jffadibcahf', 'dfgccaihhaf', 'bet', 'é本bcxx本x😀é本', 'xéé語語ébcxébc', 'zeta zet', 'delta delta ', 'zzz', 'kappa ep', '本ax語bc本a', ' x  yy  xxx', 'éxa本ax😀x', ' yy  zzz zzz', 'yyxxzzz ', 'beta delta ', 'zeta mu eps', 'bca語語😀bcbcé', 'xxx', 'hfegchbi', '😀😀😀語xé語a'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(59, 2)
call add(g:r, Where())
call cursor(90, 20)
call add(g:r, Where())
call feedkeys("db\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['hhf', 'eta iota et', 'zzzzzzx ', 'bhdhhgcg', 'gamma ep', 'gamma ', 'yyyyxyy zzz', 'alpha ', 'iiifhabjfch', 'yyzzz yyyyyy', 'xzzzyyyy', 'jgjhfdia'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where())
call feedkeys("o\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vhhd\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu nuw=6
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' yy', 'icghajfd', 'x  x  zzz', 'x  ', '😀😀bca語語😀語é語', 'hajijbfeahj', 'zzz', 'delta ka', 'bet', 'dgifffeabii', 'cfijfffh', 'gamma  alpha ', 'figadfhf', '語éxxxé語a', 'xx xx zzzxx', 'eba', 'axaé本語😀a本xé', ' yyzzz x', '本語éxx本x😀本bc', 'mu ', 'mu epsil', 'jcaedjfc', 'xx ', ' yy', 'xyyzzz zzzyy', ' xyy xx zzz', 'yyx yyxx', 'aajaajah', 'daichgfaiif', 'lam', 'alpha ', 'bcibdcadbfa', 'bcx本本bc語', 'cge', 'eagabaiagec', 'dbfhhijaiei', 'eda', 'hdjgcfbbhbb', 'egheaefi', 'ébc', 'beta beta  ', 'bbhdjfgb', 'defcjadddfj', 'gamma ', 'epsilon bet', 'adfifdjb', 'epsilon zet', 'alpha gamma', 'fabiaadi', 'delta  delta ', 'delta alpha ', 'alpha beta ', ' yyxyyzzz', 'beta ', 'hbejbabjfff', 'beta beta beta ', 'xzzzxyyzzz', 'adh', 'gamma ', 'jgj', ' yyzzz x', 'lam', 'beta ', 'lambda epsi', 'yy yyzzz  zzz', 'ceijffcd', 'delta io', 'gam', 'biaagbecabc', '本bc', '語語xxx😀語é😀xa', 'zeta kap', 'xzzz zzz', 'x zzz  zzz', 'cjdedaaheaa', 'zzzzzzx ', '   ', 'bc本bc語語語語語語', 'iecdicgg', 'eta zeta be', 'iadejbiffhd', ' xyyyy xxzzz', '語a本xéa語xa😀x', 'alpha la', 'gamma  alpha ', 'cde', 'cafecbij', 'zet', 'edhedefbcee', 'ghjjdbfh', 'bcjefgdefdd', 'ifebcedjffh', 'é😀éa本bc本axbc', 'beta ', '語本語', 'zzz', 'ceccagfh', 'eps', '語abc', 'gamma  beta ', 'bcé', 'cafhhbagigf', 'cbcjiidd', 'beta delta  ', 'alpha gamma ', 'zet', 'fjjdbhjeeej', '😀a本語aébcbc本', 'bhigiicf', ' xx', 'yyzzz zzz x', '語aa', 'kappa ga', 'edeaciaaghe', '本xa', '語本bc', 'delta beta ', 'alpha alpha ', 'gifgibai', 'delta delta '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("y2l\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("<h\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("3>>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vlld\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("d3l\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu nuw=6
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['eie', '語x😀語éaax', 'alpha gamma ', 'zzz xx  x zzz', 'beta theta ', 'delta  ', 'gidechbe', 'lam', 'eefffgjeeej', 'bcc', 'zzzxxyyzzzzzz', 'ceigfefcbcf', 'bcx', 'xbc', 'did', 'gamma ', 'lam', 'iic', 'fcahihdfhcd', 'beta delta ', 'eta', 'gamma delta  ', ' yy', 'é本😀語語語語😀bcx', 'xx語', 'x語bcabca', 'gej', 'gamma ', 'zzz', 'zzz zzzx', 'beta bet', 'eahceefg', 'beta alpha  ', 'gamma beta ', 'mu ', 'bgcabcdiejc', 'agdhjhjj', 'zzzxx yy  x', 'gamma gamma ', 'gca', 'beta eps', 'bchaiegeeca', 'delta ', 'beta beta  ', 'hcd', 'ébc', 'ééééxéxbc', 'ahdeiechcea', 'yyx x xyyx ', 'éx語', 'bjhecbaccbg', 'fcd', 'zzzx yy ', 'kap', 'jhefbcheage', 'zzz', 'zeta del', 'zet', 'zeta gam', 'the', 'ccigdade', 'yyzzzxxxyy ', 'hfg', '😀本é', 'delta gamma ', '😀語本本語語語éa😀é', 'beta ', 'the', '😀本語', 'beta delta ', 'idecjcfjihj', 'jicdaega', 'mu ', 'fgfgaggiabi', 'fea', '  zzz  xyyx', 'begfdeiihef', '  x xxyy', 'a語bcbc語x', 'egefigbcahg', 'gamma alpha ', 'delta  ', 'iot', 'eta kappa z', 'eta eta eps', 'iota zeta l', 'jie', 'hbaehfif', 'bdcabfja', 'alpha epsil', 'hci', 'alpha ', 'éa😀本語本aé', 'bcx', 'zzzyyxzzz yy', 'delta  alpha ', 'dijifhaeeaa', 'bcbcéaéa', 'hfbdagafcfj', 'hecbadfffgd', 'gdgieaeh', 'alpha ', 'zzz', 'dcfadcebacc', 'ijj', 'aab', 'beta  gamma ', 'aha', 'delta delta ', 'gamma ', 'beta  beta  ', 'alpha ', '  zzzyy ', 'gam', ' yyzzz zzz ', 'delta ', 'hgj', 'beta delta ', '   ', 'eta'])
let g:r = []
normal! gg0
call feedkeys("\<Right>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(75, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ffhbgcae', 'jihgaibh', 'hff', 'xx  xyyzzz ', 'bcdggjhdgcg', '本語bcxaxaéxbc', 'zzzx x x', 'gha', 'haccgjgjhbg', 'cfb', ' zzz', 'dci', 'chagdaab', '😀éa', 'dafaecjb', 'bdb', 'dhd', '   yyx zzzyy', 'accbiiib', 'x  xx xyy', 'iia', 'ahbgdeai', 'x😀é', 'gamma mu', 'beta alpha ', 'xyyxxxzzz yy', 'aax語a本😀é', 'xzzzxyy   x', 'ecbfghhdchc', 'beta alpha ', 'xx😀本bc😀bc😀é', 'icj', 'xxx', 'idfcihhhdij', 'dcgebebhehc', 'eiheahfhhef', 'xzzz   yy  ', 'gamma kappa', 'xxé本é本本é語😀é', 'abcé😀éé語xbc', 'eceibafbfcf', 'gfebjgdbbha', 'cdaadjhahgj', 'gamma ', '本😀aébc😀bc', '本xa', 'bcbcaax語', 'bc😀a本😀x語', 'dbb', 'yyx x x ', 'aaxébc語é', 'zzz', '  x', 'age', '😀xx', 'kap', 'beta lambda', 'jbegdhbjeef', 'x xx    ', '本aa語本語😀😀', 'bbaigghg', 'x yyxx zzzx', 'gfd', 'hgcdccihjfe', 'gamma ', 'iota mu ', 'gjc', '語é本本語語bc', 'jeadaaicjfh', 'iota eta', ' yyzzz  xyy', 'aci', 'alpha ', 'bed', 'cadfcbha', 'alpha th', 'mu ', 'beta alpha ', 'alpha ', 'delta beta ', 'hfcaihadggj', 'alpha ', 'beta delta ', 'hjaigaca', 'eighaecb', 'eebciagaaaf', 'dbhibjbahea', 'dhbabgebcid', 'hjjijiageba', 'zzz   x ', 'gdh', 'zeta mu alp', 'kap', 'bdcjhbie', '語本語bc語本éxébc', 'alpha  gamma ', 'alpha delta', 'eta', 'ahjaaice', 'eibdghic', 'beehabfcech', 'acfchifc', 'x x', 'jhb', 'afiafbdi', '語語bcééé😀x本é', 'ecj', 'yyxx xxyy', '😀é本本😀😀é語ébc', ' xyyyy x  x', 'gamma zeta ', 'theta beta ', 'gamma gamma  ', 'yyyy xx  zzz', 'gamma gamma  ', 'hiccdeaedfb', 'ddcaffbaacc', 'epsilon ', 'iota kappa ', 'alpha gamma '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("dw\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vl<\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("e\<Esc>", 'xt')
call add(g:r, Where())
call cursor(31, 40)
call add(g:r, Where())
call cursor(61, 5)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma delta ', 'beta gamma  ', 'delta delta ', 'alpha ', 'eps', 'bccbiedhgie', 'xzzzxxzzz  ', 'gamma gamma ', 'jhc', 'é本ééa語é😀', 'gcb', 'bjcgbhec', 'xééa😀aa😀', '語aa', 'eps', 'delta delta ', ' xxyyxxx', 'aja', 'ciegdiga', '本é本a😀a本本', 'gamma  beta ', '  zzz', 'é😀😀', 'gamma gamma ', 'beta  delta ', 'xabc', 'jce', 'cbbeidcfbcd', 'eta eta kap', '本aé語😀éa語', ' zzzzzzx', 'hagchhcjhhj', 'alpha gamma', 'zzzzzz  xxx', 'igibaieaaea', 'hhjcfhgjajd', 'theta la', 'jcjgfbaijhe', 'agdieheaigi', 'kappa de', 'xx ', 'idg', 'yyyy', '語ébcaa😀x', 'x😀x', 'hcaagcab', 'jfcfdfifhfj', 'mu iota ', '😀ébc語éxx', 'gei', 'hbiafjag', 'afagiihj', 'eta mu t', 'alpha alpha ', '😀a語a😀a😀é😀本a', 'delta ep', 'epsilon ', '   zzzyyxzzz', 'fha', 'xxyyx zzzzzz', 'faf', 'fceaeaagbff', 'ébc本é😀😀éa語本', 'delta ', 'zeta epsilo', 'mu iota ', 'the', 'efdijgba', 'a本aabcbc', 'bcbgdgie', 'cjchadea', 'gamma alpha ', 'x xx zzz xx', '語本a', 'bdb', 'gfe', '語aé語本aé😀語語bc', 'delta delta ', 'eta', 'aeeagjea', '😀😀xéxéxa', '本xx', 'yyxzzz yy', 'zzzx yy xxyy', '本本😀', 'lambda e', '語bc', 'ééxébcbc', 'theta io', 'ajh', 'fjh', 'hjaagbge', 'eta gamma d', '   xzzzyy', 'epsilon ', 'beta alpha ', 'bgabgbgh', 'mu mu delta', 'jia', 'cbffecid', 'egc', 'eta eta ', 'theta zeta ', 'eggdgfhbahf', 'eej', 'faccaehfcjf', 'ajhacaejdaa', 'delta  delta  ', 'xyyxyy  ', 'iggfabhj', 'ieg', 'yyyyzzzyy', 'bcx', 'iccgcgaa', 'alpha ', 'é語bc', 'zzzyyzzz', 'zeta mu ', 'x xyyxx ', 'deeebaegbei'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(115, 20)
call add(g:r, Where())
call cursor(22, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu nuw=6
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta delta ', 'epsilon iot', 'x語本', 'gbgjhded', 'yy yy xx'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("vh>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(3, 2)
call add(g:r, Where())
call feedkeys("g0\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("G\<Esc>", 'xt')
call add(g:r, Where())
call cursor(5, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma delta  ', 'bdhacjcf', 'agdcejeg', 'x x xzzzzzz', 'ehgfhbeejci', 'gamma ', 'fbajaghb', 'zeta kap', '😀😀語語😀本éa', 'gbhebhbbfgd', 'beta alpha ', 'ejahgegi', 'lambda delt', 'gamma delta ', ' yy', 'yyyy', 'eps', 'fia', 'dieiiibcjed', ' zzz  yy', 'aé語', 'yyxyy  zzz', 'lambda lamb', 'jjj', 'alpha delta ', 'x xyy x x x', 'ahfbbhed', 'jbj', 'alpha lambd', 'beta  delta ', 'delta  beta ', '  x', '本é😀aé語x本', 'dfhiifiaahc', 'ecgiabibcag', 'idgbabjh', 'ehhacjcbgbj', '  zzz xx', 'dchjdiidajd', 'jdabiagf', 'aggjbaieabg', 'éa本a本😀本axé語', 'xbca語語abca本', 'cbdddcgjbea', 'a語語', ' x ', 'ddjeehii', 'jeh', '本語a😀😀本本本😀bc', 'gbf', 'beta theta ', 'delta alpha ', 'gamma ', 'delta delta  ', 'ijjegabf', 'theta iota ', 'ficigcfcecd', '  zzzxx ', 'aiihcefa', 'ébc😀x😀語bc本bc', 'afb', 'beta iot', 'eghjadjb', 'x x', 'iifgcgajhbb', 'bhb', 'mu gamma', 'hig', 'iota mu ', 'the', 'gamma delta ', '😀bcbcé本😀', '😀a語a語😀ébc', 'epsilon ', 'kappa alpha', 'gamma ', 'gamma beta ', 'alpha alpha ', 'delta beta ', '😀😀x😀axbc', 'xa語😀bcéé', 'dcfijjfj', 'gamma  ', 'ebc', 'delta  gamma  ', 'gij', 'dejhdedifjc', '😀bcbc語ax', '😀😀x', 'delta gamma ', 'a語é😀😀x語😀', 'gamma beta ', '本a語xxxxbc', 'eps', 'bifdjaff', 'fgdjhejg', '本bcxbcéé', 'x xzzzx  x ', 'eta eta ', 'zzzx zzzxx ', 'x本bc', 'delta delta ', '😀xx', 'bgdibfac', 'gcb', 'gamma alpha ', 'bji', 'lam', 'kap', 'zet', 'afhjechjcff', 'aeafffebedj', 'bet', 'bc😀', '語本語bca語bcé😀', '語éé語a😀bcbcbc', 'gjjaghfffij', '語😀😀本本語bc', 'delta ', 'ggj'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("db\<Esc>", 'xt')
call add(g:r, Where())
call cursor(35, 5)
call add(g:r, Where())
call feedkeys("dw\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vlld\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ihcceach', 'eps', 'bcé', 'cebchjic', 'alpha iota ', 'mu mu beta ', 'xxbc😀bcbc', 'alpha  alpha  ', 'edaibegi', 'chj', 'bc本', 'hdeeajej', 'delta ', 'ajg', 'gijbhjjb', 'heidbcaa', 'alpha alpha ', 'ichiafiiagc', 'dbi', 'bcbc', 'ceiaeajcadg', 'cdj', 'a語本語a本bc', 'ggb', 'mu eta lamb', 'beta gamma  ', ' zzzx xx  x', ' x zzzx ', 'fggbaibdfjc', 'xxyy zzz', 'lam', ' x yy   ', 'ihfhbfdj', '😀本a', 'iota iota k', 'lambda z', 'gamma ', 'epsilon bet', ' yyx  xx', '本😀本éxébcaé😀', 'hbejebhi', 'bfhgddddjgf', 'del', '語本x', 'cjgjfiefigj', '本a😀ébcébc', 'x  ', '本😀a', 'eddedfja', 'kappa gamma', 'alp', 'agb', 'xxzzz', 'epsilon ', 'yyx zzzx   ', 'eaa', 'x zzz x ', 'ffg', 'iota kap', 'ccahccbj', 'ajg', 'éé本', '本本😀', 'bfdffegd', 'beta  alpha  ', 'ééa語本語éxé語a', 'é語bcxbcxxax', 'aa語😀bc😀本本x😀', 'ggccgfbe', 'the', 'zeta gamma ', 'agibhgaigaj', '😀本本😀abcé', 'yy x x   zzz', 'jcgfjccaihi', 'epsilon ', '本bca😀éébc', 'xzzz xyyyyx', 'alpha  delta ', ' yyyyzzz', ' xxx yy ', 'ejbdjfdd', 'delta  delta ', 'ibj', 'lambda iota', 'yy ', 'hhiffdcj', 'ajf', 'gjggbgaf', 'gamma gamma  ', 'alpha  ', 'cgdehhgiifh', 'ahbjeadf', 'gamma mu ga', 'fejfhehbabh', 'aaé😀語x😀é本😀a', 'kappa ep', 'alpha alpha ', 'djc', 'ahdchfid', 'eta mu alph', 'éxa', 'jedceegchgd', 'hiigdhdhdec', 'alpha iota ', 'delta ', 'bc本', 'xé本x本本本bcbc', 'xxxzzzyy', ' xxzzzyy', 'bcx', 'eiaidhcecic', 'eta zeta', 'beta kap', 'aiijbiahifh', 'lambda zeta', 'xxé😀x😀語x', '語bcxxx語語語本😀', 'jfeebfjbcid', 'beta  gamma  '])
let g:r = []
normal! gg0
call feedkeys("\<Right>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("d3h\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu nuw=6
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['fce', 'yy ', 'iiahbace', 'ejieiiaabhj', 'alpha alpha  ', 'xaabc語é😀語本語', 'edf', '語aa😀éxax', 'dhg', 'gamma ', '  yyzzzzzzx', 'éé😀', 'cdgegbdbgdi', '語本éaa語é語éa本', 'delta delta ', 'yy x zzz', 'zzzxxyyzzz', 'lambda beta', 'alpha ', 'gamma  gamma ', '  yyx yy', 'é😀語xxaé語bc語', 'fdg', 'dgjfidac', 'x😀😀x😀😀éaaéx', 'xxxxxxyyxx ', 'ijbiccbb', 'delta gamma ', 'é😀é', 'delta  ', 'beta gamma ', 'x  yyyyxxx ', 'x  ', 'é語é本本本éx', 'afc', 'bcbc', 'epsilon bet', 'jhdgagagdhc', ' xx', 'bgh', 'yy   zzz', 'gamma beta  ', '😀xéébcbc😀a語', 'delta gamma ', 'degeiiaf', 'ibe', 'é語x', 'jag', 'x語x', 'ibbifhef', 'a語語', 'yyxyy zzzxyy', 'cchagfhccga', 'gamma alpha  ', '語本x', 'delta beta  ', 'fbbiejih', 'gamma eta a', 'ibdjhihj', '😀😀é本語😀bcébc', 'delta ka', 'cdddabie', '  zzzzzzx yy', 'hfb', 'eta', 'gaa', 'gamma beta ', 'alpha  delta ', ' yyxyy x yy', '本aé😀😀a本x', 'eta', 'xbcéé語a本a語bc', 'theta th', 'gebbfejdcaa', 'kap', 'hcfdebdj', 'gam', 'gamma delta  ', 'delta alpha  ', 'alp', 'fahfdjfd', 'dbc', 'alp', 'gdi', 'iota kappa ', 'x😀本語本😀éx本aé', 'eaaijghbgfd', '本語本a語本xaéa本', '😀abcé本bc', 'gamma ', 'faj', 'kap', '本x語xx語語bc語é', 'fjijcaiccff', 'mu ', 'gicbagfi', 'ejgaffedceb', 'xx ', 'gdbfihbebhf', 'delta ', 'theta epsil', 'eps', 'beta epsilo', 'fbh', 'gamma  gamma ', 'jdc', '語ébc', 'beg', 'aai', 'zzzx xyyyy ', 'éa本éa本éa', 'mu ', 'gamma ', '本ax', 'bcx本x本x本', ' xx', 'jccjdhgg', 'beta alpha ', 'ééabc😀x😀語bc', 'bchcaigfhfi'])
let g:r = []
normal! gg0
call feedkeys("k\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vlld\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("x\<Esc>", 'xt')
call add(g:r, Where())
call cursor(31, 40)
call add(g:r, Where())
call feedkeys("<h\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['kappa de', 'afcahcia', 'cgcacjgeiei', 'gamma gamma ', 'alpha  ', '本éxa😀😀語x', 'gamma gamma ', 'delta ', 'gamma eta t', 'gamma  gamma ', '本語bc', 'eaeieghe'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("vl<\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("<h\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys(">l\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("d3l\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['epsilon kap', 'zzzzzzxx yy', 'delta gamma ', 'hgibfahjfij', 'abc', '😀本😀x語bcx', 'fdf', ' zzz', '本語😀a本本abc', '本xé本本aébc', 'djifgiibafb', 'eiajiafdgcf'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("dw\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("o\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vlld\<Esc>", 'xt')
call add(g:r, Where())
call cursor(7, 40)
call add(g:r, Where())
call cursor(12, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['語😀é', 'eps', 'éaxx本😀x😀本bc', 'dfc', 'jce'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("dw\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("g$\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['fbjchhdbgif', 'alp', 'gamma delta ', '本本xxbc本本', 'ejg'])
let g:r = []
normal! gg0
call feedkeys("c2l\<Esc>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("g$\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['mu theta ze', 'edefgfhe', 'theta ka', 'beta delta ', 'ibe', 'eta mu t', 'alpha  beta ', 'aigbcjjjfaf', 'aabcbc😀😀', '本abcbcbc', 'delta delta ', 'yyx', 'cjcijfac', 'zzzzzzxzzz', 'afaabjefiae', 'bcx語bc😀語', 'alpha ', 'yyyyx x yy ', 'jijifjbhacb', 'bca😀x語éa語x本', 'bfbcdgiidid', ' x  xx  ', ' x ', 'gbc', 'hbcebdhb', 'a本é語a😀😀語', 'theta ep', 'jcg', 'beta lam', '😀xx本語bc語é😀bc', 'alpha gamma ', 'bfd', 'xxx yy x', 'yy xyyxyyzzz', 'gamma delta ', 'x  xxx xxxx', 'abc語😀é本😀', 'alpha gamma ', 'lambda g', 'gamma beta ', 'bid', 'delta delta', '本語é本bc本語xaé', 'eed', 'jiccieeghge', 'yyzzzxzzz  ', '本ax😀é語本😀aaa', '😀é😀x😀éé本本bc', '語語😀😀本bca', ' zzzxyy  x ', 'mu alpha', 'ehf', 'beta beta l', 'lam', 'gamma ', 'dcaicbjj', 'daacdbhb', '語本éé本é語é😀語語', ' zzz   x', 'jhcjdihiifd', 'gcbeiegcidj', 'bc語', 'zzzyyzzz', 'xaabcbcx', 'xyyxxyyxxzzz', 'yyzzz zzzxzzz', 'gamma iota ', 'cbjifihh', 'lambda e', 'jcfcbhda', 'xyy', 'dceaedfc', ' xzzz', 'theta lambd', 'bet', 'jihccfic', 'bcé語😀xaé', 'dfagfidgdec', 'hcgajagd', 'ddhffgeifac', 'beta gamma ', 'a本bcx語éa', 'delta  ', 'x yy', 'beta  beta ', 'x xyy xyyyy', 'alpha delta  ', 'gebadfddacj', 'gegebbce', 'hah', 'yy ', 'mu ', 'xxyy', 'icg', 'biaiafbjijj', 'gamma alpha ', 'ccfhdfbg', 'zet', 'xzzz', '本😀語', 'fgbhahjihje', 'zzzx x x', 'lam', 'dcb', ' xx zzzyy', 'dagdejgbgjg', 'alpha ', 'cdfhehbh', 'jibbehgi', 'gamma al', 'delta  alpha ', 'cea', 'alpha kappa', 'dcahbjebgib', 'abc', 'zzz   xzzz', 'bc😀', 'eei', 'a語本éxx😀語語語😀', 'del'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("2l\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("v\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu nuw=6
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zeta kap', '語ébc😀bc😀😀bc', 'ehdiiffhcdb', 'dajgfgdb', 'zet', 'dfifcjecccj', 'jghibdehcbc', '語a本', 'x😀語', 'xzzz  zzzyy', 'gef', '語本bc'])
let g:r = []
normal! gg0
call feedkeys("Vjd\<Esc>", 'xt')
call add(g:r, Where())
call cursor(7, 5)
call add(g:r, Where())
call feedkeys("\<C-Left>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vlld\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("y2l\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bghiggfjbdf', 'alpha ', 'caj', 'epsilon ', 'agj'])
let g:r = []
normal! gg0
call feedkeys("3>>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<C-Right>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vhhd\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ejefddac', 'jdg', 'fie', 'xxx xyyzzzx', 'x yyyy x', 'iot', 'xx yyx zzzx', 'x yyx xzzz ', 'éébc語a語bc', 'hdiejceg', 'bgi', 'zzz'])
let g:r = []
normal! gg0
call feedkeys("vhhd\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("3<<\<Esc>", 'xt')
call add(g:r, Where())
call cursor(6, 20)
call add(g:r, Where())
call feedkeys("G\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu nuw=6
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' zzz', 'fif', 'bch', 'mu ', ' xyy   yy', '   yyxxyyxyy', 'x  yyyy ', 'ibebacdb', 'alpha ', ' xyy', ' xx', 'gam'])
let g:r = []
normal! gg0
call feedkeys("y2l\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vlld\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("dw\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma ', 'zzz', '  x', 'lambda b', 'dbbhfdgg'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(5, 5)
call add(g:r, Where())
call feedkeys("3h\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("gk\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("o\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu nuw=6
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zzzzzz yy', 'lam', 'gam', '語語語a本bcx語😀bc', 'xyy'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("\<S-Right>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['jaajaifh', 'kappa theta', ' yy', 'kappa io', 'ebf', 'iota beta z', 'alpha delta ', 'beta beta i', 'x  ', 'giceefhc', 'yyzzz', '  yy'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("d3l\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("2l\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 5)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta  ', 'ggghgjhi', 'gamma alpha ', 'zzz zzzzzz', 'yyzzzxzzz  '])
let g:r = []
normal! gg0
call cursor(3, 5)
call add(g:r, Where())
call cursor(5, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu nuw=6
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['djdaedbi', 'alpha ', 'gamma alpha  ', 'ffegaaab', 'cbh', 'fajccfigeah', 'zeta the', 'gihejjai', 'lam', 'jhf', 'alp', 'gamma ', '語bc', 'alpha  alpha ', 'bc語', 'cfbffijbghd', 'baa', 'zzz zzzx', 'bcébc😀😀語語語a', 'gdaebcjf', '😀語語xaax本', 'delta ', 'alpha ', 'gamma  ', 'gamma beta ', 'eta epsilon', ' zzz xyyyy ', 'alp', 'gamma epsil', 'geb', 'dibjcjcgbda', 'afijggcfedh', 'beta  delta ', 'alpha ', 'alpha  ', 'yyx yyxyy', 'xaéé😀bc語éaa', 'agj', 'ccc', 'fbfgibicgfh', 'zzzyyyyzzz', 'epsilon ', 'idi', 'djihedaa', 'bcéa語本a本', '😀語a', 'gamma  delta ', 'cbdbadjaejg', '😀xx😀語axé', 'ajhacabfeei', 'jehdijfa', 'kappa alpha', 'cbajifcf', 'gjd', '語本a語x😀bcéé本', 'jffjafacfid', 'cfhiehcg', 'ccdgifahhbc', 'kappa gamma', 'dgefeibf', 'degejeje', 'gam', 'daffgibabhe', 'gcj', 'x語aa本xxaa本bc', 'abajdehgaca', 'alpha gamma ', 'xxxzzzzzz', 'yyxyyxx ', 'beta beta  ', 'zet', 'fcgefjab', 'delta gamma ', 'eta kapp', 'xxxzzz   x ', 'eta alph', 'x xxzzz zzz', '本😀a', 'zzzyy zzz', 'ibcfjehe', 'aeibjhjf', 'gamma gamma ', 'mu ', 'gamma delta ', 'gamma beta ', 'beta ', 'kap', 'cbb', ' zzz xyyzzz', 'biebhhciaee', '語x😀a語aabc', 'cidhhgae', 'dhc', 'fee', 'ébc', 'delta  ', 'zzz', 'lam', '😀xéé😀bcé', '😀bca😀本bc', 'djiegdgciai', 'the', 'daghecibcdb', 'mu beta ', ' yy', 'gamma alpha  ', 'xxyyzzz  zzz', 'bca本bc本ax本😀', 'gamma beta ', 'alpha epsil', 'x本😀', 'gac', 'jfcbjbec', 'lam', 'ggceiccagfc', 'abi', 'yy xxyy yyx', 'eih', '本xx本😀x本本', 'ace'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("g0\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("k\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['agb', 'aed', 'gamma mu', 'jeediiihcgd', 'x本😀é😀a本本xbc'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys(">l\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("y2l\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bc😀', ' x zzz  ', 'alpha beta ', 'bbe', 'afgiiebbehb', ' yy', 'gamma ', 'lam', 'baifjgfg', 'gam', 'beta bet', 'gam', 'jachgfgj', 'dciecidh', 'bcxbcbc語xbc', 'gdjbehah', 'aaxabcaé', 'gamma  delta ', 'ffe', 'lambda z', 'éé😀', 'delta ze', 'é😀語😀本本ébc', 'xx ', 'beta ', 'cch', 'cid', 'dcd', 'delta alpha ', 'delta ', 'gamma beta ', 'cajjjdga', 'ddjacbef', 'bcb', 'cdgcbjhdhah', '   ', 'mu delta ep', 'jbj', 'mu eta delt', 'delta delta  ', ' zzz', 'yyx', '本本本本ééxx', 'bjgifjdhgca', 'x本😀', 'delta ', 'iiacbcjd', 'bc本語xbcx本語é', 'gamma  alpha ', '😀本語xx語x😀éxa', 'gdfhecfefbg', '語éxbc本語本bc本', '   zzzyy', 'yyyyxzzzzzz', 'zeta beta d', 'iota eps', 'delta delta ', 'lambda t', 'adddfdhafji', 'del', 'beta beta ', 'bc😀', 'xé本', 'aébc', 'yy xzzzx', 'gamma ka', 'efh', 'yyxzzzx yyzzz', 'mu ', 'bcdhhgda', 'a😀bcxé語a😀a語', 'alpha delta ', 'beta ', 'bhbfjfde', 'yyyy x zzz', 'ccc', 'baeahhghhej', 'cjfbgfabidd', 'delta be', 'éa😀aaxé語bcbc', 'iafcfefgdcd', 'xyyyyx yyyy', 'bc本', 'eps', 'alp', 'alpha gamma', 'gamma alpha  ', 'yy  yyyy', 'delta  beta ', '😀xbcabca語😀😀', 'beta  ', 'delta ', 'delta alpha  ', 'aidgdcgj', 'hcj', 'ééa', 'beta delta  ', 'eta thet', 'alpha gamma ', 'alp', 'fccdjifjhdd', 'zeta gamma ', 'afa', 'igb', 'beta beta ', '語bc本xébcaéa', 'alp', '本語bcbc😀bc', 'iot', 'mu mu al', 'x😀ébc本😀😀ébc', 'iota alpha ', 'gamma gamma ', 'lambda alph', 'idbccfhd', 'beta delta ', ' xyyyy x', 'fhedbabd', 'geahbefg', 'jecibgig'])
let g:r = []
normal! gg0
call feedkeys("v$d\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vl<\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ggh', 'yyx', 'fhf', 'zzzzzzyyyy ', 'bcc', 'xzzz  xzzz', 'delta delta ', '語語語', '😀a😀', 'beta  delta  ', 'hcj', 'xyy'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("h\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Vjd\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("3<<\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("xp\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['eejejebdaej', 'x x  xxzzz', 'theta la', 'zzz', 'del', 'jeafbjfc', 'alpha delta ', 'abafdedihhh', 'edj', 'hcj', 'a本本本本😀aa', 'beta alpha '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(5, 2)
call add(g:r, Where())
call feedkeys("3>>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vl<\<Esc>", 'xt')
call add(g:r, Where())
call cursor(5, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu nuw=6
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['語é😀bc😀éa', 'aig', 'gaa', 'yyxyy   yyzzz', 'xxzzz', 'alpha gamma  ', 'alpha mu la', 'delta ', 'bjhcaffdfhc', 'alpha delta ', 'ijhhafhj', 'eta'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(9, 2)
call add(g:r, Where())
call feedkeys("3>>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['fbbbfbbc', 'cejbegbd', 'xzzz', 'beta ', 'xxx'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("h\<Esc>", 'xt')
call add(g:r, Where())
call cursor(5, 5)
call add(g:r, Where())
call feedkeys("vhhd\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("2dl\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['é語本a語ax語', 'dec', 'jaagighifif', 'bab', 'zzzx    ', 'cge', 'ieg', 'ehaeieac', 'gamma alpha ', 'feachjge', '語ééxébc本', 'zeta eta', ' yyyy zzzxx', 'a本😀😀éxbc😀語bc', 'eah', 'yy xyyxzzz', ' yy zzzx x ', 'xé😀', ' yy', 'jbcdgjja', 'bcéé本xa語本本語', 'alpha ', 'aibaeghe', 'a😀bc語ébcéé本', '😀aé', 'theta et', 'alpha delta ', 'beta alpha ', 'x zzz zzz x', 'yyzzz xzzz', 'epsilon eps', 'é本😀語😀語本é本bc', '語a本xxéa😀a😀x', 'ghbfjabi', 'delta lambd', 'lam', 'fejhdjffjaj', 'xyyzzz x', 'eps', 'delta ', 'cheegdgeicc', 'delta ', 'é😀bcx本éa本éé', 'a語😀', 'fcd', 'hjd', 'beta beta ', 'alpha  alpha  ', 'haggciec', 'gamma gamma ', 'kappa et', 'del', 'beta alpha ', 'ifhbifegbgg', 'bc語', 'eta', 'gamma beta ', 'eihbcgfdejh', '  xx xxzzzyy', 'x本本', 'zet', '😀é語語é😀語x', 'cbbcgbdcbif', 'bachidbg', 'xxxyy xxxyy', 'xxa語aébca😀a', 'beta beta ', 'mu epsil', 'kap', 'baf', 'jidbgdab', 'ddifjbdj', 'aab', 'jje', 'dhgfbbgfgid', 'beb', 'deb', 'fbc', 'zzz   zzzxx', '  zzzyyyy', 'gamma ', 'xxxxbcé本語😀x', 'delta  delta ', 'xzzz', 'zzz yyxyy  ', 'gbgbicbadic', 'hjegdiha', 'mu epsil', '語本😀', 'alpha ga', 'alpha kappa', 'aib', 'bcxbc本ééxbc', 'fhhgcejgaif', 'hjc', 'hcchhbgihba', 'jbbddjbb', 'lam', 'kappa et', 'alpha gamma ', '語😀😀本本bc😀😀bc', ' xxyy xyy', '😀bcbcbcx', 'beta delta ', '😀a😀本abcx', 'ccieiabfifi', 'fhdcafdefbg', 'ax本', 'gamma ', 'afe', 'eta', ' xzzzx zzz ', 'a語本ébc本本本本é', 'alpha ', 'beb', 'delta alpha  ', 'gamma ', 'x  ', 'xxyyxxx yy ', '😀😀bc本a本bc語a'])
let g:r = []
normal! gg0
call feedkeys("i\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Vjd\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("gg\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("v\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<C-Right>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['jij', 'cbichghjjga', 'bcd', 'epsilon ', '😀bc'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("vlld\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vlld\<Esc>", 'xt')
call add(g:r, Where())
call cursor(4, 5)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma alpha ', 'egb', 'jbgefhbfjeb', 'gamma beta ', 'x zzzx zzz', 'bc😀', 'dfdigcdi', 'ifg', 'gfdfejgi', 'delta  ', 'icf', 'x  ', 'ibecgggg', 'beta iot', 'efh', 'bbhedachjed', 'x yy', 'acdgedbc', 'x😀😀語😀😀xx😀😀語', 'yy xzzz ', 'éa本', 'bdd', 'gejjfjaedac', ' zzz     zzz', 'é語x', 'gamma delta ', 'ajfbajhf', 'alp', 'zzz', 'dcfebacgiad', 'zzzzzzyy', '語bc', 'a本x語語é語語', ' xx', 'bc😀', 'a😀語', 'jdh', 'iota lambda', 'bcj', 'eps', 'yyzzzxx ', '語aax😀本本bcaé', 'yyxyyxyyyy ', ' zzz', 'agfdcjibjej', '本😀aéxé😀xbcé', 'yyx', 'delta gamma ', 'gamma  gamma ', 'delta ', 'alpha beta ', 'bet', 'xx zzzyy', 'iot', 'yyxxxxyy', 'epsilon lam', '  x', '本aé', 'gam', 'jae', 'jib', 'bdd', 'djbcggcd', 'alpha ', 'ajb', 'x   yy yy x', 'alpha gamma  ', 'éx語éé語aé', 'x😀語', 'bdi', '本x語語😀ébc', 'é😀xxé本😀xax本', 'alpha  ', 'ihggigad', 'ajb', 'alpha gamma ', 'alpha ', 'xxzzzx xx yy', 'ifficfjfcjb', 'zeta lam', 'alpha alpha ', 'alpha ', 'alpha gamma  ', 'beta kap', 'x本x本a😀abc', 'hbb', 'icacdhff', 'cffjigcd', 'jab', 'zzz', 'delta ', '😀bc', 'xxzzzxyyzzz', 'fegigicd', 'dhaafgagaee', 'fiiecgggjdd', 'yyzzzyyx', 'fhbahgdigge', 'beta  beta ', 'beta gamma ', '本é語', 'eta zeta', 'kappa alpha', '本x本bc本bc😀aé', 'adfbiacc', '語本bc😀本éa本xbc', 'x zzzxzzz zzz', 'ajbcfgjj', 'xxxxx yy xx', 'bdjfeceidjg', 'gbbeeiigjfi', 'alpha et', 'é本xaa語éx', 'zzzzzzyy x ', 'zzzxxzzz', 'gamma alpha ', 'x zzz  yy', 'zzzxx xzzz', 'eps', 'gamma  gamma '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("h\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("3h\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vlld\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['kap', 'bceegiae', 'aa語aéx語a本bc', 'zeta gam', 'x  '])
let g:r = []
normal! gg0
call feedkeys("$\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("<h\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<C-Right>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("w\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("dw\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bc語ébcbc', 'ief', 'kappa lambd', 'x zzzxyy', '😀é本bcéé本éé本', 'kap', 'abca本語a本éx😀', 'epsilon ', 'delta ', 'axbc', 'bca', '本éé語😀xéa', 'efbacijicih', 'zzz xyyyy', 'xxxxyy  ', 'zzz', 'gamma gamma ', 'ajc', 'gamma theta', 'ggh', '  xzzzxx xx', 'a本語aé😀本語xé語', 'iajcjaacfag', 'bcx', 'gjeddbibecf', 'fadbjffeddc', 'bbbehbghbca', 'aha', 'bad', 'delta gamma  ', 'epsilon ', 'zeta mu ', 'iota bet', 'beta  gamma ', 'edc', 'beta gamma ', 'gamma ', 'ihhfeafe', 'ffa', 'delta alpha ', 'ajeghcbe', 'dfa', 'jch', 'delta ', 'delta  delta ', 'chh', 'yyzzz  x', 'jcc', 'hjj', '語a語éa語é本', 'hbcbjadfecg', 'kappa io', 'alpha delta ', 'ejj', 'abcéxx本bc本bc', 'alpha  ', 'yyzzz yyx x', 'gamma  gamma  ', 'jafheicb', 'bc😀語本bca', 'alpha  ', '本bc本本a😀x', 'eig', 'gbaehicbcef', 'ccfbgadchdh', 'alpha ', 'alpha beta ', 'lambda d', 'gifdfijggai', '語本x', 'alpha theta', 'axx😀語本bc', 'jdjjeeejeia', 'fbf', 'alpha theta', 'iot', 'gamma theta', 'epsilon alp', 'dfadidfcdbh', 'gamma beta ', 'yyyy', 'hji', '  yyzzz zzz', 'alpha delta', 'iifbiice', 'baa', 'yyyyzzzyyxx', 'cdh', 'xé本bcbc😀本語a', 'eps', 'djb', ' zzzzzz  xx', ' yyx xyy', 'bahacbidaaj', 'beta gamma  ', 'iot', 'alpha be', 'alpha ', 'yyxxx yy x ', '本語😀abcé語', 'ax本本é😀éabc😀', 'fjggficj', 'befedafj', 'dbi', 'adjgcgedfgh', 'alpha alpha  ', ' zzzxxzzzxzzz', 'egiaicdigef', 'hci', 'yy xxzzzyyx', 'adi', '  xxx    x ', 'gamma delta ', 'epsilon gam', 'gam', 'xx zzzyy', 'zeta iot', 'jejieddh', 'fijgcafjafc', ' xyy'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(93, 1)
call add(g:r, Where())
call feedkeys("g$\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vl<\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("a\<Esc>", 'xt')
call add(g:r, Where())
call cursor(31, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma gamma ', 'cgjfghij', 'ied', 'bca😀aa本😀', 'the'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("v$d\<Esc>", 'xt')
call add(g:r, Where())
call cursor(4, 5)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma alpha ', 'alpha gamma ', 'icj', 'kappa ga', 'yyxxyyx ', 'ifcfghhibhe', 'bcbc', 'yyx xzzz', 'ggihchjd', 'jcciciggfeg', 'degbibci', '  x zzz ', 'fdecgaajdab', 'xxyy', 'ébc😀bcx😀', 'zeta eta be', 'fbdaifhb', 'dbcfdhhg', 'beta  gamma  ', '本😀語本語語xbcxbc', 'gamma kappa', '語語😀本bcébc語a', 'ajb', 'fbgcibgd', '語本bcbcéx語本a', 'jjg', 'ehaeebie', 'xéé本a語本xbcbc', 'gamma gamma ', 'eta', '語aa', 'alp', 'ebagffgf', 'epsilon del', 'xzzz', 'yyx xxyyzzz', 'gamma ', 'ajjaeejbhbd', 'iegejigcahb', 'beta gam', 'beta ', 'zzz', 'ahhiddcdicb', 'ajidedigbjb', 'ehdecgehbfi', 'gamma ', 'delta alpha ', 'eihiaceieja', 'x  x  xyy', 'xzzzyyzzz', 'eajdfjai', 'xax', 'gamma  ', 'lambda lamb', '  xzzzyy  yy', 'igehgcgh', 'epsilon mu ', 'jbjbebcg', 'xx zzzyy', 'delta delta ', 'alpha  ', 'bghgjhehfje', 'ieacaciibfe', 'x yyzzz yy ', 'delta de', 'iid', 'alpha beta ', 'axxéaxabcaa', 'bec', 'gjdfagce', 'epsilon ', 'zet', 'aa本', 'zzzzzzyyzzz', 'alpha delta', 'the', 'theta mu', 'bggecihb', 'xxxyyxyy  yy', 'iota eta be', 'bet', 'gbaaafbggib', 'igebaibj', 'adi', 'zet', '本aaa本bcé', 'yyx  x  x zzz', '  x zzzyy', 'kappa th', ' xx', 'alpha gamma ', 'yyyy', 'yy yyxzzz', 'beta eta', 'xxé本bc😀😀xabc', 'iot', 'cdejbjicbfj', '😀語語', 'hfjjjhdd', 'alpha delta ', 'delta delta ', '本😀x', 'alpha iota ', 'delta mu', 'gamma  gamma ', 'aé😀xaxé本aé本', 'alp', 'xxx xzzzxzzz', 'iota kap', 'zet', 'ifjahcgdhhj', 'zeta epsilo', 'dhbaejhi', 'iota alpha ', 'alpha  ', 'delta ', '語x本語語a本bcbc', 'beta  beta ', ' xyy', 'beta mu '])
let g:r = []
normal! gg0
call feedkeys("<h\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<C-Right>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(30, 2)
call add(g:r, Where())
call feedkeys("l\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu nuw=6
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['jhi', '😀😀😀語😀x語語本ébc', ' xzzz', 'jbcbjbgh', 'cjc', 'lambda b', 'del', '本本x語ébcé😀é😀', 'ehe', 'epsilon ', 'delta ga', 'delta eta z', 'aé本aéx本bc', '😀bc本abc本', 'zet', 'addadjeffjc', 'a本a', 'dhe', 'iota lambda', 'mu epsil', 'iihajhcj', 'ccd', 'delta ', 'delta  ', 'beta ', 'theta theta', 'a😀bcx語bcéaa', 'gif', 'ead', 'beta beta ', '本bc', 'xyyx x  zzz', 'gamma  delta ', 'bafhdcjhbhb', 'ijgegeeehgj', '😀x本語bcéabca', 'xyy', 'cjgehaejfgi', 'fgg', 'fbgideed', '語bc語éxxébc語', '語éaabc語x', 'ghaacdibaib', '  yyzzzx', 'theta be', 'theta al', 'gamma ', 'gamma ', 'alpha eta z', 'x本本本x本語a😀bc', 'edbdaaaedaf', 'hbfdbfef', 'cefihfheada', 'baedigfehaa', 'xx zzz zzz ', 'gamma ', 'beta ', 'gamma  alpha ', 'dbe', 'xx x x x zzz', 'yyx xx yy', 'ffj', 'eps', 'fjf', 'dijhdjaf', 'fffcgafd', 'gamma ', 'xébc本é😀abcx', 'gamma delta ', 'delta ', 'gamma gamma  ', ' xyy', 'delta alpha ', 'é語bcbcbc', '😀axx😀a😀bc', 'lambda epsi', 'x x', 'cifcbead', 'gbe', 'aabeifidbge', 'gamma  ', 'ccj', 'bhg', 'ace', 'mu alpha', 'geg', 'chfbiccj', ' yyxyyxx', 'gamma ', 'alpha  delta ', 'cjhaejiegga', 'jcfceeih', 'x  zzz x', 'gdi', 'yy  yy   yy', '   zzzzzzzzz', 'eta iota', 'hab', 'jgfbdfaf', 'xa語', 'jga', 'jjfhceaj', 'yyzzz', 'gamma gamma  ', 'alpha et', 'dgadcaafafg', 'yyxzzzx xyy', 'alpha gamma  ', 'alpha alpha  ', 'egeehcjaeca', 'theta io', 'yy xyy xxxx', 'ich', 'delta beta  ', 'bcb', 'eifaebgcjch', 'xyy zzzyy', 'iga', 'xaa語語é本bc', 'dchdcigicii'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("\<S-Right>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("2dl\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys(">l\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vhhd\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['語ééxaéx語語xbc', 'abcabcéx', 'iba', 'alpha  delta ', 'eta lambda ', '😀😀x', 'xxyyxzzz', 'é😀bcxa😀本', 'delta gamma ', 'alpha delta ', 'gamma delta ', 'ggecfgcg'])
let g:r = []
normal! gg0
call feedkeys("xp\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("G\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vl<\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu nuw=6
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['本xéxéx語x本語語', 'ddbjhaja', 'gam', 'del', 'ajgghihf', 'jhjffhjadje', '本ébc', 'x xzzzxyy', 'eeaeigbbcib', 'gam', 'é😀語本é本bc', 'xyy'])
let g:r = []
normal! gg0
call feedkeys("c2l\<Esc>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("i\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call feedkeys("y2l\<Esc>", 'xt')
call add(g:r, Where())
call cursor(8, 5)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ifb', 'faacbbihcfa', 'gcdiibih', 'gamma ', 'heb', '語語語', '本語axbc語x', 'ébcabcx本語😀a', 'alpha beta ', 'ddi', 'geiacged', 'delta alpha ', 'bc本本é😀éébc語', '本語a', 'ajgdfcghfjd', 'bhj', 'cahbjcibafh', ' zzz', '語xabcbcéabc', 'che', 'ihbabgbcgca', 'alpha alpha', 'é本bcabcx', 'hbfiiahf', 'xéx', 'gamma mu', 'ccdbhhjh', 'xzzzzzzyyzzz', 'zeta theta ', 'x xx x  ', 'jajejfhe', ' xzzzxxx', 'x x', 'iac', 'zzzxzzz ', '語aaébcx😀', 'delta gamma ', '本😀😀é語a😀axbc', 'diifegfdacc', 'aad', 'zzz', 'beta delta ', '😀abcxbc😀', 'é本語語xéé😀xbc', 'alpha alpha ', 'gam', 'xxxx xzzzxx', 'aé本xx😀😀😀aé本', 'xbc本語a語😀', 'eiadihgg', 'delta alpha ', 'abb', ' zzzzzzzzz', 'yyxxxxx ', 'axx語語bca', 'afi', 'gamma gamma  ', 'abca😀bca', 'delta  gamma ', 'diaadeec', '語語語', 'x😀語語本bca', 'dhadiece', 'delta ', 'aéx本語axx', 'ébc', 'iccafhij', 'beta delta ', 'iddaccihieb', 'fajibece', 'del', 'éé本', 'eta', 'fjj', 'the', 'bc本', ' zzzzzzyyyy', 'edd', 'eta iota de', 'fhecijcg', 'jicfhggi', 'epsilon ', 'éxébc😀本xa😀bc', 'alpha alpha  ', 'gamma  beta ', 'yyzzzx zzz', 'xyy zzzyyzzz', 'delta alpha  ', 'fba', 'bdidhdagcej', '本bc語x本bcxbc', 'jceicfha', 'gje', 'aji', 'bjj', 'alpha  ', 'xxx  zzz', 'eeh', 'gehdgjhc', 'hbbdebed', 'delta delta ', 'iej', 'hcajggffhfa', 'a本語', 'theta al', 'diefibbcgfe', 'jgi', 'cjicebhgdha', 'zzz', 'bcx😀aé😀x😀x😀', 'alpha  beta ', 'jiacbbfegfj', ' zzz zzzzzz', 'a語é', 'zzzx zzz  x', 'icgfbdii', 'alpha gamma ', ' xxzzzxx', '本aa', 'the'])
let g:r = []
normal! gg0
call cursor(58, 5)
call add(g:r, Where())
call feedkeys("c2l\<Esc>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vlld\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<Right>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vh>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['jdbhadje', 'dgd', 'bc語😀語éax', 'delta gamma ', 'theta alpha'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("y2l\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("v$d\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("c2l\<Esc>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta  gamma  ', 'jabcjahedgf', 'ieiejfeheag', 'dabeabie', 'lam'])
let g:r = []
normal! gg0
call feedkeys("$\<Esc>", 'xt')
call add(g:r, Where())
call cursor(4, 1)
call add(g:r, Where())
call feedkeys("dw\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bfggfaihccd', 'gaiaffce', 'kap', 'alp', 'bjjjhedhadh', 'beta ', 'beta ', 'gamma ', 'eps', 'gamma ', 'aai', 'é😀本語aéébcx語'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call feedkeys("b\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vlld\<Esc>", 'xt')
call add(g:r, Where())
call cursor(11, 40)
call add(g:r, Where())
call feedkeys("vhhd\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu nuw=6
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cedhjhfdhgd', 'beta  alpha ', 'xbca語bc😀', 'alpha  beta ', '😀a😀', 'ddh', 'iota kap', 'gcijifgeiah', '語語aa本😀ébc本😀', 'eieaidcf', 'yy x yy yyzzz', 'gicjichc'])
let g:r = []
normal! gg0
call cursor(12, 1)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call feedkeys("y2l\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("dw\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['yy ', 'ghabbhhf', 'delta delta', 'epsilon bet', '本x本😀語語bc', 'lam', 'xbc😀bc語a', 'xéx', 'iota iota e', 'mu gamma', 'ededdgcgjhf', '😀bc', 'yyx xzzz zzz', 'gigheief', 'aa語', 'delta be', 'beta  gamma  ', 'eta zeta al', 'hjg', 'xyyxx x ', 'beta beta beta  ', '本aé', 'xx本xé語語é本😀bc', 'eed', '語本ébcééx', 'icahgfcfede', 'hii', 'zzz', '語xéaaxbcé本x', 'alp', 'delta beta ', 'theta ze', 'zzz', 'bcx', 'iota bet', '  x', 'yyzzzyy ', 'bet', 'cjgcdejiacc', 'bc本', 'zzz', 'bgbfhagafie', 'delta gamma ', '本é本語本xx本', ' zzz', 'gejabghj', 'beta gamma  ', '😀xx', '😀語é', 'beta ', 'alpha ', 'hbbhjegbhbj', 'éxa', '語é本語xa本éa本é', 'dccaghic', 'bgfbffiefba', 'iaf', 'dgc', 'echghdhgfga', '本語本😀😀aé本ébc', 'gam', 'bgjfibjf', 'ebd', 'bgeifigc', 'gabffddibdi', 'ebbbaiachdh', '本abc本xx😀bcx', 'yyzzzx  ', 'a語x😀本bc😀éé本', 'éé😀😀本xéé', 'gamma ', 'x😀abcxxé', 'mu lambda k', 'eta thet', 'aaiaibiejih', 'ieb', 'yyx', '本a語', '  yy', 'xaa語ébca', 'iota eta', '語xbcébcx', 'yy ', 'the', 'gbi', 'delta io', 'fhbficgfddg', 'zzz  xzzz', ' x ', 'x  x   zzz ', 'kap', '本éx語x😀😀éx本bc', '語語本a本語é本', 'bcbcxa😀😀', 'jag', 'eaebdjahfih', 'bcx', 'chc', 'ahdcdidd', 'zzzzzzxxyyyy', 'gamma gamma ', 'gamma beta ', 'jbidbicb', 'bcxx本語語語', 'hfadafid', 'x😀éé😀é本本語😀😀', 'iota mu eta', 'aiaheadiddj', 'deadbeeb', 'xyyyy   ', 'hbbhedieggh', 'fcejchbi', 'xzzzxyyzzz', 'bcbcffcehji', 'beta delta ', 'agccffecicg', 'gamma ', 'del', 'mu lambd', 'epsilon '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("xp\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("xp\<Esc>", 'xt')
call add(g:r, Where())
call cursor(60, 1)
call add(g:r, Where())
call feedkeys("\<Right>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bet', 'cjchhifd', 'bbehahifhhc', 'fcj', 'x  '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("3>>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("y2l\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("2dl\<Esc>", 'xt')
call add(g:r, Where())
call cursor(5, 20)
call add(g:r, Where())
call cursor(2, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dbedchcfbee', '😀語bc', 'afgeaidbfcf', 'alpha ', 'beta alpha ', 'alpha delta ', 'geegfehggdb', 'éabc', '語本xééébc', 'hgbbdahajjd', 'gajcfbje', 'jhgeageb'])
let g:r = []
normal! gg0
call cursor(6, 20)
call add(g:r, Where())
call feedkeys("vl<\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("d3l\<Esc>", 'xt')
call add(g:r, Where())
call cursor(5, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['iota iota l', 'gamma alpha ', 'ghdejhii', 'icfjjbcc', 'delta alpha  ', 'dfd', 'baeiecbehaa', 'é😀語xé本語a語語本', 'x xzzz zzz ', 'alpha zeta ', 'zzz', '本語😀😀é語ébc😀x', 'ébcéaéaa', 'a本本😀語a本x', 'gamma ', 'eeb', 'aaébcaé語😀é😀', 'epsilon ', 'xbcbcbcxbcé', 'gamma gamma  ', 'xzzzxyyzzz', 'alpha alpha  ', 'xxyy xzzz', 'fcejidac', '  xyyxxx', 'bcééxé😀😀aabc', 'bjf', 'idhbhjbg', 'jga', 'eeefhdje', 'beta ', 'beta gamma ', 'ahjhdcicfcb', 'delta alpha ', 'ddc', 'aadghhej', 'xzzz  x ', '語bc語é本本bc語😀', 'xxzzz', 'gamma  alpha ', 'zzzzzzzzz', 'zzzx x x', 'gdffbfgh', 'hci', 'delta beta ', 'deb', '😀xxa😀x本a本😀bc', 'theta gamma', 'iee', 'yyx yyxzzz', 'xyyxxxx ', 'gamma ', '本xx', 'gamma delta ', 'x本é語bca語', 'ejj', 'é😀aa語xa語éxé', 'bdafihhg', 'alpha  ', 'zet', 'delta ka', 'zzzx  x yyyy', 'a😀bca語本xaé語', 'fdg', 'facciaai', 'aba', 'abc本bc本😀', 'epsilon ', 'dadbjaabheh', 'ajd', 'ebdeiebbfjg', 'zzzxx xzzzzzz', 'jijcihidfag', 'beta  alpha ', 'fgdgfdih', 'alpha alpha  ', ' yy xxyy', 'eta alph', 'beta epsilo', 'lambda beta', 'hccaieacgha', 'beta theta ', 'hhbbfbdifdj', 'x語本', 'xxyyx yy', 'delta zeta ', 'gamma ', 'delta alpha  ', 'hed', 'biihiajhage', '本xa😀語bca', 'dfh', ' zzzyyyy', 'é語xéx語bc', 'gamma gamma ', 'yyyyyyxzzz ', 'jgbjgfee', 'delta  gamma ', 'alpha beta  ', 'gamma  gamma ', 'x本ébcxbc', 'ibb', '語bc😀a😀aaaéa', 'alpha alpha ', 'eda', 'caahcfdijgf', 'zzz', 'a語bc本本aa', 'beta gamma  ', 'alp', '本éé😀語xbc', 'echhdaaebjc', 'gamma alpha  ', 'iajahacjice', 'alpha beta ', 'jdh', 'bee', 'beta iota m', 'dbfdedefbea', '語é語'])
let g:r = []
normal! gg0
call feedkeys("db\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vhhd\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Vjd\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zeta eta et', 'ehjfdeie', 'hae', ' x zzzxzzz', '語abc'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("d3l\<Esc>", 'xt')
call add(g:r, Where())
call cursor(4, 20)
call add(g:r, Where())
call feedkeys("Vjd\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu nuw=6
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['hfccdihi', 'zet', 'eigjhaje', 'beta gamma ', 'yyxyy yy', 'bahgdjahfca', 'ija', 'cdj', 'beta beta  ', 'agdbfdfh', 'beta zeta d', 'bgc', '本語語', 'bgh', 'hiaaibcffdh', 'ebdfdgcdigh', 'xzzz yyzzz ', 'hhigjgbj', 'theta io', 'zzz', 'éx本', 'fhe', 'delta gamma', 'eta mu thet', '語bc😀xéé本', 'hecdfhgghag', 'ffjdbcce', 'ccgeghhefid', 'cjgbfidjffd', 'iota beta i', 'fgb', 'ecb', 'delta beta  ', 'eifjddgaibd', 'iota epsilo', 'zzz', 'iot', 'bga', 'jce', 'iota bet', 'ghb', '語x本', 'delta gamma  ', 'gabedcfgifg', 'beta  alpha ', 'ieedagdc', '😀😀bc本本éaé語é', 'fbe', 'idf', 'hhc', 'jia', 'zzzyyx x', 'zzz xzzz yy', 'x本本', '本aabcé語bc', '本本本', 'gce', 'bcbc', 'xx yy  zzz', 'lam', 'x xyyxyy', 'zet', 'delta ep', 'zzz', 'dhf', 'hde', 'iota eta', 'hhejgdfjeab', 'jajcdccg', 'gegjgjdg', 'gamma gamma ', 'bha', 'x  zzzyyyyx', 'beta delta ', '本é語😀aéabc本bc', 'alpha gamma  ', 'gfbdeiehghc', 'gia', 'jdcfahhj', 'dgg', 'bet', 'gamma et', '本本x', 'afdjfdafejb', 'alpha  beta ', 'ggbcaaaejgc', 'ccchhcae', 'ghc', ' yy', '本本本bc本ébc', 'edbfifai', 'ceedfeei', '語😀😀', 'zzzxxyy xyy', 'delta beta  ', 'ije', 'gamma delta ', 'gamma beta ', ' xzzz', 'ccjfigjajgc', 'alpha mu', 'éx本本éxaaa😀bc', '語ébc😀😀a本', 'beta beta ', 'cdh', 'eps', 'jebcgedj', 'bcbc', 'zzzx x  ', 'mu eta zeta', 'é語😀', '😀a語', 'cfbefahb', 'x   zzzzzzx', '本bc語xéxa', 'bha', 'eabaaeec', ' yyxxx    x', 'gge', 'cffiaaeb'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("vh>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(40, 5)
call add(g:r, Where())
call feedkeys("y2l\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("a\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("2l\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['é😀本bcbcbc', 'gamma ', 'aijigddh', 'x本x', 'beta gamma  '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("vlld\<Esc>", 'xt')
call add(g:r, Where())
call cursor(4, 20)
call add(g:r, Where())
call feedkeys("y2l\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vhhd\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zet', 'idihacjf', 'gamma gamma ', 'beta ', 'bdc'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("v$d\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("5|\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu nuw=6
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma delta ', 'jgahfjif', 'delta alpha  ', 'ggehciaj', 'ejbigfeccec'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("3h\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("v\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("gg\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 20)
call add(g:r, Where())
call feedkeys("d3l\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['fdifghefbga', '😀😀本本é本x本語😀é', 'alpha gamma  ', '😀語bc語x語語bcbc', 'beta ', 'gegiihjhgic', 'mu ', 'bdgcfhif', 'zet', 'gamma ', 'fhb', 'ecj', 'eejdiffc', 'xyyyy xxyyyy', '😀axa本x本é', 'gamma eta m', 'alpha ', 'eeeadibd', 'idiicfai', 'kappa ka', 'ghhjahihhhj', 'alpha alpha ', 'eifciija', 'éabcx本😀bc', 'delta gamma ', 'xyy', 'jae', 'gcb', 'yyzzz zzzyy', 'iffhcaejddh', ' xxxzzzyy', 'ifb', 'hbb', 'ijfhddba', 'delta delta ', '   ', 'alpha beta ', 'aé本', 'ifidaibfdif', 'dgifcgce', ' yy', 'hhh', 'ieiggffbaec', 'adggbbbcfhe', 'xzzz xxzzzyy', 'hajbigjhaie', 'egdibdbbahj', 'cfh', 'ejdchfgddcj', 'aé本é語a本x語😀a', 'dechdjaf', 'hhgdhjhd', 'hffdccigigd', 'adeifffbeea', ' yyxzzzx', 'ehiggfegjeh', 'eta thet', 'gamma ', 'yy yyx xzzz', 'gcigibhghcf', 'faebaaed', 'beta ', 'xyyxyyx  xx', 'zeta zet', 'kap', 'djbbbcag', 'kap', 'cib', 'yyx xyyx', 'zzzyyzzz xyy', 'haeahijjhbb', 'icciihcijjj', 'beta ', 'ebdhcadbcib', 'fcgjeahh', 'gamma  alpha  ', 'feafhbii', 'beta beta ', 'axa本本x😀😀語aa', 'gamma delta ', 'alpha beta ', 'yyyyyyyy', '😀bc本éx語xéaa', 'fbchbacheai', 'xxyy', 'xbc語語本語😀', 'fhe', 'gamma gamma ', 'delta delta  ', 'bet', 'ebiggjhidcf', 'gamma theta', 'lambda lamb', 'ihe', 'delta et', 'kap', 'alpha  alpha ', 'ijechdjgjhd', 'hhe', 'igcedacbdjf', ' xyyyyx ', 'jcfffhbehcj', 'ax😀aa本é本', 'x xzzz  ', 'gheeeifecbb', 'lambda m', 'gcj', 'gih', 'mu iota bet', 'xxyyxzzz  x', 'beta  ', 'theta la', 'xx yy zzz  ', 'gaa', 'alp', 'delta gamma ', ' yyxyy zzz', 'ceb', 'gij', 'fihcghjjjfc'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("d3h\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("dw\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha gamma ', 'alpha ', 'gamma kappa', 'hebefiga', 'x😀éx😀語éé'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where())
call feedkeys("dw\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vh\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['é本é本本本本é😀aé', 'delta beta ', 'bjdfidca', 'fjdjgdheabj', 'igd', 'x xyyyyx', 'aje', 'kap', 'dhh', 'eic', 'gjj', 'alpha ep', 'delta  ', 'x  ', ' zzz', 'bca', 'alpha gamma  ', 'fgh', 'caiecdfeihj', 'acgdcfjhdjh', 'delta mu', 'fgf', 'yyzzz', 'alpha  ', 'beta beta gamma ', 'alpha ', 'dhihjfch', 'idcfhhbhcdi', '     zzz', 'alp', 'lambda z', 'yy zzzzzz', '😀x語xa語語bc', 'eta mu iota', 'delta  delta  ', 'chbaajhg', 'gec', 'dhj', 'the', 'bcaxxbca', 'bbedfcigdhc', ' yy', 'beta mu del', 'iota iot', 'yyx', ' yyxyyxxxxx', '本語😀ébcx語', 'eta gamm', 'dbg', 'alpha delta ', 'alpha ', ' zzzyy zzzx', 'zeta mu ', 'xbc本xxéa', 'jedaejbb', ' x ', '語bc😀語a😀本', 'x yy', 'del', 'mu delta', 'hfbjcaajbji', '😀x😀語語xé語ébc', 'éaé本é語語a', 'biiajfhgbhe', ' xyyzzz ', 'cfgdaiefchh', '  yy', 'gie', 'bc😀本😀😀é本éxbc', 'alpha beta ', ' xxx  zzz', 'delta ka', 'x😀bcé本本éxbc', 'dchfabfgjbb', 'zzzzzzxzzzx', 'a本😀ébcbc本aa', ' zzz', 'beta ', 'ddffdfgjeii', '本xx😀aa語x', 'xa本', 'epsilon ', 'cfidcabh', 'zzz', 'icdahbgd', ' yy', 'theta io', 'beta alpha  ', 'delta ', 'fcgfgbhahbb', 'iifejafjjjj', 'xyy', 'mu alpha la', 'x  yyzzzx  ', 'hdeddahjggh', 'ibd', 'fgh', '本😀x', 'egagdigfehf', 'bhfajidbjbe', 'beta ', 'beta beta beta ', 'ghigffbc', 'mu theta de', '😀xa', 'alpha alpha ', '  zzzzzzzzz', 'beta ', '本a😀xéax本bc語', 'dcehceef', 'fhjebaai', 'cag', '本😀本😀😀é😀a', 'delta ', 'gamma et', 'xzzzyyzzz', 'hhbgchgj', 'gibbhdbf', 'alpha gamma ', 'delta '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("d3h\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("db\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("2dl\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cda', 'a語é語éaa語本本x', 'ebeagbibdia', 'beta delta  ', 'ifjdaigf'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("<h\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys(">l\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("dw\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vlld\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ffiaijia', 'zzzxyy yyzzz', 'xx ', 'ijdafgih', 'bcihffeh'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("vlld\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vh>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(3, 5)
call add(g:r, Where())
call feedkeys("\<S-Left>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(3, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['eij', 'hjj', 'chi', 'dbbeifhc', 'hhf', 'eta eta ', 'beta beta ', 'dga', 'ébc語aé本本éx語', 'lambda iota', 'alpha  alpha  ', 'dieadgahfdg'])
let g:r = []
normal! gg0
call feedkeys("3>>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vhhd\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("<<\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
call feedkeys("5|\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['xbc', 'jacgfejj', 'alpha  beta ', 'jidggbhdddh', 'zeta kappa ', 'ccgebehbhhe', '  x', 'idbcdjih', 'gamma ', 'xx ', 'xx語ax語abc', 'bet'])
let g:r = []
normal! gg0
call feedkeys("v$d\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("<h\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha de', 'alpha gamma ', 'gchbijch', 'gamma mu be', 'gamma delta '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("vhhd\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("a\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("2dl\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("3>>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("c2l\<Esc>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['fie', 'beta gamma  ', 'alpha ', 'alpha delta ', 'kappa io'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("Vjd\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("<h\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("dw\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("5|\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['語ébc', 'alpha delta', 'iegfdcdc', ' xzzz  zzzyy', 'fjc', 'hiffhecd', 'yyyy', 'jjjfidcb', ' x ', 'delta alpha ', 'gamma alpha ', 'bcxaaéébc'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("j\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("xp\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vlld\<Esc>", 'xt')
call add(g:r, Where())
call cursor(5, 5)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu nuw=6
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zzz', 'fcf', 'xbc語éax語', 'zzzyyyyxyyx', 'a😀axxx本😀本a😀', '語a😀', 'cbgajjdehii', 'gamma ', 'delta  ', 'x   zzzxx x', 'xx xx yy', 'a語ébca語xbcx'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(12, 1)
call add(g:r, Where())
call feedkeys("a\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("db\<Esc>", 'xt')
call add(g:r, Where())
call cursor(6, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu nuw=6
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta delta  ', 'x x', 'x本é本本😀a本', 'hhgaaeghaej', 'x本😀', 'ffgffgdb', 'gamma alpha', 'gfa', 'xxx  zzz', 'jedeadeafcd', 'hfdhebbe', 'dja'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("v$d\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys(">l\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("y2l\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("d3l\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta beta ', 'zzz', 'yyzzzx zzzx', 'ggf', 'delta mu ze', 'iha', 'yy ', 'éaa本bcbc', 'yyx', 'djjbeehd', 'eta eta eta', 'alpha beta '])
let g:r = []
normal! gg0
call feedkeys("i\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("i\<Esc>", 'xt')
call add(g:r, Where())
call cursor(5, 1)
call add(g:r, Where())
call feedkeys("y2l\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<S-Left>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta ', '😀本a語a本本a', 'bce', '😀bc', 'bet'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("gj\<Esc>", 'xt')
call add(g:r, Where())
call cursor(4, 20)
call add(g:r, Where())
call feedkeys("vh\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['adjihjfdfgb', 'é語語語a語abc😀x', 'lambda beta', 'alpha ', ' x xzzzx x ', 'delta delta ', 'beta alpha ', 'bc本😀xaé語', 'iota eps', 'zzz zzzzzz', 'xzzz', 'zet'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("dw\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("l\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<Left>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(8, 20)
call add(g:r, Where())
call feedkeys("vh>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['eaf', 'zet', 'bjj', 'delta ', 'delta beta ', 'delta ka', 'zzz    yyzzz', 'dbehjbca', 'ihhaebhbfif', 'dgajjbcf', 'zzz', 'zeta eta', 'x zzzzzzzzz', 'jgh', 'ecfahjijced', 'jhj', 'cbdjhehbbjc', 'alpha  beta ', ' yyxxxxzzz', 'jeh', 'gamma  ', 'alpha beta ', 'igi', 'jcgggcai', 'djhbjhbchee', 'zzz', 'xxzzz x ', 'fggdfcgfgeg', 'delta  alpha ', 'dccbcfid', 'x  x    x yy', 'yyxxzzzx', 'hci', 'bajgaihedad', 'alpha ', '😀aé語本x語語', 'zzzzzz yy yy', 'delta beta ', 'xéa', 'gbf', 'dfaifdhg', 'bcbc', 'aa語é本ééxxa語', 'yyzzz', 'delta alpha  ', 'iefgahcchdi', 'eps', 'daa', 'beta  alpha ', 'alpha eta z', 'beta delta  ', 'mu ', 'yyx', 'zzz', 'jga', 'yyzzzyy ', 'bc😀語bc😀bc', 'epsilon ', 'dbb', 'delta ', 'ffa', 'cadaibggfdb', 'axx', 'beta delta ', 'eecabhbbfab', 'gamma alpha ', 'éxabc😀abc', 'é本本', 'bc😀é本語éé😀aa', 'zet', 'alpha alpha  ', '本😀😀bc😀bc語語é', 'delta ', 'delta ', ' x ', 'xxxxxxxx xx', 'gamma  beta ', 'cfafajjh', '本xxaxxéé', 'zzzx  yy', 'delta  ', 'bdb', 'jjacdhjg', ' xx  zzz', 'alpha alpha ', 'beta  gamma  ', 'hhjabhhj', 'beta alpha ', 'kappa ep', 'cdaeaagjdfg', 'delta  delta  ', 'x本bc', 'alp', 'gamma alpha ', 'abgegdcjjbh', 'alpha eta l', 'xyyxyyyy', 'ceehiggdcch', 'zzz', 'delta ', 'hia', 'bacgacehdja', '😀本bca本語語😀本x', ' zzz   yyxyy', 'fcgcgchc', 'heb', 'edg', 'mu ', 'beta delta ', 'xx xzzzx', 'daaefebgife', 'diihcjbchje', 'bcabc語😀😀', 'xéx', 'bcahaiii', 'epsilon ', '😀本é語bc😀😀', 'a😀a', 'jdjgbgfc', '語bc'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("Vjd\<Esc>", 'xt')
call add(g:r, Where())
call cursor(56, 2)
call add(g:r, Where())
call feedkeys("vhhd\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("gm\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vhhd\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu nuw=6
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['iota del', 'beta beta alpha ', ' xzzz yy yy', 'aa😀😀bcabcbc', 'iieafgea'])
let g:r = []
normal! gg0
call feedkeys("vlld\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys(">l\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vh\<Esc>", 'xt')
call add(g:r, Where())
call cursor(5, 5)
call add(g:r, Where())
call feedkeys("0\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['lambda epsi', 'beta alpha  ', 'aif', 'zzzxzzzyy  ', 'acgjgfdj'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("vlld\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("v$d\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['yy ', 'delta alpha ', 'kappa kappa', 'zzz xyyxyyx', 'agehhhed', 'jbigdffigdi', 'beta ', 'beta ', 'xxzzz xyyzzz', '   ', 'dja', 'gjd', 'yyzzz', 'idj', 'abcbcbcx😀ax', 'fefijghghab', '😀bcé本aébca😀', 'cjc', 'delta mu be', 'hjcfbgddjjb', 'edgdhfcj', 'delta  alpha ', 'yy  zzz ', 'jdh', 'eed', 'alpha ', 'gji', 'fiideadfece', 'xx ', 'jid', 'gghhdahfeaj', 'iot', 'alpha beta ', 'jag', 'beta ', 'a本abc😀😀x', 'bdjfdachhja', '  xxxxxxxxyy', 'éébcbcx本aéa', 'iedjbijd', 'zzz', 'bcéax😀語本', 'aeecdacdbdj', 'fbhhecaidjf', 'hjhaaegh', 'aa語xa語é語', 'ficfhbeahfj', 'eta gamma b', ' zzzyyx ', '😀x😀éxbcé', 'yyxxyyxxx x', 'x語本本ébca本😀語', 'cce', 'bc😀é本éx😀語éa', 'jdg', 'dji', 'iib', 'ceh', '   zzz xyyx', 'haeiiiei', 'bc😀é語本本語', '  zzzxzzz', 'efiejgcgach', 'epsilon ', '本x語abc語bc', 'jdbbdecbfad', 'alp', 'delta gamma  ', 'hbhihaga', 'xbc', 'gacheiecihf', 'gamma beta  ', 'x zzzxzzzzzz', 'ahgdeegceid', 'xa😀é😀bcé', 'zet', 'beta gamma ', 'eta kappa g', 'a本x😀bc本é', 'chidigbb', ' xyy   x', '本😀éxx語本語', 'theta zeta ', 'alp', 'iihcbdeb', 'bc語', 'xbc', 'beta delta  ', 'dcgjjehbbfg', 'gamma beta  ', 'gamma gamma ', 'yy zzzxzzz', '😀bc', 'bjaaibef', 'yyyy', 'hec', 'ecagdici', 'a😀x😀語本😀😀', 'alpha beta ', 'iota gamma ', '😀a本', 'heddjjcgjcc', 'cdhejbfhidj', 'zzzyy zzzx ', 'jji', 'aiahjeii', '😀x本bc😀語😀', 'ahf', 'fdcfcggg', 'xxzzzxzzz', 'fji', '本a語éxé😀x', 'x語bc', 'alpha zeta ', 'beta ', 'fhe', '😀x😀a😀😀a語', 'x x  xyy', 'dbadfjhcdeg', 'hgiifhifigj'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("xp\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("xp\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("g$\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("3<<\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<S-Left>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['iota eta', 'xx xyyyyxxx', 'alpha delta ', 'dbaeajbi', 'jaj', 'gghdhibf', 'xyy', '    yyxyy', 'gamma delta  ', 'é😀😀xé😀ééébc', 'zeta eps', 'gamma  delta '])
let g:r = []
normal! gg0
call feedkeys("3h\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("2dl\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("db\<Esc>", 'xt')
call add(g:r, Where())
call cursor(8, 5)
call add(g:r, Where())
call cursor(11, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['jebadhcdcaf', 'gdi', 'zzzxyy    x', 'fcedbfce', 'ejcjdfih', 'fceciehe', 'jih', ' zzz  xx', 'yyx', 'hbcjebhhcai', 'caj', 'cdcfdccd'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("3>>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("db\<Esc>", 'xt')
call add(g:r, Where())
call cursor(11, 5)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['語😀a本ébcbca本', 'hcgfhbic', 'é語bc', 'beta eta', 'epsilon '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("2dl\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("c2l\<Esc>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['xax本語bc😀語a本', 'djheibhi', 'mu ', 'hghegeegfdh', 'alp'])
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call feedkeys("d3l\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("h\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("3<<\<Esc>", 'xt')
call add(g:r, Where())
call cursor(4, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha ', 'agdecahgdcb', 'gafjeeeaicd', '  yyzzzyyx ', 'hfd'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("2dl\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("dw\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call feedkeys("y2l\<Esc>", 'xt')
call add(g:r, Where())
call cursor(5, 5)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['é本bc😀ax本', 'del', '  xxzzz ', 'kappa la', 'jfeabfae', 'theta ep', 'kappa alpha', 'x😀語😀x本ax語本本', 'theta et', 'yyzzz xyy', 'ijd', 'mu '])
let g:r = []
normal! gg0
call feedkeys("db\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("j\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ffcbefbccbc', 'ifg', 'zzzzzzyyx x', 'giegchcg', 'xxxx xxyy', 'haj', 'abc本x語bcaaa', '語xabc語語ébc本', 'gamma beta ', 'alpha  gamma ', 'beta alpha ', ' zzz yyx', 'beta  ', 'dfb', 'fcggcfgddaj', 'ddhajhcb', '語aaxbc本a', 'bgahgecadah', 'deh', 'gamma ', 'ffa', 'alpha  alpha ', 'alpha et', 'delta beta  ', 'ddhifahh', 'fahgfeji', 'xyy', 'alpha ', 'aidjjfehgaf', 'hjaafaef', 'theta ka', 'ééa本本本é語😀語x', 'yyxyy   x yy', 'bbh', 'jjafjiiicji', 'gdagfceg', 'gamma ', 'xx語x😀bcbc', 'beta gamma ', 'zeta gamma ', 'iicddeegihd', 'zzzx x yy', 'zet', 'eajbhjhfjgb', 'kappa mu th', 'yyzzz yy', 'aé😀', 'dgb', 'zzzyyzzz', 'xéx', '😀é本x本aax本xé', 'jjdhbbghdfd', 'theta mu be', '😀語xxxéxaa語a', 'theta de', 'a本x', 'mu ', 'eja', 'beta alpha ', 'xxxyy xyy', 'delta ', 'del', 'beta ', 'ceh', 'delta  gamma ', 'beta beta ', '本本x本bcxé', 'gamma mu', 'hdihecihgfg', 'gibacbifafa', 'kappa kappa', 'éabc', 'chfccfaagia', 'cdeificaaja', 'afaaifbegjh', 'dba', 'zzzzzzzzz', '本x語😀abcx', '  zzzx zzz', 'ddh', 'x yy   zzzx', 'alpha  alpha ', 'alpha delta  ', 'yyx  zzz zzz', 'yyx', 'aej', 'delta ', 'beta alp', 'yy xzzzx', 'lambda zeta', 'x語x本語a😀😀本😀語', 'biahjdcgedd', 'beta gamma  ', 'ffbchcahhaa', ' yyx x  x yy', 'xzzz', '語xx本本éxxa語x', 'alpha delta ', 'cjdjfdecjbb', 'a語bc😀本😀bc', 'yyzzz', 'é本bc', 'xaé', 'beta beta  ', 'alpha ', 'biidjeag', 'x   x  zzz', 'ajhhcfaajid', 'afc', 'jjchbifjchh', 'beta alpha ', '語a😀xxxéxaéé', 'lambda gamm', ' xzzz', 'gdchbhja', 'alpha et', 'é😀😀abcxé語語é', 'x x', 'xé本語x本bcaxa', '語本éaaébca語é'])
let g:r = []
normal! gg0
call feedkeys("d3l\<Esc>", 'xt')
call add(g:r, Where())
call cursor(106, 1)
call add(g:r, Where())
call feedkeys("2dl\<Esc>", 'xt')
call add(g:r, Where())
call cursor(29, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha delta  ', 'gamma eta m', '😀bcx語xax', 'yy yyyyx', ' yyyyzzz x '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("I\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("c2l\<Esc>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("v\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("c2l\<Esc>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("0\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu nuw=6
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['iggfaedhdfb', '本bc', 'dhccjbeehdf', ' yyyyxxzzz', 'xxzzz yy xx', 'delta ', 'lambda iota', 'zzz x  xyyx', 'gamma alpha ', 'xébc', 'the', '語ébc語x😀本'])
let g:r = []
normal! gg0
call feedkeys("x\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("<h\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vl<\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("h\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['😀😀語', 'bcé語bcé😀aaé', 'delta theta', 'xx xx zzz', 'djeceffa', 'delta ', 'x😀😀語😀本本é', 'fcbadhfi', 'gciggbce', 'alpha  alpha ', 'kap', 'eta beta ep'])
let g:r = []
normal! gg0
call feedkeys("d3h\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("c2l\<Esc>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("3<<\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['本本x', 'delta gamma  ', 'zzzyyzzz', 'bhhiefgd', 'igfejghhgcg'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("dw\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
call feedkeys("A\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['xzzzxxxyy', 'mu ', 'delta ep', 'jjaejadihfg', 'delta  alpha ', '語bc本aaéé😀x語', 'xbcxéa😀x本😀x', 'bcx', 'kappa alpha', '😀é本', 'eahgjcahhgh', 'xxx'])
let g:r = []
normal! gg0
call feedkeys("i\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("2dl\<Esc>", 'xt')
call add(g:r, Where())
call cursor(5, 1)
call add(g:r, Where())
call feedkeys("2dl\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['the', 'kappa et', 'beta  beta ', ' xx', 'baggcgieggb', 'cfd', 'lambda g', 'zeta kappa ', 'gamma ', 'iot', 'cje', 'gamma  gamma  '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("vhhd\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<C-Right>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(12, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma beta ', 'alpha epsil', 'alp', 'xé本😀x語bcx語bc', 'x語bc'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("j\<Esc>", 'xt')
call add(g:r, Where())
call cursor(3, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu nuw=6
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha  gamma ', 'x本éé語😀語語😀語語', 'abfjjbce', 'jedbehhg', 'gamma delta ', 'delta ', 'ciegjacj', 'delta beta ', 'hcdcbghadjb', 'beta delta  ', 'delta ', 'beta ', '語bcéxx😀😀', 'delta ', 'gjacggcb', 'beta ', 'axax語本éx', 'beta alpha ', 'ahcjbicgfeb', 'icbibiijbbj', 'yyyy', 'beta del', 'kappa ga', 'the', 'beta gamma  ', '   zzz xxyy', 'iiegbcfeade', 'xzzz', 'the', 'hejjdbdjbfg', 'eta lambda ', '😀é語本本本bc本xé', 'bcd', 'alpha  alpha ', 'alpha delta ', 'bei', 'yyzzzyyx', 'ggbchicjaih', 'dehdibfc', 'lam', 'dadejhgihai', 'x語a本本bcx', 'diacihaf', 'beta ', 'cfchiieegfi', '😀語😀語語é本x', 'gcehjeeccbf', 'x語é', 'afbagfidfjc', 'jeg', 'x  zzzyy x ', 'bda', 'éxabc本a本éa語', 'lambda beta', 'alpha  beta  ', ' zzzzzzx', 'cajffjdb', 'beta ', 'jah', 'x x', 'eihaeibb', 'gamma  ', 'x  ', 'x xxzzzx', 'alpha delta ', 'gamma gamma  ', '  x', 'abcaébcbc😀é', 'é語x', 'haa', 'é語本本本😀本x', ' yy  xx xx ', 'bc語😀本aa語', 'gamma delta ', ' xx x zzz x', 'gggefafj', 'beta kappa ', '本語a😀a😀語bcéx', 'zzzxzzzzzzx', 'delta delta ', 'xax', '語本bcxx😀x', 'x zzzxyy', 'epsilon ', 'alpha alpha  ', 'yyyy', 'yyx', 'delta delta ', 'yyx', 'alpha ', 'the', 'dhh', '語x😀語xé語a本é語', 'xx ', '語本é', 'bggedbge', ' xyy', 'bah', 'dhgicggbhdb', 'xyyyyxzzz  ', 'ghfejibj', 'eabbaadbbdg', 'yy  yyzzzx ', 'xxx  x x', 'gamma gamma', 'ibjehhghgad', 'chgggfgb', '語ébc', 'xyy', 'abca😀語本😀', 'dibeiaig', '😀éa😀語bcabcbc', 'cjcdhejcadi', 'hacbjcfbfaj', 'é語😀', 'yy zzzzzz', 'gamma beta ', 'hai', 'zet', 'eps'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("v$d\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("g$\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['abhfdaeb', 'beta delta  ', 'zzz', 'jcjccacd', 'axé', 'ajg', 'edgifahf', 'fdjdaajchca', 'fbi', 'aa本x語本bc', 'alpha delta ', 'delta delta  ', 'faahgcfc', 'beta ', 'bdiafgdgahe', ' xyy yyzzz', 'ééé', 'fgadhdcfadd', '本abc', 'delta gamma ', '😀😀bc', '😀bc本本xx本本😀語', ' xx', 'gam', 'iota gam', 'alpha alpha  ', 'gamma gamma ', 'eta zeta io', 'bcx', 'alpha gamma  ', 'afa', 'jde', 'xxx', 'jgd', 'gamma beta ', 'mu beta eta', 'theta io', ' x zzzxx', '語xxx語éx語', 'gjdfjahjhdi', 'xbcbc本語é', 'hgb', 'hcbcbihb', 'alpha zeta ', 'delta ', 'gamma  ', 'dfgehabeghc', 'delta delta ', 'jgcifcef', 'delta alpha ', 'gamma alpha', 'jcbjabbifjg', 'hdcbdfce', 'beta ', 'gamma delta ', 'ije', 'jccbjaef', 'gamma  gamma ', 'bce', 'alpha la', 'dihhhjgjeig', 'ggeciagi', '本x語', ' zzzyy yy  ', 'zzz', 'gbbffibdfjc', 'fgh', '本a語é語😀😀é', 'ddffcacd', 'x yy zzz zzz', 'zzzyy  x', 'gcjfgjfahjf', 'bc😀', 'bc本xxéa本語x😀', 'gam', 'kappa et', 'ibe', 'igdejgibica', 'ehj', 'gamma  gamma ', 'bc本é😀😀aé', 'zzz', 'jabigeff', 'beta beta ', 'xébc', 'xa本bcé語é', 'alpha la', 'fij', '本本a', 'beta beta g', 'beihfcgheia', ' xyyzzz ', 'hifggiae', ' xxxzzzx xyy', 'jhbhbdad', 'iaa', 'gamma  ', 'mu alpha', 'zzz', 'cei', 'eda', 'dfebdghajbe', 'delta gamma  ', 'bac', 'ééx', 'zzz', 'gcfeifdf', 'bbdcaabhiaj', 'delta al', 'cechehaf', 'ifdgjehf', 'hdi', 'a語x', 'beta alpha ', 'aabcbcbc', 'fjjifajfacd', 'alpha beta ', 'gam', 'fgcdeabc', ' yyyyxyy'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys(">l\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("j\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("i\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu nuw=6
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta delta ', 'igbecfjaaic', 'ebdjijbhebe', 'x😀本本語😀語xé😀é', 'bet'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("5|\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("y2l\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' zzz   xxx ', '😀語é', 'eta lambda ', 'kappa alpha', 'eta eta kap'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("d3h\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vhhd\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("x\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("v$d\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta ', 'acciccid', 'gamma gamma', 'ijgjecjd', 'a本😀a😀é語bc', 'x語bc', 'lambda beta', 'gaificja', 'theta ka', 'alpha beta ', 'delta io', 'bet'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("G\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
call feedkeys("y2l\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("db\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cci', 'jhh', 'zeta the', 'gcg', 'zzzxxzzz'])
let g:r = []
normal! gg0
call feedkeys("3<<\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("l\<Esc>", 'xt')
call add(g:r, Where())
call cursor(5, 20)
call add(g:r, Where())
call cursor(5, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta delta ', 'delta  ', 'alpha beta  ', 'jbbeccaabeg', 'ciiddehacfc'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("\<C-Right>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call feedkeys("$\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu nuw=6
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dcejejedbdc', ' zzzyyzzz zzz', ' xx', 'x  xxzzz', 'zeta zet', 'bejjjjjfjeb', 'alpha ', 'aagjjedb', 'iot', 'dfebcgji', 'é本x', 'cci', 'beta gamma ', 'delta gamma ', 'xxyy', '語語😀bc😀x語aéé', 'fde', 'icb', 'delta delta ', ' x ', 'alpha alpha  ', 'xxyyx x ', 'delta beta ', 'lambda alph', 'bhagcghejfj', 'gamma alpha  ', 'baf', 'beta ', 'ajjgajgaafc', ' xyyxxxx', 'gamma gamma ', 'agf', 'bed', 'xxé', '語éa語😀é😀x', 'yyyy', 'xx ', 'fhfccfaajig', 'cai', '   x  yy x ', 'beta ', 'kappa theta', 'eta iota', 'delta alpha ', 'xa語😀😀bc語', 'gamma gamma ', 'beta  gamma ', 'aci', 'cdeibaicahd', 'alpha ga', 'x x', 'acj', 'éaa', '本xx', 'iot', 'jgd', 'theta alpha', 'jaa', 'abicigaa', '  zzz', 'iota gam', 'lam', 'yyx', 'a本x', 'jga', 'zeta iota t', 'eif', 'alpha alpha  ', 'é本本é本a😀éx語x', 'eigefdbddca', 'x本a', 'fjggbgaj', 'gamma beta ', 'mu ', 'zzz  yyzzz', 'ijjddabe', ' yy xx  yy ', 'epsilon iot', 'é本x', 'jefbfhfehhc', 'gbd', 'iot', 'delta delta ', 'kappa eta g', '本語a', 'jibfgjfg', 'ijjhacac', 'beta gamma ', 'zzzyyyyx', 'zzz', '😀本aéé本xé', 'gamma ', 'affajcjjfhc', 'delta alpha ', 'xyy', ' yyxxzzzxyy', 'gam', 'beta  gamma ', 'yyx', 'eta gamm', 'hdcjadhd', 'gamma alpha', 'gamma gamma  ', 'xbc', 'gamma ', 'alpha gamma ', 'lambda epsi', ' yy', 'ccdbdfebijh', 'delta delta ', 'theta la', 'ggcidjbi', 'a😀語aé本語語😀xé', 'beta ', 'dgcbeiicffd', '😀語a', 'gamma mu', '本abc語😀bcbcbc', 'xx xxyy x zzz', 'é😀😀😀abc😀本本é'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("db\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vlld\<Esc>", 'xt')
call add(g:r, Where())
call cursor(104, 2)
call add(g:r, Where())
call feedkeys("<h\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vl<\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['éxa語本bc😀bcbc', 'cehafcic', 'faa', 'gcd', 'jieacjfjejh'])
let g:r = []
normal! gg0
call feedkeys("<h\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("2dl\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("y2l\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vh>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu nuw=6
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma mu', 'fac', 'cgbiejgj', 'zzz', 'eta lamb', '😀é😀xbc語語', 'djeabiaeija', 'delta iota ', 'igf', 'ahddjhif', 'gam', 'xxyy    '])
let g:r = []
normal! gg0
call cursor(11, 1)
call add(g:r, Where())
call feedkeys("G\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("xp\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("xp\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['haibfgbaigf', '  zzz', 'ehhhhifeibd', 'hcg', '  x xzzz', 'delta delta ', '本bcééébc', 'a本bc', 'iota delta ', 'dbafgjhj', 'fgbicggb', 'bca😀😀a😀a'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("2dl\<Esc>", 'xt')
call add(g:r, Where())
call cursor(4, 1)
call add(g:r, Where())
call feedkeys("3h\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['iij', 'zzz', 'éxbcbcx語😀é本', 'gamma  alpha  ', 'abhddgaf'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(5, 1)
call add(g:r, Where())
call feedkeys("vh>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("3<<\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x語語bcabc', 'xé語語😀a語本', 'jgf', 'alpha  gamma ', 'gamma beta '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("gj\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("<h\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("c2l\<Esc>\<Esc>", 'xt')
call add(g:r, Where())
call cursor(3, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['iia', 'jbb', 'alpha  alpha ', 'gamma ', 'gbgjfdcc'])
let g:r = []
normal! gg0
call feedkeys("v$d\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vl\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vlld\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("db\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['eai', ' xzzz', 'xzzz  zzz', 'acc', 'cch', 'xzzz', 'beta delta ', 'hhi', 'beta  ', 'a😀a本éé😀本😀語本', 'mu epsil', '語😀本é語x語a😀bc'])
let g:r = []
normal! gg0
call feedkeys("2dl\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("2l\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("y2l\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zet', '😀ax😀é語bc', 'beta iot', '  yyyy x', 'delta '])
let g:r = []
normal! gg0
call cursor(5, 40)
call add(g:r, Where())
call cursor(4, 5)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x yyxyyyy zzz', 'egf', 'delta ga', 'jcegfajibca', 'xzzz', 'alpha ', 'dhbhejeecgj', 'beta  ', 'yyx', 'eta', 'beta ', 'xxzzz  x', 'ije', 'jej', 'kappa kappa', '   zzz  xyy', 'delta ', 'alpha  alpha  ', 'yy ', 'iehbbhibida', 'iota kap', 'theta mu ze', 'gamma alpha ', 'gamma  ', 'jdj', 'bfiheebgfgf', '語x語aéa本bc', 'jhihdcci', 'hbdifbbgehd', 'eps', 'jfiffjfgjgf', 'delta gamma ', 'epsilon ', 'eefcjahajbg', 'alpha ', 'beta mu ', 'xxxyy zzzzzz', 'eta beta', 'jag', 'efe', 'jccfdahf', 'gjf', 'dghbdfjaiff', 'gamma delta ', 'beta ', 'theta la', 'ghg', 'é語axé本語a', 'beta  ', '😀語😀語😀bc本', 'eta eta ', 'delta alpha ', 'abcéx語xx', 'abc😀bc😀é', 'egbcceigfah', 'xa😀語😀😀bc', 'iaj', 'abf', 'lambda gamm', 'gamma beta ', 'aagadcah', 'beta gamma  ', 'iibjdbgejch', 'gae', 'beta ', 'mu lambd', '😀bc', 'yyyy', 'delta ', '  yy   x', 'x yyx yyzzz', 'kappa be', 'icbjacbcgea', 'yyyyyyyy xx', 'x語😀x語bc😀', 'a語é本éabcaéx', 'mu gamma', 'delta ', 'eps', 'zzz zzzyy', 'bc本', 'gamma  gamma ', 'jggchjje', 'hgb', 'eejhcgcgdbe', 'iot', 'lam', 'delta beta ', 'ige', 'x yy', 'xxzzzxyy', 'djahhbhhced', 'gha', 'fidfdggi', 'xx  xx x zzz', 'jcc', 'jjf', 'gfc', 'jaedcfaaajd', '語語😀x本xbc', 'xxx x   ', 'bgccfdag', 'ahd', 'xé語x😀x語😀語x語', 'aébc語é😀語', 'delta  ', 'beta gamma ', 'alpha ', 'zzz', 'gamma ', 'ibdjgcbd', 'zzzx   x', 'bc語bc😀語axébc', 'a本本bc本😀bc語語', 'aea', 'ehejcfhabdi', 'fie', 'jbcajcfi', 'gamma beta ', 'delta '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("h\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("3<<\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu nuw=6
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['本本😀', 'delta  alpha ', 'alpha delta ', 'ajhdjjgh', 'bcéx語語😀x語語a', 'gamma ', 'bhi', 'x語本本a😀ax', 'ehdgcahd', 'zeta zeta e', 'zzzzzzzzz', 'dhb', 'xzzz  yy', 'beta lambda', 'yy ', 'xyy yyxzzz ', 'del', 'cgcjgbih', 'alpha delta  ', 'xzzzxyy   x', 'agabfbge', 'beta alpha  ', '本x😀é語本😀ébc😀', 'bcx', 'iiiefdbdfef', 'ibfhcheh', ' xxxx xxxzzz', 'ghcdhhcd', 'bc😀', 'delta  alpha  ', '本xbcx😀xbc語本', 'hhadaafefga', ' zzz', 'kappa theta', 'x x', 'beta ', 'xxx xyy ', 'alpha ', 'gamma gamma ', 'afcabbgiibf', 'bjedddef', '  xzzzyyzzz', 'delta  beta ', 'zzz', 'alpha  beta ', 'delta beta ', 'the', 'fdidjbjc', 'zzz', 'ffcghbhaijd', 'mu kappa al', 'zzz', 'gam', 'ébc語xa😀a', 'ieffeifd', 'bhh', 'gamma  gamma  ', 'cgebfeaigbh', 'beta ', 'lambda lamb', ' xzzz', 'bc語', 'x😀xx😀abc', 'ajieaicf', 'bdbggije', 'fiaiiefgfaa', 'xxxxzzzx', 'xxyy xxyyyy', 'x語é語xbcabcbc', 'afagjghg', 'delta ', 'gde', '本x語', 'ceihfeaggeb', 'lambda eta ', 'xaé本😀a本😀😀a😀', 'beta delta ', 'theta io', ' yy xxyyzzz', 'bde', 'x  xxzzz', 'gdheffjf', '語本bc😀a😀bcé本', 'alpha ', 'gdj', 'gciajjhdagb', 'eps', 'delta delta ', 'lambda thet', 'gbdghgee', 'alpha ', 'hcfhjechigc', 'gbicjadf', 'xzzz', 'ffdjgdbj', 'cfe', 'delta gamma  ', 'bcaa本語xbc本語', '語xxbcé本bc本a', 'beta ', 'x  ', 'gam', 'delta  ', 'iota kap', '語本😀😀語xxx', 'zzz x xyy', 'delta  ', 'alpha ', 'ehghceea', 'theta mu be', 'ejjggjbhagc', 'gfdibbcgife', 'gamma alpha  ', 'didiidgegig', 'axa語abcx本a😀', 'bgb', 'eaj', 'gamma ', 'delta delta ', 'epsilon '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("d3l\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys(">l\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("d3l\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu nuw=6
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbbijhbj', 'iot', 'eta kapp', 'geffbjeh', 'aiddbbha', 'yyzzz', 'alp', 'theta gamma', '語本本é語bc😀bca', 'zzzyyx x  zzz', 'yyyyxyy zzz', 'lambda delt', '本語😀a本語é😀', 'alpha gamma  ', 'delta ', '語bc語bc本x語aé', 'aahhdjbh', 'delta zeta ', 'jecihcdcbee', 'xabc本😀bc語😀😀', 'cdfdbjhj', 'gamma ', '😀ébc語😀😀a', 'gamma delta  ', 'mu lambda e', 'cadjhgjjhfd', 'gamma delta ', 'iggcgbabddb', 'zzzx zzz', 'zzzx x x', '😀😀😀本bc😀é', '   yy   ', 'fdgbjcae', 'jgh', 'gji', 'delta gamma ', 'idjeficjcid', 'agj', 'delta alpha ', '😀bc', 'beta beta ', ' zzz', '本xaxx本xbcéé', 'bc本本xaé本語x語', 'eac', ' xx', '😀本éx本aébcéa', 'x yy', 'é語éabcéébcé', 'dchcdegi', 'cfeifgffjgh', 'jaj', 'ajb', 'kap', 'lambda eta ', 'ibcjdfejddi', 'zeta theta ', 'é本éé😀x本😀😀bc', 'lambda m', 'alpha ', 'ffe', 'delta  ', 'alp', 'eps', 'lam', 'jdihgfcfiad', 'delta gamma  ', '  yy', 'geeafhhj', '語本xbca語x語x本', 'gamma theta', 'fidedgej', ' xzzzyyyy', 'yyx', 'ccbgjahaddf', 'gde', 'ced', 'gggefddb', 'ifdighfd', 'bcx', 'theta mu', 'zzzzzzx ', 'dcbhjhfa', 'hiijhechjdg', 'xxzzzxyy', '😀bcbcx語x語語bc', 'chfbehaj', '語語bcxbcé', 'beta delta ', 'yyyy  zzz', 'x  ', 'lambda mu e', 'bc本', 'ax語', 'iota kappa ', 'alpha theta', 'cfijijaj', 'lam', 'lambda g', ' zzz', 'beta  beta ', 'gccecefg', 'eta theta l', 'gij', 'gbcdhbcgfeb', 'gif', 'xxzzz  zzz', 'lam', 'yyzzz', 'xéx', 'bcéabcéa語語本', 'lambda g', 'bhadcajecae', 'hgiabbicfhg', 'zet', 'jjjiccib', 'dcafacad', 'feb', 'xxxx  zzz', 'delta '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("3<<\<Esc>", 'xt')
call add(g:r, Where())
call cursor(74, 5)
call add(g:r, Where())
call feedkeys("c2l\<Esc>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu nuw=6
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aéé語xbc本xbc', 'delta gamma  ', 'zzz', 'hfa', 'delta iota ', 'cehgjgde', 'hbj', 'defdgige', 'ida', 'alpha  alpha  ', '語語éabc語xxxbc', ' xzzzyyxzzz', 'yyyy', 'ahahehadgab', 'alpha delta  ', 'é😀x', ' xxx  yy', 'mu mu be', 'yyx xx zzzx', ' x ', 'kappa alpha', 'lambda beta', 'alpha beta ', 'hhcgebdi', '本x本本本a😀😀', 'kappa io', 'zeta lambda', 'zzzx   zzz', ' yyxxyy ', 'theta et', 'iot', 'egi', '語x本😀x😀bcxx😀', 'é本bc語a😀本bca', 'gamma ', 'beta gamma  ', 'cbebfjaagca', 'epsilon eta', 'bca', 'beta alp', '本xx語a本xéa😀bc', 'dej', 'gamma gamma ', 'gamma beta ', '語本😀', 'xzzzx   zzz', 'xzzz', 'bcfbbdfj', 'abiegcjaagh', 'beta bet', 'mu eta b', 'dbahgifiibf', 'gamma ze', 'xxx', 'aaijcajgjdf', 'gaeeehad', 'cfedffghgdj', 'bidaehhefbh', 'gamma  ', 'ajbfcjjj', 'gamma beta ', 'gamma beta ', 'xaé本éébc', 'aagiiaad', 'zzz  xyy zzz', 'zzz zzzyy', 'ehcfjgafabe', 'xabc', 'é本é😀xxxx', 'beta  gamma  ', 'delta alpha ', 'yyxxzzzxxzzz', 'jce', ' x zzz   zzz', 'zet', '語😀é語😀xébc😀é', 'delta alpha  ', '本😀a😀éabc', 'zzz xxxyy', 'beta theta ', 'gamma  gamma  ', 'alpha beta ', ' zzz', ' x    yyxzzz', 'eta alph', 'iota mu ', 'dch', '  yy', 'jgfiecggjaa', 'beta ', ' xyy   x', 'eta', 'alp', 'ehcegfhj', 'jcb', 'beta beta delta ', 'yy ', 'eta thet', 'zzz  zzzx yy', 'zet', 'zzz   x x x', 'epsilon ', '語abc', 'alpha delta ', 'fcjcbbibjeg', 'beta alpha ', 'delta ', 'ieaafhfc', 'eta mu e', 'gamma  gamma ', '😀😀本aa本x語', '   zzz x', 'bet', 'hghbbjeg', 'delta beta ', 'gdh', 'a😀語', 'gggccbdc', 'jcj', 'alpha  alpha '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("vl<\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("g0\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("3<<\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<S-Right>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("w\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x   yy xxzzz', '語本😀', 'agf', 'xxzzz   ', '  xxxxzzz'])
let g:r = []
normal! gg0
call feedkeys("j\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vl\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta ', 'idabjhhc', 'x zzzzzz', 'yyx x xzzzx', '語bc語bcébc', 'x語axxx😀語', 'xxxxyyxx  zzz', 'ibdbdhde', 'alpha  beta  ', 'haifgidegbc', 'djjhfeji', 'dieehfdf'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys(">l\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("3<<\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("c2l\<Esc>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma  delta ', 'delta beta  ', 'ajj', 'zzzxx  zzzx', '  yy    ', 'delta ', '語bc😀😀本語x', 'beta beta  ', 'delta ', 'beta gamma  ', 'gaefjhdcadf', 'jbfhbfagaib'])
let g:r = []
normal! gg0
call feedkeys("e\<Esc>", 'xt')
call add(g:r, Where())
call cursor(9, 20)
call add(g:r, Where())
call feedkeys("3>>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma delta ', 'gam', 'alpha epsil', 'jhacebfd', ' zzz', 'delta beta ', 'alpha ', 'delta  alpha ', 'fef', 'kap', 'beta ', 'beta '])
let g:r = []
normal! gg0
call feedkeys("Vjd\<Esc>", 'xt')
call add(g:r, Where())
call cursor(7, 40)
call add(g:r, Where())
call feedkeys("vlld\<Esc>", 'xt')
call add(g:r, Where())
call cursor(3, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['adeabghb', 'geccbabfegj', 'delta  ', 'hhc', 'iota zeta t'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("o\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("v$d\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vlld\<Esc>", 'xt')
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cjgghgig', '😀ax', 'gamma zeta ', 'afh', 'ijhaiahdadf', 'cicdcbhi', 'delta  ', 'kappa epsil', 'bje', 'del', 'gamma delta ', 'gamma delta '])
let g:r = []
normal! gg0
call feedkeys("g0\<Esc>", 'xt')
call add(g:r, Where())
call cursor(4, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta ', 'hfghhdih', 'cea', ' yy    x xyy', 'delta delta ', 'ggecjiiejbc', ' xx', 'hdf', 'bie', 'fcchhaecedd', 'del', 'eta lambda ', 'beta eps', '  xxzzzxzzz', 'gamma eta a', 'zzz', 'the', 'gam', ' xzzz zzz', 'bej', 'gamma gamma ', 'bdbbjbddajf', 'x xyyxx xx ', 'alpha ', '本a本語語xax', 'alpha alpha ', 'aa語', 'é本bc', 'fbh', 'lam', 'bc語本😀😀a😀', 'delta alpha ', 'bgaccfff', 'xxx yyxx   ', 'cdgfgfbjage', '本bc', 'alpha ', 'bhajdfah', 'eae', '😀ébc', 'bif', 'xyy', 'alpha ka', 'x xxzzzyyzzz', 'edeahbic', 'mu kappa ka', 'gcbicfgh', 'ejc', 'alpha th', 'xx ', 'gghdgcgb', 'epsilon eta', '語aa', 'zzz', 'the', 'eajaahffabd', 'hjj', 'alpha gamma  ', 'beta  ', 'iota delta ', 'abcchdga', 'yyxxxzzz xyy', 'beta alpha  ', 'bet', 'ijjgeccj', 'fhf', 'yyx', 'delta alpha ', 'theta zeta ', 'eps', 'yyx', 'beta beta ', 'gaggefciifb', 'bc😀xbc😀bc', 'bjeaeejbhag', 'ice', 'fjhddeeabai', 'aéxx😀😀😀語語xx', 'dihbhgfgega', 'alpha ', 'iei', 'cgf', ' zzz', '語éa語bc語x', 'afdaahfi', 'zzz', '本本aéa😀😀😀', ' xxxx zzzxx', 'hccgefjd', 'fbjcjggihaf', 'iota alp', ' zzz  xyy  ', 'gcc', 'bc😀x本é語é', 'cafceehbccd', 'gamma beta  ', ' zzz   x', ' x xx yy', 'afi', 'ice', 'gamma ep', 'zet', 'theta epsil', 'xxx    xxx ', 'jiihgbchcjh', 'del', 'xzzz yyzzz', 'fgd', 'lambda k', 'delta delta ', 'mu ', 'eta epsilon', ' zzzyyzzzyy', 'beta alpha  ', ' xyy x zzz', 'bc😀', '😀éxéé😀bc', 'afa', '本語bcxé語😀', 'gamma '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("3>>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("xp\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("db\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vhhd\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['語bc😀a本x語', 'bcxx語😀本bca語', 'kappa alpha', 'kappa io', 'dei', 'hfgbdeff', 'ghaijggh', 'kappa th', 'yy ', '本é語語語😀xa', '   zzzyyzzz', 'cdhebhfe'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("c2l\<Esc>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gam', 'beta beta  ', 'xxzzzzzz', 'jdcejdaa', 'delta delta ', 'xx ', 'eta', '     zzz yy', 'gie', 'ejbihibhdbh', 'gamma  delta ', 'aebccbjfbda'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(3, 2)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call feedkeys("0\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha ', 'iota kappa ', ' x xyy  ', 'eahbhaecdgc', 'gamma  ', 'cigichbi', 'mu zeta ', '  yy x x', 'delta delta ', 'beta alpha  ', 'axx語xéxa', 'beta ', 'iota beta z', 'epsilon eps', 'a😀😀', 'eciehcdh', 'bet', 'zzz zzz zzz', 'epsilon ', ' x  xxxx xyy', 'hfhgccbc', 'hhfcbjifaea', 'abcxbc😀x本a😀', '語bc', 'jeajddgi', 'jcb', 'iaahcbed', 'aigbbbeh', 'dhg', 'del', 'xax', 'zzzzzzx ', 'beta gamma ', 'abjigaiejcb', 'alpha ', 'cifbgcdcjjb', 'zzz', '   ', 'dfj', 'hic', 'gcd', 'ddj', 'gamma ', 'afjaegebacf', 'ccedfiba', 'hjd', 'ggjfdffh', 'xxx xyyx x ', 'cjihgfafhjb', 'x  xyyx ', 'yyxxyyzzz', '   ', 'alpha  beta  ', 'kap', 'yyx x  xzzz', 'bia', 'lambda b', '本本ébc😀x本', 'xxyyx yy', 'delta  gamma ', 'theta kappa', 'iigbicae', 'dbeeheccbfb', 'beta zeta t', '語é😀本語bc本', 'xzzz x zzz ', 'epsilon ', 'lam', 'haj', 'gamma delta ', 'fag', 'delta  ', 'alpha gamma ', 'beta gamma ', 'edj', 'zzz', 'eba', '語語本😀bc語bc', 'beta delta ', 'delta gamma ', 'gamma  gamma ', '本bc😀本語語x', '😀語axébcx本a😀', '本bc', 'é😀éébcébc', 'yyyyyyyy xx', 'eagbaehh', 'zzzzzzzzz', 'dgg', 'yyyy', 'bet', 'alpha ', 'hfg', ' yy zzzzzz', 'idhjbaeaccc', 'hba', 'é😀語', 'gamma alpha ', 'gamma ', 'abcéxé本bc', '本éx😀語😀bc本本é', 'gff', 'alpha iota ', 'jbf', 'bcx語本é本é', 'aifjiffcdbh', 'beta ', 'hfc', ' xxyyxzzz', 'alpha gamma ', 'aé本😀😀😀😀本xbc', 'bbcdecbiahg', 'alpha gamma ', 'bjehjadb', '  x', '  yyx xxzzz', 'gahbjhdj', 'edaeajdg', ' yy', 'gamma alpha  '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("dw\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("I\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("dw\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aghacghagah', 'delta beta ', 'gamma la', 'ghh', 'xxx', 'mu delta ka', 'delta alpha', 'beta  delta ', 'alpha ga', 'ibbjdgideha', 'iota theta ', '語a😀'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call feedkeys("v$d\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("3>>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("Vjd\<Esc>", 'xt')
call add(g:r, Where())
call cursor(11, 40)
call add(g:r, Where())
call feedkeys("3>>\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu nuw=6
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' yyxzzz zzz', 'dfhfgfdc', 'epsilon zet', 'alpha delta  ', 'dibbffcjdcj'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("y2l\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("\<Right>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("v\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("xp\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("dw\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu nuw=6
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bc😀xxx😀é本語😀', 'gamma beta  ', 'delta alpha ', 'alpha alpha  ', 'bgdihdae'])
let g:r = []
normal! gg0
call feedkeys("G\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("d3l\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['iot', 'acf', 'theta theta', '😀aéx😀a本é語語😀', '  xyy xzzz', 'jfjehdhjddd', 'aad', 'iahffdgb', 'ax😀é語bc😀', 'agbefbfeegd', '  xyy zzz', 'bc語a本a本x', 'fgedhijchgj', 'xxx  x  zzz', 'afdcggdcibh', 'alpha  ', '本xxxbcx本語xx', 'xyy', 'x yyyyyy', 'kappa eta g', 'icgicgbbaih', '本bc', 'yy ', 'jiccecaijej', 'beta  gamma  ', 'gamma et', 'mu ', 'gdg', 'gji', 'iot', 'alpha  gamma ', 'alpha  ', 'aegcdifdhdh', 'eta mu d', 'x  ', 'aéébcabc', 'dgj', 'aid', 'yy  zzzzzz ', 'alpha eta t', 'alpha io', 'gamma ', ' yyx  yyxzzz', 'jdcgbbgg', 'epsilon iot', 'alpha ze', 'hefjgjai', ' xzzzyyyy', '😀bcbcax語', 'bcbc', 'fcj', 'delta kappa', 'fgb', 'alpha ', 'jghfhdjf', 'yyx', 'bgiddfiegbg', 'aabc', 'dhf', 'gamma  gamma ', 'epsilon ', 'xxxyy zzz', '😀bc本xa語語', '本😀a', 'acehadddgja', 'alpha th', '語語語', 'gifffdcbjei', 'bcx', 'epsilon gam', 'gamma ', 'eta', 'yy   yyyy', 'yy  zzz  xx', 'jge', 'xxx x  yy', 'yyx', ' xyy', 'kappa ga', 'cchbcjfbihj', 'beta  ', 'dhhgjebg', 'a😀x', 'zzz', 'bbdhficd', 'beta gamma ', 'iota lambda', 'gamma gamma ', 'bc本語語bc語a😀bc', 'delta et', 'beta ', 'gam', 'delta beta ', 'xbc', 'hahfacdicba', 'fcb', 'beta alpha ', 'gamma alpha ', 'ibhhhahefbh', 'hfi', 'kap', 'a語本ax本bc😀😀😀', 'hjfgfgdbjfj', 'zet', 'hadfehbfafh', '語😀a', 'delta ', 'gde', 'cfibbfefaca', 'yyyy xxxxxzzz', 'bcx', 'yyyyx yyx x', '😀axa本aabc', 'ijhdbaifiib', 'agi', 'yy    xxxxyy', 'gamma  alpha ', 'eta', 'ghc', 'delta '])
let g:r = []
normal! gg0
call feedkeys("v$d\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("dw\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bicccgfg', 'bcbc本ébc', 'egjgfdacceb', 'theta mu', 'bbhaigge', ' yy', 'zeta the', 'bet', 'epsilon kap', 'delta theta', 'bcbcx本😀aaa語', 'beta alpha '])
let g:r = []
normal! gg0
call feedkeys("\<Left>\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("A\<Esc>", 'xt')
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
call feedkeys("5|\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vl\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bdbccaac', 'zet', 'xxyyyyzzzzzz', 'delta beta  ', '😀😀a😀bcébc語本', 'idjacdfhfig', 'ifc', 'eta', 'yy ', '本語😀', 'alpha beta ', 'theta mu et', 'fdbdbfej', 'beta  ', 'x本axx😀aa', 'ahcbbeacgec', 'gamma delta ', 'bc本語bc😀😀bc本', 'gamma io', 'iota zeta m', 'decefdeb', 'bga', 'x    yyyy', ' zzzzzz ', 'iih', 'delta  delta  ', 'beta alpha  ', 'ghd', 'iih', 'eta theta a', 'iot', 'igf', 'ébcx本bcbcxx', 'ajadiihh', 'x yy', 'bgahijecdea', ' xx', 'lambda zeta', 'ajiadifgbci', 'gamma  gamma ', 'eps', ' zzz', 'ebd', 'alpha  alpha ', 'hcafficg', 'yy yyyy  yy', 'ihabdjfe', 'éax語本x😀bc', 'a本a', 'gebedjae', 'iae', 'fchhcfbdffg', 'alpha  delta ', 'é語語本é😀bc', 'gamma gamma ', 'gfd', ' zzz', 'éx😀bcbcébcé', 'beta ', 'bc語x語x本x😀xx', 'aicgeadh', 'iijggieidha', ' xxxzzz ', 'eta', ' x xx   ', 'iota lambda', 'aafhgbjf', 'jjfbceba', '語bcééa本😀aabc', 'didbajbbegf', 'cihacgffadc', 'the', 'beta alpha  ', 'alpha alpha ', 'adefibbceig', 'fcggfagi', 'afbggiga', 'lambda mu l', 'accheegc', 'gamma  ', 'bc語', 'agaffhjd', 'gamma delta ', 'xyy', '😀bc語😀a語é', '語😀xbcxéa本bc', 'iff', 'bab', 'beta alpha ', 'xyyxx  yy', 'xéa語語ébc', 'eps', 'hec', 'beta ', 'alpha  ', 'x本bc', 'alpha gamma  ', 'delta ', 'alpha alpha ', 'theta ga', 'haieidchdjc', 'ébc😀本語😀a', 'delta ka', 'alpha delta ', 'jbaefafiabi', 'iai', ' xx yyyy yy', 'fbeghdih', 'del', 'beta eps', 'gamma epsil', 'jbe', 'egjcfchg', 'dfe', '本abcé😀😀é', 'gam', 'fjb', 'eta delta a', 'bcx', 'bc語'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call feedkeys("i\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("dw\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("o\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma alpha ', 'a😀é', 'bidagfhf', ' x ', 'alpha gamma '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(4, 1)
call add(g:r, Where())
call feedkeys("3<<\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("db\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("dw\<Esc>", 'xt')
call add(g:r, Where())
call feedkeys("vl<\<Esc>", 'xt')
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set norl
set rlc=
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("/x y z\<F2>\<Left>\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set norl
set rlc=search
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("/foo\<F2>\<Home>\<F2>\<End>\<F2>\<End>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set rl
set rlc=search
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys(":abcdefghijklmnopqrstuvwxyz0123456789\<F2>\<Left>\<F2>q\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set rl
set rlc=
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("?foo\<F2>日\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set rl
set rlc=search
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys(":foo\<F2>\<End>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set norl
set rlc=search
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys(":x y z\<F2>q\<F2>\<End>\<F2>\<End>\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set norl
set rlc=search
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("?日本\<F2>q\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set norl
set rlc=
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("?日本\<F2>\<Right>\<F2>\<End>\<F2>\<End>\<F2>\<End>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set rl
set rlc=
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("?x y z\<F2>\<End>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set norl
set rlc=search
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys(":x y z\<F2>q\<F2>日\<F2>\<Left>\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set rl
set rlc=
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("/foo\<F2>q\<F2>\<BS>\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set rl
set rlc=search
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("?x y z\<F2>\<BS>\<F2>\<End>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set rl
set rlc=search
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("?foo\<F2>\<Left>\<F2>\<Right>\<F2>\<End>\<F2>日\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set rl
set rlc=
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("?a\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set rl
set rlc=search
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("?abcdefghijklmnopqrstuvwxyz0123456789\<F2>日\<F2>\<BS>\<F2>\<End>\<F2>\<Home>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set rl
set rlc=
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("/日本\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set rl
set rlc=search
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys(":x y z\<F2>日\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set rl
set rlc=search
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("/a\<F2>q\<F2>\<BS>\<F2>\<Right>\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set norl
set rlc=search
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("?日本\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set norl
set rlc=
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys(":日本\<F2>q\<F2>\<BS>\<F2>\<Home>\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set norl
set rlc=search
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("/日本\<F2>\<Home>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set norl
set rlc=
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys(":日本\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set rl
set rlc=search
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys(":foo\<F2>\<End>\<F2>\<End>\<F2>日\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set norl
set rlc=
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("/x y z\<F2>\<End>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set rl
set rlc=search
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("?a\<F2>\<End>\<F2>\<Home>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set norl
set rlc=search
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("/x y z\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set norl
set rlc=search
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("/日本\<F2>日\<F2>\<Right>\<F2>\<BS>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set rl
set rlc=search
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("?a\<F2>\<Home>\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set rl
set rlc=
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("/日本\<F2>\<Home>\<F2>日\<F2>\<Home>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set norl
set rlc=search
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("?abcdefghijklmnopqrstuvwxyz0123456789\<F2>\<Right>\<F2>\<Home>\<F2>\<Right>\<F2>日\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set rl
set rlc=search
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("/foo\<F2>日\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set norl
set rlc=search
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys(":日本\<F2>q\<F2>\<Right>\<F2>日\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set norl
set rlc=search
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("/a\<F2>\<Home>\<F2>\<Right>\<F2>\<Home>\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set norl
set rlc=search
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("/日本\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set norl
set rlc=
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys(":x y z\<F2>q\<F2>\<BS>\<F2>\<Right>\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set rl
set rlc=
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys(":日本\<F2>\<Right>\<F2>q\<F2>q\<F2>q\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set norl
set rlc=search
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys(":x y z\<F2>\<BS>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set norl
set rlc=search
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("?foo\<F2>\<Home>\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set rl
set rlc=search
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("?x y z\<F2>\<Left>\<F2>q\<F2>日\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set rl
set rlc=search
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys(":x y z\<F2>日\<F2>\<Left>\<F2>\<End>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set rl
set rlc=search
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys(":日本\<F2>\<Home>\<F2>\<Left>\<F2>日\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set norl
set rlc=
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys(":a\<F2>q\<F2>q\<F2>q\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set norl
set rlc=search
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("/foo\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set rl
set rlc=
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys(":日本\<F2>\<Home>\<F2>\<Left>\<F2>\<End>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set rl
set rlc=search
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("?foo\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set rl
set rlc=
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys(":abcdefghijklmnopqrstuvwxyz0123456789\<F2>日\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set rl
set rlc=search
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("/日本\<F2>\<Right>\<F2>q\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set norl
set rlc=
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("?x y z\<F2>\<End>\<F2>\<Home>\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set norl
set rlc=search
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("/x y z\<F2>\<Left>\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set rl
set rlc=search
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("?abcdefghijklmnopqrstuvwxyz0123456789\<F2>\<End>\<F2>\<BS>\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set norl
set rlc=
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("?日本\<F2>\<Right>\<F2>\<Right>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set norl
set rlc=search
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys(":a\<F2>\<Right>\<F2>\<Home>\<F2>\<End>\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set norl
set rlc=search
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys(":foo\<F2>\<Home>\<F2>\<Home>\<F2>\<Right>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set norl
set rlc=search
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys(":abcdefghijklmnopqrstuvwxyz0123456789\<F2>\<End>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set rl
set rlc=
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("?日本\<F2>\<Home>\<F2>\<End>\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set norl
set rlc=search
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("?a\<F2>\<Left>\<F2>日\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set norl
set rlc=
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys(":日本\<F2>q\<F2>\<End>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set rl
set rlc=
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("/x y z\<F2>\<Home>\<F2>\<Right>\<F2>q\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set rl
set rlc=search
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("/a\<F2>日\<F2>q\<F2>\<Esc>", 'xt')
echo g:r
"---
set nonu noru nosc
set rl
set rlc=
call setline(1, ['foo bar', 'baz foo'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys(":abcdefghijklmnopqrstuvwxyz0123456789\<F2>q\<F2>日\<F2>\<BS>\<F2>q\<F2>\<Esc>", 'xt')
echo g:r
