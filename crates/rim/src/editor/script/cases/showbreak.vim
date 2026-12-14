set nonu noru nosc
set sbr=->
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta eta theta zeta gamma zeta lambda alpha iota mu beta lambda gamma zeta alpha e', 'geefhfjfcjeggdccaifhaigbeagcbhfbgdbjfjfaheggdcbghbehgafdfcihhbbdcbjagddejhgfhbe'])
let g:r = []
normal! gg0
call cursor(1, 82)
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ab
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta	alpha	gamma		beta	alpha	delta delta gamma		gamma	gamma	gamma beta	gamma		alpha	beta		'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! j
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\|
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dbiiiaiechecafjjjfdjhfgaieceejfhjjjidfcajafedcbfjjgfdjdihbcbhffcdgbeabdcdbbfadidhhbjicaajcdccjhiaeacbdejaddaaidjicabbadajdfcfjheieidbdghddebcbcjgedejfhhbgfbhejfcffafbiede'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 100)
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
call cursor(1, 90)
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['fhhjgegjddbbicghhjhgjhddgbbchifgjcibaagaiabdbaddjcgbaeddgdgfjceegiadheicggdbfjdbajdbafgcagfjiffhdaaabgidjafgghbgdcddchdeffcgibchhgjhjcijdehgcgjebadegibbgdejijbfejifdjjcjihjjhbhaecdeggafaiegacjgehichfadgfdchhfhhhaabddiajdaebdgdhcdgfdhfaebbhfdgadfgaieb'])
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
set sbr=NONE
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta		alpha	beta	delta	gamma		gamma	beta	beta	alpha	gamma		beta	gamma	alpha		beta	delta delta	'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=…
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['jeihjhhdggceeadffjjb'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
silent! normal! g^
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日zzzyy', 'lambd', '語語bc日'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
silent! normal! g$
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
call cursor(2, 150)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\|
set cpo+=n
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x日日 yy zzzxx日yyxyy 	', 'beta beta beta lambda beta alpha epsilon kappa epsilon iota beta lambda beta theta lambda kappa theta iota eta eta epsil'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(2, 500)
call add(g:r, Where())
call cursor(2, 300)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['eecdfbdhbdbbjggbaedfajbfeifcdciebjcjjhbcgaccbceaghfgcfejaiedhchidfbdhbgibjabchebbehbjjgedaejbefidcdibeiccidejhgffhehiieidhfjaghgjebggfbfedjghffcbbihjhgjdiadbdiehchaiihhch', 'ebbbigacjdaifeaefjjcjcdjfcjffjejjbicbdjaaagiecjideegjffiddcdcdbaciabciiddbfehefdaeejhiejbieigeieiifcdbdbbegidjaggddjbadibigajfdeaddjcbieceeaahcechcfbjjcfcjhicifeabfdhifaiddhbfgchhigiafbaheggdfibcbhdagichjjcbjigaajcehfiddgeeejjhbgjieehahbddddbahbjgfec', 'theta lambda lambda alpha beta kappa gamma delta eta theta mu epsilon kappa gamma mu gamma'])
let g:r = []
normal! gg0
silent! normal! 100l
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=->
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zzzzzz日zzz日	zzzx日日zzz日xxxx日xyy	 yy日  zzzyy 日yyxzzz yy yy	zzz yyxzzzyyxyyyy日xx 日	yyx日 xzzz日	日x 	 日	日 zzz yyx 	 yy日yyzzzzzz', 'ighhgjhhaddfehhegacgbaaefhdajaahcaaifgghgdeadagjhfeidejhehadibadbgcaciffiegdbhbcjggecghbfciigajdjgdieccefabgiaidgbdgacba'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 40)
call add(g:r, Where())
call cursor(2, 500)
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta eta mu gamma kappa mu lambda mu beta kappa beta delta beta iota delta lam', 'ébc日😀本本bcbcbca😀😀a語本😀bc日bc日😀bc日本日😀日bcé😀abc語日aé😀日語日本😀ééa😀😀é😀語語本a語ébc語aa語a本本日a日日bcé語'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 40)
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['adidjjefdideihdeaeccdhebbfadibhigjihdddidcbffhheieejbedigjjcaiiggjccchaebjjcfjcie', 'hceafcjdaicaihgbgaehccefedcbjabgbihhfbgdbhccfeehhfhaaajdacaigajjgifhdhdiidjchabghjjhfdcafeifafaijeceggaghhhjejiibfbfgaaa'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 90)
call add(g:r, Where())
silent! normal! 0
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
call cursor(2, 81)
call add(g:r, Where())
silent! normal! gg0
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha	gamma		delta	beta	alpha	delta	alpha gamma	alpha	beta		delta		gamma	alpha		gamma	', 'delta delta	beta		beta	gamma	beta	beta	gamma		delta delta		alpha	delta gamma beta	', 'ehfajbibeggiajehdehdaeabddhabigjfaidhehbbbahgccjebedjcjcbgjbhhaeaadgeagejeiggfajdchefhcfjf'])
let g:r = []
normal! gg0
silent! normal! ge
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['本日bcbcbc本bcé😀bca語日日bcabc語語本😀本語a語語aa日日bc本日a😀本日日😀😀語bc😀é本bc日😀a日日本日本😀bcbc😀語a😀aé本a😀bc本ébc語abc😀a', 'cfgjbiefdaeffghagdacjdjiicfdbidjdcahfdgbibhaieegeeghfgbhgdcighihijacejghdbihejd', 'cihiaefiafacffdfhfdfejehhcdefedafdddgidehiaggghcdfbfgcffecahidcajcfjfijbeeghdhcdbe'])
let g:r = []
normal! gg0
silent! normal! gk
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
call cursor(1, 300)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=NONE
set nu
set sbr=x | setlocal sbr=NONE
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha		beta	beta beta	delta	alpha	alpha	alpha delta		beta	beta		alpha	gamma	beta	gamma		delta	gamma		delta	delta	beta	beta	'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 82)
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bcbc日', 'delta		beta	alpha	beta	delta	gamma	delta beta gamma	beta		delta	beta	alpha gamma ', 'bfbiihbejbibcahgfiajdeggehicbjbfeafcddfeichghfecdbgjcfbfghcdaefjdcbdagadedcgggg'])
let g:r = []
normal! gg0
call cursor(3, 79)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(3, 79)
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>\ 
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma	gamma	alpha		beta gamma	beta	gamma	delta alpha delta delta	beta	delta delta	', 'bca日aabc日bcabcé日bcé😀é本日a本日aé本本日日aa本本😀a語😀語abc日本aa日é本a本a本語語aé本日bc😀本日éa本語😀aaa日bc語a本'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! w
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=->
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['caefbjdbhejhbeehdihb', 'fjhbagccgffjbffjeeid'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! 100l
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=+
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['echgbdgefaidjdbbjjdibdeieecfdghaichgdgbieehbhfebggfdjfdiifccbbhadfbaahfjegacagjb', 'beta		alpha	delta alpha		alpha delta gamma gamma	gamma	gamma	delta	beta	gamma beta		beta		gamma	delta		delta gamma		beta		gamma	alpha	gamma		beta gamma		beta		delta delta	'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! k
call add(g:r, Where())
call cursor(1, 82)
call add(g:r, Where())
call cursor(2, 150)
call add(g:r, Where())
call cursor(2, 81)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\ \ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gdehf'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 80)
call add(g:r, Where())
call cursor(1, 200)
call add(g:r, Where())
call cursor(1, 150)
call add(g:r, Where())
call cursor(1, 81)
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=…
set sbr=>> | setlocal sbr=+++
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta gamma lambda theta iota kappa delta gamma alpha mu gamma theta epsilon delt', 'alpha	alpha		delta	beta alpha		gamma delta	alpha	gamma		beta gamma		alpha	gamma	delta	', 'éé本abc😀日本語😀bc日日é😀a本bc語😀abc😀a😀😀本bc語bc本ébc日本😀bcé😀😀日😀本日日bc😀bc本日aé😀日日😀bca本日ébc😀日bcbc日é'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(3, 80)
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
silent! normal! gg0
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['icahieffciejgacaeibcfjbejcjiaicfjgbbjaegediedagcadegffihfhahaaddgcadaggieeadibfjhibdadieejecdhiiiabgegjacbcaebddedjgfajccbbididihjgjgddeifgfbiibhiaddddehijabfibjibfaahcee', 'éa😀😀日'])
let g:r = []
normal! gg0
silent! normal! g0
call add(g:r, Where())
call cursor(1, 500)
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
call cursor(2, 300)
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
silent! normal! gg0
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta		gamma	delta	gamma	alpha	gamma gamma		beta		alpha		alpha	delta alpha		alpha ', '😀é😀a日語日語本語本😀aa😀é日aaa日bca語😀é本bcbcé😀éa😀本日a語日日bcabc語語本本😀語本a😀bcaé😀a😀😀日本日ébcbcabca😀本'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(1, 200)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=…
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cgjdcjjgaeihfadjjgadfhihdbighjbfjbiegabbaidhggefhiafgciefciiafidaiaciaciaaihjede', 'alpha epsilon iota epsilon beta alpha beta zeta epsilon iota mu theta delta theta mu beta ', 'cdjjihjhgjidhihgagjbachaabbjbehhegbjgjgdcfbjjjagcabffdcadigajjcaaiddfaeajbgggec'])
let g:r = []
normal! gg0
call cursor(3, 40)
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
call cursor(2, 150)
call add(g:r, Where())
silent! normal! 0
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bcabc語本bcbcé日語bc😀語abcé日é日😀bc日本😀ébc😀本a語語😀語bcé語bc😀😀😀本日語bca日語bcbc語a日bc語bcé本bc語😀語本bc本aééé本é日日😀日a語a😀a本a語😀a本本本bcéé本bc😀aé😀a本日日bcaé本😀日日a😀語本😀語語語😀é😀😀語bc本本語語語😀bc語bc本é本😀é語😀😀日語a語😀é😀a語本日é本bc日aaéé😀aa😀aé日😀😀bc😀bca日語😀é語😀語本日本日本日éaé語語本😀bcbcbcé日日日aé本本語日😀a😀😀😀é日本bcéabc本本aa😀本é日abc😀a本語😀abcé語😀é日日a本日aé😀😀日😀a本本bc😀bc本é日日語😀日日語語é語bc本語abc😀語本語bc日語語😀語a😀aéaé日😀日éaabc日é😀😀bcbcbcébc本é語bc日é日日本語a語語😀本本é本😀bc日本bc語bc本本é語aa日本日日😀本😀😀本本é😀😀é語abcé語'])
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
call cursor(1, 81)
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
silent! normal! 30l
call add(g:r, Where())
silent! normal! gg0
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zzzx		日xyyyy  yy	x日zzz	zzzzzz	zzzyyzzz 日yyxxzzz日xyy日zzzyyxzzzyyxxxyy日	 zzzx日zzzxx	', 'delta	delta		delta gamma	delta gamma beta	gamma gamma alpha alpha	alpha	beta	alpha		', 'eta iota zeta gamma delta epsilon epsilon gamma alpha alpha mu gamma epsilon ze'])
vsplit
vertical resize 61
let g:r = []
normal! gg0
call cursor(1, 80)
call add(g:r, Where())
call cursor(2, 200)
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
silent! normal! gg
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\ \ 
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma		delta	delta		beta	beta		gamma	beta gamma delta	gamma	gamma delta	delta	delta		', 'kappa alpha delta zeta zeta epsilon eta zeta mu theta zeta iota delta delta alpha', 'djcjdccgjcgjfgeeibabedhbfgefeheibjgcjcggaeihifidheficejhgdhbacdcjiejbdbddijhiibc'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 81)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(3, 82)
call add(g:r, Where())
call cursor(2, 100)
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
call cursor(2, 150)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['igbcdeifcjddhjfefdedaidjhhccichhgeeieegfibdceaffcgicaibfajhgccbfjcicjhheebjajfc', 'epsilon mu mu eta kappa eta theta beta eta theta eta kappa eta kappa epsilon mu '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! b
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
set rnu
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' xxxx 	yy		zzz xzzzzzz	zzz	zzzzzz	 zzz日 日 日	  zzzyy	yy日x 日yyzzzxyyzzzx 	yy	日xzzzzzz'])
vsplit
vertical resize 61
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 150)
call add(g:r, Where())
call cursor(1, 200)
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\|
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gecce', 'jiibd', 'alpha	'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
silent! normal! j
call add(g:r, Where())
call cursor(2, 500)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' 日yyzzz', 'gddjfcjceicebagfiddj', 'alpha	'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! w
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
call cursor(2, 79)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['jdbaj'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 200)
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
silent! normal! gg0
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本a日日aaabc本本😀a語😀語a本a日éa日aéé日ébc本a😀é語本é本日語ébc😀日日日bcbcbcabc日bc😀日😀a語a語😀😀本語a語é語本日aa本日', 'hcfjbeaiadbfjdedadgijfhbafdhjiajjjcfhffabjhdedjbdjdcjggjieidaijfjicghgadghbhhejc', 'bc語本é日bc本本本本😀bcé😀a本ééa語本日本日bca本é語日é😀😀本日語aébc😀é語語é語日日語bcbc😀本日😀aa本日éé語ébcé本本日日本aé日語bc本😀本bc語本'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! gM
call add(g:r, Where())
silent! normal! 0
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
call cursor(1, 81)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ghhci'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
silent! normal! 3gk
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
set nu
set cpo+=n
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta	beta	delta	gamma delta	beta		delta		beta beta	alpha		gamma	gamma	gamma		delta	', 'yy日xzzz'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 80)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['kappa', 'eeeaedgbjbbfhdbbcjdb', 'zeta '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 500)
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
call cursor(3, 40)
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
call cursor(3, 2)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=↪\ 
set rnu
set cpo+=n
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  x	x   zzz	 	zzzzzzzzz x  zzz	yy 	zzz	zzzyy日yyyyx日日zzz yyx	日x日 yy 日x 日	zzz		yy', '語éééabcééa日日😀😀本本é😀語日abc語語日本本日日日語本本ébcaaébc😀😀é日a本é日a日本a😀😀😀a本😀éaé語😀本本é語本本bc語日語éaa本a日a😀bc😀日日😀本😀aé本é語本é語😀bc本aéa日本bca日aé日日日aabcé😀abcbc日日a語日a日本a語本bc語語本bc日é😀aé日語本本é😀😀aé本😀本bcbcaa', 'aicbijhiifghgcjeaeecdgicahibaajaehgfihdbjbiaicgcehdhbceggiehjbhbcdjdgidgjjbjgef'])
vsplit
vertical resize 61
let g:r = []
normal! gg0
silent! normal! j
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
silent! normal! gg
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ab
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha	delta	beta gamma		beta	gamma	beta		beta	beta		delta	alpha gamma delta	alpha		', 'yy日 yy yyx		x 日xzzz日日yy日zzz日日日xzzzyyyyx	zzz	日	 	xxzzzzzzzzzyyyyxyyxxxzzz日yy		日yyx', 'baciadihdiejgcjbjcjfhecfjjfbdcagebbccgeccfgjhccjijjceeebiaahbdjjdaffafbdfdcjdaecifeecieied'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! 30l
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
silent! normal! gg0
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zeta ', 'agddj', 'hgide'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
call cursor(2, 200)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zzz	  		yy日日yy x	x	yy	yyyyzzz日x 	x xzzz 日日yy  xzzzyy日日 x zzz日	xzzz日	日 	x日zzz	zzz', 'gamma		alpha		delta	gamma	gamma	gamma		delta gamma	alpha	beta beta	beta beta	delta	', 'fdegi'])
vsplit
vertical resize 61
let g:r = []
normal! gg0
silent! normal! gM
call add(g:r, Where())
call cursor(3, 300)
call add(g:r, Where())
call cursor(2, 150)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['jaifhbebbbfbbgifiefaiedhfgjigcdaahijcfgfheceighaaicfjibhihachadhgdgjjgcgfdihgbjiejiigjiicbjbibcaifjfiiahhahgegjificihhia'])
let g:r = []
normal! gg0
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
set sbr=>>>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma	', 'jjijbjffhibjcjfbgdcfhhdagdaafbffhhhhbdgfeajjibhdcihgjbcgfgbfgjidjcfdbhbdigcdhddjc'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 79)
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
silent! normal! gg
call add(g:r, Where())
call cursor(1, 150)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\|
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['jgbdcdiaceaecdijcbbjbibfeadcdeaadciehfjjhcibjcacgijcdhehdfefaeeiddfhfbahfhggicchadefjfjdgaiehhedjfhcejdhibcccgeigbaagagjhibcfiagijbfacidhbhdfbajfiadbdbgedihbhgbhdcajjiicg'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 80)
call add(g:r, Where())
call cursor(1, 150)
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
call cursor(1, 82)
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
silent! normal! gg0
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['a語éébc語bc😀abc語é😀a本😀語本a日😀😀😀bc日日語bcé😀bc本日bc本語😀本a日日a日😀😀本日bca本語a語日語a😀本aé本語😀bc語本語語aaa', '日éé日a', '	 xzzz日zzzx日 zzzyy x日yy yyx日日zzzzzzx	日 yyyyzzzzzz日zzz x	yy 日zzz	  yyzzzyy xzzz日zzz'])
vsplit
vertical resize 61
let g:r = []
normal! gg0
silent! normal! b
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\ \ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta	alpha delta gamma	delta		beta	alpha	alpha delta	gamma		beta		beta	beta	delta		beta		alpha	delta		gamma	beta	beta delta		alpha alpha		delta	beta gamma	gamma		beta	beta		gamma alpha	alpha		delta		gamma gamma		alpha	delta	beta		beta		delta beta gamma	'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 100)
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
call cursor(1, 81)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\|
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bca語語a😀bcbc日日😀bc😀bc日😀日語😀日日語bc語本éé😀本😀本é語本a本😀a日bc😀本日日日é語abc😀é😀本本é本bca😀a日😀a本😀本😀ébcaaé語bc語日本日é😀本日日bc語本bc語😀a本bcaé語éé語日bc本語😀😀😀', 'cfgbajbbcghdcjefddaajfdfihjibaedhhdaihigjajcffjcfciheahdjbiagejdcjfahidgicjigbhfcc'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(2, 81)
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dfehhffbcaefbigdiddidiiajcefgdcgjbjecidaahbbjghfgdcjfhhdhbgifegjcgahfjgcgaeehjbe', '本a😀語日bca😀bc語日本本本a本é語日本日日語😀😀語aé😀é😀bcé本本aaé日bc本éaéé😀😀本😀bcbc😀a語aabc😀é語日é😀aéa😀a語本日日éaabc語a😀本日語éa😀é語本語a語a😀本本本bc日a本éaéébc語語éa😀本日bcbc日éé本é語日本bc日日日日日😀日a本本語本é語ébc本日日語bca😀本a😀😀bcbcéaé語日本bcbc日日abcbc😀本語é日😀日語é語bc本本語😀bcbc語本bcaa本日😀ébc日bc語日本本a語bc日日éa日本日😀aébc語😀bc日😀bcé'])
vsplit
vertical resize 61
let g:r = []
normal! gg0
call cursor(2, 40)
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
set sbr=->
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ibcagbgjfjacgghghidaidgjjgfehghcfcjhidbifjdhbfihfdgdicahiafeaghjehecbgagfgdjjff', 'hcjcjaaidhaebcdfacchgbjibbecajjfhcjcefhbhcefahdfiieagebjbahjiieafebeeefgaigjdiig'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 80)
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
call cursor(1, 300)
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=->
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['mu zeta alpha mu mu ', 'gamma alpha	beta	delta alpha	alpha	alpha		delta	delta	delta	alpha	gamma		beta alpha	delta		gamma		beta delta		beta beta		gamma	gamma	alpha		alpha delta	delta	gamma beta	beta	'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! e
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['hgjbajhgihccicfdhehhddjehfdgcfjdcheecaefeeiijcdfgjeaeeaadbijibgajhjjdjhhejfdice', 'zzz		zzz	日yyxxyyzzzzzzyyzzzyy日	日xzzz	日x 日 x日xxxyyzzz 日zzz	zzzyyyyzzzyy x 	zzzx 	', 'ageig'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where())
silent! normal! 30l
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
set sbr=->
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['djdhb'])
let g:r = []
normal! gg0
call cursor(1, 100)
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 81)
call add(g:r, Where())
call cursor(1, 200)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['語日aa😀', 'delta'])
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
call cursor(1, 300)
call add(g:r, Where())
call cursor(1, 500)
call add(g:r, Where())
call cursor(1, 82)
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' 日zzz'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
silent! normal! e
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
call cursor(1, 82)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bcé日日本日日日😀語é語語a語a本語本😀a日😀本bca本a日é日aa日本😀😀語日éé😀😀本😀bc本bc語日😀本bc語本語aé本本😀語bcéaaa日語日語é本😀語😀a語😀本日日bca😀é語語a日😀ébc語本é😀bcéé😀bcaaé語aé日本'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! k
call add(g:r, Where())
call cursor(1, 82)
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['語日本本bc日本語bcbc本語本ébc日', 'alpha		beta	gamma	alpha	gamma	alpha		gamma	gamma delta	alpha	alpha beta		alpha	beta '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 40)
call add(g:r, Where())
call cursor(1, 90)
call add(g:r, Where())
silent! normal! 0
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ab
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x		日日	xzzz	 zzzzzz yy	日	x zzzyyzzz	yyx		xxx日xzzz 日  zzz zzz	日	zzz		日zzzzzz日 日zzzyyyyyyyyx  yy zzzyyyyzzz	xzzzzzzxzzz日xzzzzzzxyy	yy日xyyyyyy日	  yy日 zzz xx日	yyxxxzzzyy 	日	x  yy		 日日zzz 	 zzzxzzzyy  yy		日 x	日  xzzz	yyyy 		zzzx 	 zzz日	zzz日yy yy	日 日yy	yy		xyyyy日zzz  yy	日x			xzzz yyzzzx	 x zzzzzzyy日 日x zzz日yy zzz  	日  yyyyx	日日	 	x	yyx	日zzz x	 zzzyy日 zzz zzz日yyyy yyyy  xzzzzzzxyyxxx	日zzz	日xx zzzx日zzz			日日'])
let g:r = []
normal! gg0
call cursor(1, 80)
call add(g:r, Where())
call cursor(1, 82)
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
call cursor(1, 90)
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=NONE
set sbr=>> | setlocal sbr=
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma beta zeta eta lambda lambda theta eta alpha eta gamma gamma iota eta epsi', 'gaffggdaejjdggcfejfdccbfcbafbegjidcbiefgbiedeecbijcgjaeieehbhcfhebdcbcaicahffhabicfheaieaehbffgehigjejcfiicccjjcfgbhajad', 'ddffddajiibhfaahihgiijhibhibiahchajeghghbhgjfghdghefgfeebhdaaccfffgijhcjaagafaii'])
let g:r = []
normal! gg0
silent! normal! gj
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
call cursor(2, 90)
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=↪\ 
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  xxx日	yyxzzzyy日yy xzzzyy	zzzyyx x日 xzzz yy	日日x  zzz日x日yyzzz日zzz  日zzzzzz	 xzzzx		yyzzzzzzzzz日x	x x	 zzz 日zzzzzzyy日xzzz日zzzyy日yy	x 		yyzzz 	xyy日 yy日zzzyyzzzzzzzzzzzzzzzyy	yyzzz	x	 	日  yy日 zzz  日	日		 xzzz xzzz日yy		日zzzxyyzzzzzz日 yy日	 日zzz yy日  	xx 日zzz	日yyxx		 日xx x	zzz日zzzxzzzyy日日x	zzzzzzyy yy	日zzz	  日日日 	 zzzyyyyzzz	xxzzz	x			日日  	zzz zzz	xzzzzzz日 zzz yyyy		日日xyy zzzxx	yyx	 zzzxyy 日xzzz日yyyyzzz	x', 'dhfadbaiiaheahefabcgdhbeaahhfghcbaifbfiaiebchjcibdebjbdhaggeeihdechidhgdeihbbfj'])
let g:r = []
normal! gg0
silent! normal! 30l
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
call cursor(2, 300)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=…
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma	gamma		delta		beta alpha	delta		delta	gamma	delta gamma		beta delta gamma ', 'hbjjaaghbcjjbjfcjhbadeggehgciieddgjihijbdgggfagbedjhahgcbedcaggcdgiaidgcgfabbhjf', 'alpha kappa zeta alpha epsilon alpha beta lambda mu beta mu lambda eta mu iota de'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! 10l
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 81)
call add(g:r, Where())
call cursor(3, 300)
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x 	zzz'])
vsplit
vertical resize 61
let g:r = []
normal! gg0
silent! normal! gM
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
silent! normal! gg0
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta		alpha	delta delta	', 'zzz日	', 'aibdc'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! 4gj
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
silent! normal! 30l
call add(g:r, Where())
call cursor(3, 100)
call add(g:r, Where())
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta eta zeta beta theta gamma theta iota lambda zeta alpha epsilon mu epsilon a', '日 yy日yyx	日日	x yy日	xyy	x	 yyzzzxzzz zzzzzz yyzzzx zzz		yyyy x yyzzzzzz日x日日xzzzx	 '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! b
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=NONE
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['jafed', 'zzzzzz'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
silent! normal! $
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
call cursor(2, 200)
call add(g:r, Where())
silent! normal! g$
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
set sbr=\ \ 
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['adidjaiiegfhcechcgigbhfebeccgbegbacehdcbbichjidibibehdacahaegabigjgheejiciaaddd', 'delta delta kappa theta lambda epsilon delta beta alpha delta kappa eta iota th'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! 60l
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
call cursor(2, 81)
call add(g:r, Where())
call cursor(1, 90)
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=…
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['mu io'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 100)
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\|
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ebbdjebdaajfdhehicebhihdiaegfjdbbefjghhdgddeieieghgbhgeghchbihibehjggbiehhgjheddcdicdjfiiedgjddjejhfiaehchcciecjifhfgbfhfiijjbbcajbceaacbbcbjaccafggaeiffeedfadfbdbdcjahaiedjgcfjadjcghhaccfbaaagbgggfahaaabfiiedhdcheibgfcibigjigebgjciefjhdfjidbabjaijgd'])
vsplit
vertical resize 61
let g:r = []
normal! gg0
silent! normal! w
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zzz	x  zzzyyyy	yyzzz	x zzzxxyyzzzzzzzzz日日x 日日 xx日zzz日yy	zzz日日yyyyyyx日x	zzzxxx	yy日	', 'fifijjddjjfagcabhjihjajjhdjheabeahhcjcdcdifiihjbdgbcjgicfjbjaebfadfjddacjdhbfhbbf'])
vsplit
vertical resize 61
let g:r = []
normal! gg0
silent! normal! gm
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
call cursor(2, 200)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ab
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zzzxyy日	yy 日	zzzzzz x日	日日	 日 日yyzzzx yy yy  xx 	 日日 x日日x日yyx日x zzz		x 日 zzzyy日xyyyyzzz	yy 日 zzzxxzzz 日xzzzx日日zzz zzzx yy', 'lambda alpha delta iota eta eta epsilon zeta alpha gamma lambda iota theta lambda alpha beta delta mu alpha lambda delta alpha theta iota theta lambda eta alpha gamma zeta theta alpha zeta kappa alpha zeta lambda lambda epsilon alpha kappa delta mu zeta epsilon beta delta alpha mu eta alpha lambda alpha iota lambda gamma kappa delta gamma iota eta eta lambda beta eta epsilon theta iota lambda lamb'])
let g:r = []
normal! gg0
call cursor(1, 200)
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
call cursor(1, 150)
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zzzzzzyy日yyzzzzzz日日 	 yy  zzz日日yyzzz日日x	xxzzzx yyzzzyy	 yy xzzzzzz 日yyxx日	 日yy日	x 	yyyyxyy', 'ddcfefdiiiicijfijffjdgfgihfjcjiadjigfhgbbbafcgcceciehehgheejbgjgcecjeiaiiadacffhegejchedahfgigbjcafhiijgjaaichidcachdfgb', 'beta delta	gamma		beta		delta	alpha		delta	alpha	gamma gamma gamma		delta	alpha		beta	beta		beta		beta		alpha beta	alpha		'])
let g:r = []
normal! gg0
call cursor(2, 200)
call add(g:r, Where())
call cursor(2, 79)
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
call cursor(1, 500)
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\ \ 
set sbr=>> | setlocal sbr=NONE
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta theta eta delta delta theta lambda mu gamma kappa iota gamma mu eta gamma '])
vsplit
vertical resize 61
let g:r = []
normal! gg0
silent! normal! w
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
call cursor(1, 150)
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
call cursor(1, 90)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\ \ 
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['本日😀語é語本日本😀a😀bc日😀本日日😀本語bcaa語本éé日😀本é語aé本本日語abcééa😀a語日本aa😀本bcé語bc語ébc😀本bc日bca本é本é😀éé語'])
vsplit
vertical resize 61
let g:r = []
normal! gg0
silent! normal! 30l
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['eta kappa epsilon iota epsilon epsilon mu lambda iota gamma theta mu kappa theta beta zeta', 'theta mu theta gamma epsilon mu beta theta iota lambda mu iota gamma mu beta the', 'beta	alpha	delta	beta	gamma	gamma		delta	beta	beta	gamma	beta	beta	beta	delta alpha	'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! 100l
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta theta iota theta zeta gamma kappa lambda epsilon mu theta alpha theta lambda eta zeta', 'bc語bc'])
let g:r = []
normal! gg0
silent! normal! g^
call add(g:r, Where())
call cursor(1, 81)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cbahffijggeihdecjhbgfhgjhagggfeeachiaedaiaadjejajcaajaccegiahdadcaijhhfjaajdigce', '語本日語a語😀語日日é本😀😀😀日bc😀😀日本aa語bcbc語語語語a😀日aa本bc語本aaa日😀本😀語a日日語bc😀日😀😀aé😀ébc語a😀日本a語abc😀😀é日語本a本a😀😀日日日é日本日a本bc本bc語本語日😀bca日a日日日😀aé語日😀éé日日語語語語ébcé日a語😀本ébc日本語ébca😀日語é日é本bcébca本bc語日語bc本本😀bc😀bc本😀本語語本bc本本a😀aé語bc本éé日é日本本bc語éé😀語語é日ééa日語é日bc😀日語日éabc語é語a日語😀語😀a😀本本本語語bcé日a'])
let g:r = []
normal! gg0
call cursor(2, 100)
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
call cursor(2, 300)
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bcé本😀日bc本éabc本😀bc本bcébc語ééaa語éa語abcbcé本bc😀日語本語😀😀éé😀é本😀a語aé語本a😀bcébcbc日😀語語本本語本日a日bca😀a日語é😀aéé語bcbca語日bc😀é日bc日é日a日éaé本日語😀本é語bca本😀😀語語é日abcbc😀日😀é本本ébca本日😀本本本本日bc語本本語ébca日bcbc語本é本日😀é語日éabc本é日語aé語語語a本bc語é日語bc日abc日語bcbc語語日語é😀aaaa本日日a日語bcbcé本日é語😀語aa本日é日語😀bcaé😀bcé本語a本本本語語日日本語a語a日bcaé日abc😀bc日ébca語bc語a語日bca本a本a😀aa😀日😀a本😀bc本😀本日😀本bc語😀aa😀語日😀😀語日abc本a本語😀日é本本ébc本😀éa語日日a本😀bca日é語éaa日é語éé本本😀aé語é本bc😀ébc語日abc😀😀éa語bca語😀語', '				  xx x		zzz日日日日yy	zzzx	x日 	xx日x	日	日x 	zzz xzzz	日 	 yy	 	日yy x	   xzzz 日	  	日yy	yyxzzzx日日yyxzzz日	日日x	日zzzyyzzz xzzz 	   zzz	x日	zzzyy yyzzzzzzx日 yy日日 		zzz日	yy日	 	日 xyyxx 	zzz日x日	 yy	xyyzzz 		zzzxx	zzzzzzx日x zzzx		 zzz yyyy日yy日yy日zzzzzzx	yy 日日zzzzzzxzzzzzz	日yy日		zzzyy日	x	 yyzzz	xzzz	zzz日x xzzzzzz zzz yyyyyy  yyzzzx 日 	 日zzz日 zzzzzz日x	  yyyy日 zzz zzzzzzzzzzzz	 x xyy yy xxxyy	 x 日zzz zzz yyxzzz zzz'])
let g:r = []
normal! gg0
call cursor(1, 40)
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\ \ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['epsil', 'faegjabddjifaiedbhgi'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! G
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
call cursor(1, 82)
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=+
set sbr=x | setlocal sbr=NONE
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha	', 'lambd', 'iota '])
vsplit
vertical resize 12
let g:r = []
normal! gg0
silent! normal! gg
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(3, 100)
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日é本本日éé日語日日a😀é本😀aéé語a😀😀語語a😀日bcaéé本bc😀é語日a本abc本本日本éé語é日aa本語é😀語語a😀😀語aé本日é語bc語bcaa語本bc日日語bc語😀本abc😀bc語語é語bcaa本本語😀a語😀語本日語é語本aé日日語語bc日語éé本日😀本é本bc本é日日bc語é日😀bc語ébc語😀語語bcéa日aé日語日é', 'yyyy日yy日zzz	yyyyyyzzzyyx zzzzzz	 	zzzyyyyzzzyy zzzzzzzzz 	zzz日日日		xzzzx	zzzzzzzzzzzz日yy日xxyyyy日	zzzx	yyyyyyx日日日  xzzzxzzz yyyyxxxx	yyyyx 		xyyxx zzz 日zzzx zzz zzz日x 	日  x', 'a本本語日😀本語語本日語本😀éaabc本bc語日é😀語本語bc語日a日日語bc日本é本日aé本é日語aabc語é本a本日日😀😀語日語日😀日é日語日bc😀a語a'])
let g:r = []
normal! gg0
call cursor(1, 90)
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
silent! normal! gg
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
call cursor(3, 80)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\ \ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zzzx	 xx zzz 日zzz	 xyy日x日	日 	xzzz	yy	yyxx yyzzzzzz		xxx x日	 	zzz日zzzyy日yyzzz zzz日日', 'iceficidcgifaaejjbaicabgajidebccifbajjgecgdffdaffehceghdjjidgjdhjcbejjgdgachiceccdabaadbfd', 'jdgaejcadhcbbehijbbchcfchibiidfeacdhadeeeheceehghbgedibagcdfhifhhhcdjdaeejdaccd'])
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 150)
call add(g:r, Where())
call cursor(2, 150)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=+
set sbr=x | setlocal sbr=+++
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['a本abc😀a本é日é😀bc日本本本a日é😀日本é😀語語😀😀😀a語日bcé語😀語本😀é日bc😀ééé語本語日a😀日本語😀本語éébc日😀bca語bc日bc本日é', '😀本é😀a😀本ébca語a本日語é日語a語😀本a日😀😀ébcé本a😀é日bc語bc😀😀é😀日本a本本ébc日語日本日bcé日a語a語é本é本a😀aéé本日本bc', 'zzzyy	日  	日yyzzz 	日		日	zzzyyyyyyx	日	日yyyyzzz x	yyxyy zzzyy yyzzzx日yyyy	zzz	 yyxzzz'])
let g:r = []
normal! gg0
call cursor(1, 300)
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
silent! normal! 30l
call add(g:r, Where())
call cursor(2, 82)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=…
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dabfcibhegdgeihbdegajifjgagfjiehadjhjbdedacjdhdajedbfgadhgdbfjgeaiabaceddghcgfabgb'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! j
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=->
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['geijghchehgbibbbiiijefdgjaedhgaacejebdccgihhfdbgbejjgbhhbcjhfecdgcaeigieecahibbhgdiegjibad'])
vsplit
vertical resize 61
let g:r = []
normal! gg0
silent! normal! j
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
call cursor(1, 150)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=->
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma theta mu delta iota zeta eta lambda lambda epsilon mu lambda delta gamma a'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 100)
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
call cursor(1, 82)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\ \ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	x zzz', '		xzzz', 'yy日 zzz'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
silent! normal! w
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=+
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['lambd', 'ehggf', 'bbhjh'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where())
call cursor(3, 40)
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
call cursor(2, 150)
call add(g:r, Where())
call cursor(3, 80)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['fdgdgdibagdbjghadhgbbdahieibechfahbfafjahigggggcefjgaccafdefbfhechgfjbjacibhchghgaihehjacdjhcbjcciibiccbhjijeehccheiaiafajhiicgagdidihheddbiajjegbghaajiaeceefedadihjdhjbg', 'igegccjcaejieceabbjecehdgcbhhbchdeaghifjfdfjijffagjfefafdebaidbdhhbjbichebcafedc', 'gamma	delta		gamma gamma	delta	gamma beta	delta	beta	delta	alpha		alpha alpha	beta		beta		'])
let g:r = []
normal! gg0
silent! normal! gk
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
silent! normal! gg0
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['hjbdfieeejdbgbfajebeaejbbajaidddgeaiaabibcgheijehcadhbdadbjjhhbfeaiagijfchbdjddacf'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 79)
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=NONE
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['kappa', '語bcéa', 'feahf'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call cursor(1, 150)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(2, 300)
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
call cursor(2, 500)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=->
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['accbf', 'x日yyyy', 'iota '])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call cursor(3, 150)
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
call cursor(3, 90)
call add(g:r, Where())
call cursor(2, 150)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=->
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['yyx日x', 'gamma	'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call cursor(1, 150)
call add(g:r, Where())
call cursor(2, 79)
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
call cursor(1, 81)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=…
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['egiabgdccjfebdjabijdbhicafjgcebcjbcjdebedijgceafjdeefgibihdfebifjiaehdhijjbbgdcbdcgeadbafijggdidddadddgiadgfdaggjdibhgebdagfhfjgedhfdjfdjaacibgchahbbieggdiahhbffejegfbedjahfdeafciajadbcgeaeaaacjibfacfadhfbhbfbdabeibagcaecgbcgfhbcechdicdhccdgedgehdhhe', 'alpha gamma	beta	alpha	gamma		alpha delta	gamma gamma		gamma alpha	beta	beta alpha	', 'theta mu lambda lambda lambda kappa gamma kappa gamma epsilon iota theta theta eta delta delta lambda kappa delta beta lambda kappa lambda beta zeta kappa gamma theta alpha beta gamma lambda mu eta gamma kappa alpha gamma beta zeta iota zeta mu alpha'])
let g:r = []
normal! gg0
silent! normal! G
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
call cursor(3, 90)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=NONE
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['jibci', '😀😀語語😀', ' zzzyy 日  yyx	x日日	zzz'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 81)
call add(g:r, Where())
call cursor(1, 81)
call add(g:r, Where())
call cursor(1, 300)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['yyyy日', 'hdicbafcjfjgbgdcdceidfheidhaeejjecjdedhfgadcafadjdffbdicibhiahgbjgehfhfdadiabecg', 'beta alpha beta		beta		'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 79)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta beta		beta alpha	alpha alpha delta		delta	alpha	gamma beta beta	delta		delta	', 'bjegjihjahfhbjeiicdgigjcdebfgchcfdjcciihcgiahgdbffcghbgaifccgbbfdadgajhaiejjbaaiagbffjcahieaiadjhfchffiahaeaihghcccfefde', 'mu kappa iota kappa theta iota kappa eta iota iota gamma delta kappa kappa alpha '])
vsplit
vertical resize 61
let g:r = []
normal! gg0
call cursor(1, 500)
call add(g:r, Where())
call cursor(1, 500)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\|
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aaéaa😀bcaéaa😀日éabc語語😀😀日日日日bc語本a😀😀本本bcabca日日😀a日bc語😀語本日語é語本abc日a語bc😀本é語😀😀語語語bc本本語😀本', 'eta alpha delta lambda alpha delta delta mu epsilon lambda delta eta theta lambda ', 'gamma gamma kappa zeta zeta iota alpha iota iota delta gamma zeta lambda theta be'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! gm
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
silent! normal! 30l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\ \ 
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha alpha		beta	beta	'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! w
call add(g:r, Where())
call cursor(1, 150)
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
silent! normal! 30l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\|
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['haddb', 'xzzz日', 'beta	'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
call cursor(3, 79)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha delta		delta alpha gamma gamma delta	beta	beta	gamma	alpha	beta	beta	beta	alpha	alpha	gamma	alpha	alpha gamma gamma alpha delta		gamma		gamma	delta		alpha alpha gamma		gamma		gamma	alpha	delta		gamma		gamma	beta		gamma	delta	alpha gamma		gamma '])
let g:r = []
normal! gg0
silent! normal! $
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 300)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\ \ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日yy	  yyzzzyyx 日	yyzzzyy	 zzzyy日	zzz yy	zzzyy x 	yyxzzz日	yyxyy zzzxyyzzzxzzz	zzz	'])
let g:r = []
normal! gg0
call cursor(1, 81)
call add(g:r, Where())
silent! normal! 0
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha	delta gamma	delta beta		beta	alpha	alpha alpha beta		gamma beta		alpha	beta	', 'bicieejhfhadadfcdacfiecfbibajgaabddgadfhfejifecbiaciahagegcjbghcfdbicefcbeahgacbffihdaddfdjagffhdjaefgfafhgagagcfhghdedfddbhbjeecighfiihcaebjaacchfighdjheiebhiafbedbcaeai'])
let g:r = []
normal! gg0
silent! normal! gk
call add(g:r, Where())
call cursor(1, 200)
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call cursor(2, 200)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ab
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha	gamma	alpha gamma		beta	alpha	gamma		delta	delta	delta		delta delta		alpha ', 'theta', '日	 日x  	x	zzzyy	 日日	yy	 zzz日	yyzzzyyxxx日zzzyyxx日日yy zzzzzz	yy yyzzz	日zzz 	xyy yy	'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 40)
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
call cursor(3, 300)
call add(g:r, Where())
call cursor(2, 500)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日 日yy zzz 	x日	日yy		yy日zzz	 zzz日xzzzzzzyyyyzzz日	日zzz日yy	日xxyyzzzyy 日		yy 	zzz日xx日', 'hgabfgbjhagiihbiejdjfigjgfcjciheeicgifdacgfiggdfgifgaagcibbgbififeijeggdbdegdcg'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
call cursor(2, 81)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=…
set ts=16
set sbr=>> | setlocal sbr=NONE
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha	beta delta	beta	gamma alpha	delta	beta	delta alpha gamma beta alpha		delta alpha		delta '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! g0
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=…
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['yy	yy zzzzzzyy日zzzyy	日 	zzzzzzyy xxzzz  日 zzz日  zzz日			zzzxx日日			xyy日日日xyy yy  日日', '😀語語本bc本語éé本é😀本é本日😀😀本日語語本é語日😀日bc日日語é本日日😀語本語é日a本本本é語bc本本日本日a😀語aa日本abc😀本é😀é😀bc本a本本bc本', 'hcjgefdebbadjfhaheeeeeadgfjbeciidjdcfeidicbebjecdiagiihgbeicbcheihjbabeaehdiidjej'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(2, 81)
call add(g:r, Where())
call cursor(3, 81)
call add(g:r, Where())
call cursor(1, 300)
call add(g:r, Where())
call cursor(3, 100)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dcabhidiffeedhgabeeaefecbjbcheaegjffjedgeidbeabeihdbceachgcgajfidbbghacibgaghhjjhhfjdageei', 'haefcijjbbbihjcjhgdighbcgjjbefcbefjaaajihcaaaeicafjdhfhbdhgahjebffdgiajahegcehf', 'iota theta lambda epsilon eta kappa iota eta eta mu delta beta eta epsilon lambda'])
vsplit
vertical resize 61
let g:r = []
normal! gg0
call cursor(3, 81)
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['epsilon delta epsilon alpha eta kappa gamma theta alpha zeta lambda beta theta '])
let g:r = []
normal! gg0
silent! normal! ge
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
silent! normal! gg0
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['yyx日日', 'jajihhjbccajcaficddgbhdagfafgdcgfdeifgcbbajaaaghdehfidbgghbidjdehjiadhhbhcechief'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 82)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\|
set nu
set cpo+=n
set sbr=x | setlocal sbr=
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['hgbbeciehfjjhhigfddjdiajgadcjibicadigigccjaffeiiedfgdjjigchhiigegijeiefjehifidedj'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! gg
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ab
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma kappa delta kappa iota theta beta gamma kappa delta zeta alpha delta zeta ', 'delta epsilon kappa gamma gamma lambda delta zeta beta iota epsilon mu lambda lambda alpha zeta beta lambda mu kappa delta gamma eta beta mu lambda beta iota iota mu eta ', '語a😀語本aaéaébca語a😀bcabc'])
vsplit
vertical resize 61
let g:r = []
normal! gg0
call cursor(3, 100)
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta	gamma delta	gamma	delta		beta delta	gamma	alpha	beta	gamma beta	beta	alpha		', '😀日語abcaabcé😀😀語bcé日語aabcbcbca日本a語😀本bc😀bc日語😀a😀a本bcé本a語語語😀語日😀日aa日bcé本😀a日語😀aé本語😀語本abc日aabc😀bca', 'yyyyx日日日yy	日zzz 	日yy'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! gm
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['theta'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call cursor(1, 200)
call add(g:r, Where())
call cursor(1, 300)
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
silent! normal! gg0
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ecfgh', 'zeta gamma mu delta gamma lambda delta iota mu theta lambda delta delta alpha la', '日xzzz xx	 xxzzzx xx yy 日yyx日	 zzzyy yyzzzxyyyy zzz	日x zzz		xyyzzzzzzyyzzz   zzz日日	 yyzzzxyy'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! 0
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ab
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zeta ', 'hbfefcafjdcjafcdbhaadegbjjicgidffjhbggbfdiadbdefgidhdidicihchchediecehjiigjifeddhddfaicbiaeidccecfhejdebhdfiicbbbabejeaf'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! e
call add(g:r, Where())
call cursor(1, 200)
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ab
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha	beta gamma	alpha		alpha delta		beta	delta gamma	gamma	beta delta	gamma	beta	delta beta beta		beta	beta alpha		delta	', 'epsilon zeta alpha gamma lambda delta lambda eta beta beta eta kappa delta gamma '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 40)
call add(g:r, Where())
call cursor(1, 300)
call add(g:r, Where())
call cursor(1, 150)
call add(g:r, Where())
silent! normal! 30l
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
call cursor(2, 150)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=…
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma	alpha	delta alpha	beta alpha		alpha		gamma	gamma	delta	delta	alpha	delta	gamma	delta	alpha	gamma beta gamma	alpha	delta	delta	gamma		gamma		alpha alpha	beta		alpha gamma	gamma gamma	alpha	alpha		alpha	alpha		beta		gamma	beta	beta	beta	delta		delta		', 'bcbc本本本😀😀本😀本本日日本本aa語語日abc本😀本é本本bc日é日😀語😀本bc本語語日日本😀bc😀é😀日bc日a語aéé語日語a語日本bcbc本日本aa', '語é😀本ébc語a😀😀bc語bc😀語語😀bcbc日語bca日bcbc本bc日bc本éaaaa本a語日😀é本語本😀本a😀éé日bcé😀本日aabc日語😀bc日é日é本'])
let g:r = []
normal! gg0
silent! normal! $
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ab
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['fejdhggfehghgjjcebcbdcgaecdaddgadfajdebdcjaedbgaejfdfddjdibbbfjjgidhggefgbheiihahdiceadigb', 'dffidabfhabjhjhjhgbbaicjighgijihabjcjabahdejacbaifddegeghjfhdgjeiebieejcdffjdhdf', 'yy yyxzzz日zzz	zzzzzzzzz日	日yyyy日yyzzz日yyzzz	日     	xzzzyy		 zzz	 x	x	yy日 日 日 	zzz'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 200)
call add(g:r, Where())
call cursor(3, 90)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\ \ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gaddcciddfeicegjaifh'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! 4gj
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 90)
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['yyyy ', 'fjhaddajfgefhgjbdegbbjdabdifibfaedejejdifidjgcbedcgbaehceajafdjfbaffbgjeidhgchghhdcjgjjccbggcafjebghjaidccidiicffbicccheceiciccgiajcaijifajcgihadahediagjhabhffhcbejdabfhagaegbfbidjhdaiafbfhcadiejcgbcfhicehcjehacefbfaheeeajihdeibchibijagfcfgiaifbcadge'])
vsplit
vertical resize 61
let g:r = []
normal! gg0
call cursor(2, 90)
call add(g:r, Where())
call cursor(1, 300)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
call cursor(2, 150)
call add(g:r, Where())
call cursor(2, 200)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=…
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	xyyyy', '日😀é語a'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
silent! normal! gM
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
call cursor(2, 80)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\|
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['afagbdbfhfigegjfjffgcfcahebdcfbhdabihciegfcbhjebbbfhiabdhcaejdbeggdigihgijijbabbe', '	zzz x	zzzx日zzz	yy 		日x  zzzzzz日日日	xzzz日xzzz	日xyy 	yy	zzz日 yy zzz日x 日日 	x 日日zzz ', 'ceebd'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 300)
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ghebf', 'alpha lambda gamma gamma delta theta eta kappa epsilon mu delta mu iota beta kap', 'beta '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(3, 300)
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
call cursor(3, 79)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日 zzzx  zzz	xx  zzzxxyy日yyzzz日zzzyyyy	x日日日 yy	日	xzzzyy日x	zzzxxxyy日yy  yyx日zzzyy日		', 'idaibigjdfbdiffcdjfc', 'beta		'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(3, 500)
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
call cursor(2, 79)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=->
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['a😀bcbc😀語😀語ébc本😀😀a語bcbca日éabc😀bc語bc語ébc😀日bcéa本é本本語本a😀bcébc本bc😀éé日bcééa本a😀é本日bc日本本'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
call cursor(1, 90)
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gcfafjddgggejafegjgi'])
let g:r = []
normal! gg0
silent! normal! k
call add(g:r, Where())
call cursor(1, 90)
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['eta mu mu gamma zeta zeta iota lambda iota beta delta gamma lambda lambda eta epsilon mu z', 'fefhagfhejfhccaiijhbhhccdgjibjfidbefccfbibfegegdjjcffbcibdjhdecccjejfebdecjigeejhjcfieichf'])
let g:r = []
normal! gg0
call cursor(2, 80)
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['epsil', 'cbjdi'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! gM
call add(g:r, Where())
silent! normal! gg
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
call cursor(1, 150)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=…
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['本bc本ééé本bcbcbc日語é日日日日😀bcé日a😀語😀😀日本é日😀日😀日本日aabca日😀😀aé😀日😀é日aéa日😀語語a😀bca語bc語語語é本本語😀日bc😀本語é本😀abcéa本日日a本éé語aéé本本bca語語bc語bcébcbcbc日日bca本日😀bc語語語a日日é日😀é日😀語é本é😀本語語語日日aé本éé😀語😀語bca日日é本語aé本😀語語😀bcbcbca語ébcaa語bc語😀aa😀éébcbcbcébca日語bc日日😀bc本bc😀bca😀😀本日日😀語é語éabcéé本ééa本bc'])
vsplit
vertical resize 61
let g:r = []
normal! gg0
silent! normal! 4gj
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
call cursor(1, 300)
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
call cursor(1, 81)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta	delta alpha beta	beta		gamma gamma alpha alpha	delta		alpha	alpha	gamma	gamma	alpha beta		alpha	beta	delta beta		alpha	delta	beta	beta	beta		delta		alpha		beta		delta ', 'yyzzzxzzz	 日zzzxyy yy	zzz xyyzzz日日x 日	zzz	x zzz  yyx日yy日x日zzzx	yy日yy		zzz日zzzx	日'])
vsplit
vertical resize 61
let g:r = []
normal! gg0
silent! normal! w
call add(g:r, Where())
call cursor(1, 150)
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
call cursor(1, 300)
call add(g:r, Where())
silent! normal! 0
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
silent! normal! gg0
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['iota epsilon delta eta theta mu zeta zeta zeta epsilon beta lambda beta alpha k', 'giedaicageiiacdchcehaehciacjcecgidcbdggiebgdchbidajibhfbcaebghdaegfbdjhhceeheggbi'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 81)
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
call cursor(1, 200)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=…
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['kappa epsilon lambda beta delta epsilon iota kappa alpha epsilon theta theta epsilon lambda gamma lambda epsilon kappa delta delta theta zeta alpha gamma theta theta epsi'])
let g:r = []
normal! gg0
call cursor(1, 200)
call add(g:r, Where())
call cursor(1, 200)
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['theta', 'gaiaa'])
let g:r = []
normal! gg0
call cursor(2, 150)
call add(g:r, Where())
call cursor(1, 500)
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
call cursor(2, 82)
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
call cursor(2, 79)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=…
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['djcecjfagcbidcdfcfahgjhaggdcbahhcciddihgedfdgcebiehabaggdbfbhjjjhfegcjcgeajgedfi', 'epsilon alpha delta epsilon epsilon delta eta delta alpha eta iota iota mu epsi', 'theta kappa epsilon mu epsilon zeta alpha epsilon gamma alpha theta epsilon gamma'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! j
call add(g:r, Where())
call cursor(2, 90)
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
call cursor(1, 150)
call add(g:r, Where())
call cursor(3, 300)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ab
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bcébc'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
silent! normal! G
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=->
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x zzz'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call cursor(1, 500)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['fjedfeibjcadibbchbfgbfahigedhhcdcggciaihgejebeiccafdechbggidaiefeieibfdgfjcgdccigcjbhgecfadichajbgacgjgcjghchghagjfebagi', 'jffih', 'aabdfiifehdafgeafjafaahhecajhfbabafieacebcafhbjdiihhccheeghjhjahfhacacbdibbbfcjg'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 90)
call add(g:r, Where())
silent! normal! 30l
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
call cursor(1, 81)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(2, 500)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=+
set cpo+=n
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' 日zzz', 'chfcdadcbiigicdaihec'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
silent! normal! w
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
call cursor(2, 100)
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['a日語aaééa😀語bc😀😀日語😀日bc'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 200)
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
call cursor(1, 81)
call add(g:r, Where())
call cursor(1, 200)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=↪\ 
set nu
set sbr=>> | setlocal sbr=+++
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta iota epsilon mu alpha beta lambda eta iota alpha theta mu iota epsilon eta'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! gj
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
silent! normal! gg0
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gagjjbaigiiahgggggeeedaahajedibcbfgbbdhgihcgfeaffbjcjaigjhjeijfbidhjddhdecjbceiidd', 'ffifdgighgihgegeegecgdejhcbejccaajiiehbfecfjgcbhidgabighggacgcgbhibebcdahcbhggiec', 'ggcjaiiiaaacjeebbgjcjjehcjdjcaecjgcgcjacichiiadbjiibacejjdagfbejiciedfabejifieb'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(2, 150)
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\ \ 
set sbr=x | setlocal sbr=+++
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['hddfgdchfidegefjejdgadjhdeebcaicjbgggfjihcaajafccbbdiddafdeggicaccaefhgedigaebhcifbefjbbji', 'gbdahabedghdedaihibjbfgjfdeejbcifbjhehbhcjjfaaahaijgfibcffajejibeffbhbcfdjghdbij'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! g0
call add(g:r, Where())
call cursor(1, 500)
call add(g:r, Where())
call cursor(2, 81)
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['daebifjjhaadeaeacgcahdegdifhdgjaabhgiadeaehgeghjfcfcbcbebcebfchbcaccafajccjdhcg', 'gbcijddafcbggadfghebjjfaigjegcbfgfehhfdiibbbibgbaideabhbcbeaicebgdibihhhfaaiejgdge'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! $
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
silent! normal! gg
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ab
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta delta delta gamma delta		delta	delta		beta delta	delta beta	delta	delta		gamma beta	beta	'])
let g:r = []
normal! gg0
call cursor(1, 82)
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
call cursor(1, 82)
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ab
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha	beta	gamma	beta beta	delta gamma beta		alpha	delta		alpha		delta		gamma	alpha	', 'iota zeta zeta zeta theta kappa epsilon zeta kappa gamma eta zeta eta epsilon epsilon iota kappa eta beta mu iota alpha epsilon iota lambda mu gamma eta beta epsilon mu delta mu delta lambda eta gamma zeta eta beta eta iota epsilon theta lambda mu ka', 'x日日日	日 日x		zzz 	日 	yyx日	xx	xyyyy  x	yyxxx		  	yyx	yyyy	yy	x日 yyx日 日yy		 日日yyyyyy '])
let g:r = []
normal! gg0
silent! normal! gk
call add(g:r, Where())
silent! normal! 30l
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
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
set sbr=NONE
set rnu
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbhdabjbddciiccieiefaiehcfcjagdibghdbbdghaccjgegjdeihcbbfihjgeajhhfdihbhgbjijif', 'fbhig', 'lambda iota gamma alpha delta alpha alpha mu theta beta gamma beta zeta kappa iota'])
let g:r = []
normal! gg0
silent! normal! G
call add(g:r, Where())
call cursor(3, 150)
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
call cursor(2, 81)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['😀語語語éébc日a語語é本😀é語本本aé😀a日日日a語bcé😀abcé本語日日本é😀本日bc本😀aé日語語😀a語é😀ééébcéé😀a本本abca日é語日本bc日語日語本語本bc', '本aabc語語😀aa語😀bc😀日😀日abcbca本日bc日a本a語é😀日語日bca😀本bcé日本日本本日é😀é語bcbcbcé日日語😀日bc本日語日日aébc', 'ehjjeiheeidifhecaeafghgdeajfjaeiheicbbcgcifeaggchiidjjjjagihejidfdhdideccjdjajd'])
let g:r = []
normal! gg0
silent! normal! g0
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
call cursor(3, 80)
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha		delta	alpha	gamma delta delta beta		beta		gamma beta		beta	alpha		alpha	alpha	beta	gamma	gamma	alpha		beta	alpha	', 'xzzz日 日zzzzzz 日x	日yyzzzxx日yy	zzzzzzzzz日zzzzzzxyy xyy日 日yyyy日		 zzz yyyy	yyzzz	zzz ', 'baiagbihhahfahibihaeieaajcbgjahdcjfhechifibfggdbggaejfcfhabdcjehbbccchijebfddihecadbdddbif'])
vsplit
vertical resize 61
let g:r = []
normal! gg0
silent! normal! 0
call add(g:r, Where())
silent! normal! 0
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=…
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日yy日 x日 	  x	xyy	xyy'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call cursor(1, 79)
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
call cursor(1, 500)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ab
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta	'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
silent! normal! 10l
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aé本bc', '本a本é日', 'faecb'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
silent! normal! 100l
call add(g:r, Where())
call cursor(2, 300)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\|
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['mu gamma theta epsilon gamma epsilon epsilon alpha lambda lambda lambda kappa eta mu theta', 'iota ', 'kappa'])
let g:r = []
normal! gg0
call cursor(3, 200)
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta		'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
silent! normal! 100l
call add(g:r, Where())
silent! normal! gg
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta	alpha	gamma		delta	beta	delta	beta gamma		delta	alpha alpha gamma beta	alpha beta		delta		alpha	beta delta	beta	gamma	delta	gamma	alpha	beta	delta		delta	beta	delta	delta gamma	alpha		alpha		gamma	delta		alpha	delta beta	delta		beta gamma alpha	', 'zzzyy	 xzzz	zzz		yyzzz		zzzzzzx 日  	zzzzzzzzzyy zzz			yy	yy日yyzzzzzz		xzzz 日	 zzzyy zzz 	 x  日	日		日 	日 yyxx	yy日日 	yy	  x'])
vsplit
vertical resize 61
let g:r = []
normal! gg0
call cursor(1, 500)
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=…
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dagccbbaahhhaihjecficjefgcgiheeggecabacccbighebdajbbbiehihhaceedcahddcaffhbaaie'])
let g:r = []
normal! gg0
silent! normal! 4gj
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=…
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['epsil', '	日xxyy', 'ibbjh'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! g0
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
call cursor(3, 90)
call add(g:r, Where())
call cursor(1, 81)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ab
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['xyyyyzzzyyzzzzzz日		zzzxyy 日yyyyyyx				 zzz yyyyyyzzz		zzzzzzzzzzzz日yyyy yy日yyyy	yy'])
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=…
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['lambda mu iota gamma', 'gamma '])
vsplit
vertical resize 61
let g:r = []
normal! gg0
call cursor(2, 150)
call add(g:r, Where())
call cursor(1, 300)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(2, 90)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=…
set cpo+=n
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['😀bc日語日bc本😀😀ébc日bc語語語bc本😀語本a日a語😀bcaé本😀é語a日éa😀é😀語語😀a語本本本語😀aébcbc日é日本a日é本😀😀本éa😀😀é本日😀本日日bc本日日é本a本本本語語é日bc本本日😀😀é😀bc語a語本語😀本😀aaa語é本abcbc語aa😀é日本語日本😀bc語本😀本語語語本本😀日日日語ébc語語bcé語éa本é😀a本😀語語日本a😀aé日a日a日é😀😀é😀a日é日日本本bc本😀日aabcéé日日bcé本é😀語😀日日😀a😀本本bc日本日日本語本aé語語é本bcé😀語😀😀本ébc日abc本aéé語本語語語éé😀😀bc日bcbcéé本abc😀ébc語😀abc語é本bc本é日語a本😀😀本é日é日日本本abc本aaabca日éaa本ébc語é本日本é本😀本ébc日éaaéaabc本bc本😀日語bcbc日😀éé語語ébc語bc語日abcbcbc日aa日a本é語ébcaa語日a😀'])
let g:r = []
normal! gg0
call cursor(1, 200)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 300)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['fceid', 'gamma', '日é😀a語'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
silent! normal! b
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta	delta		gamma		gamma		gamma	delta delta	alpha beta		beta		alpha		gamma	beta delta	alpha alpha	alpha	gamma		alpha	beta	gamma	delta		alpha alpha	alpha		gamma	alpha	beta	'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! g^
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
silent! normal! 0
call add(g:r, Where())
call cursor(1, 90)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\|
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gcjgcgaihihhdjhafdfhibhjiccccbfbdcfgefebjjecedffjjhaadeigcdfcdjbccddbigcbgfaccegcgehjcijci', 'bc本😀é', '日😀😀語日語本語bc日é本語ééa本語😀😀日日😀éé語a日bcéébcaa語本日😀語😀😀bc語abc😀bc語é日本é本é語語bc日語😀日😀éa日語a語😀本😀語😀語本bca😀bcbcabcéa日ééa語日😀é😀é語bcbc😀本日a😀語本本日語語😀bc語日😀bc語é本bcéa😀ébc日bcé語日本日本ébca日😀a😀語😀本本語本😀é😀日語語😀'])
vsplit
vertical resize 61
let g:r = []
normal! gg0
silent! normal! g0
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
call cursor(3, 81)
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['lambda theta mu lambda alpha epsilon beta iota delta mu mu iota lambda zeta eta epsilon gamma theta gamma kappa iota delta alpha eta zeta eta zeta eta iota theta theta ep', 'fihhfggadgcdehfidfgdgfdjhgacjijjedigheibfcbfabaddifgibiiiggbeigacbcfifccidgdbheegbijhechefaeacajjbgfjjiieifbdjbeagggbhibebffdbaaeeiaijejfbcgddhbceijajbefdeigfabebfhfefegaghaghidifhedceifgiiajifhbhidcabjdhccijihfibjiibjifacchfagdjegfheijhhgdeajjdjhgig', 'iota mu zeta zeta epsilon zeta zeta theta zeta epsilon kappa gamma epsilon alpha iota zeta'])
let g:r = []
normal! gg0
silent! normal! 30l
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
call cursor(3, 90)
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=…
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' 日zzz'])
let g:r = []
normal! gg0
silent! normal! b
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
call cursor(1, 500)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\ \ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['本語bc本語aé日本語語bcé😀日本bca語😀😀😀😀bc日abcbc本語😀é本語é日bc日éé本日日語😀語語abc語bc語本a😀éa語bcaéabc語本😀bc語'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! w
call add(g:r, Where())
call cursor(1, 81)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['jjhgd', 'ddgadhieagifffcebhhjjehegdjdbciejhehidcbjjhhiciggecbfjhacegccdeicgfjbachjdfdgdjaaafbfabaciabfagibhieidfdjbacfgbjehibbheh'])
let g:r = []
normal! gg0
silent! normal! gk
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
silent! normal! gg
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['abahbdigcgahjcdfbcfddccidabiidcbfeadhbjhhihecggiibfdcecgjabfiafcjfdgibjicfcbabj', '😀abc日'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! b
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ab
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['hgbai', 'iehgbchbcadehhdbiffjhaaheidcefejbfjjjfffdcecgeichjhcjafiififgjhiehcjicfbghbidcfecgjjfdhgghdfigheahdhghghfbbhjgegbdigbbcciggbciihjfgdfhgejdcfgecbfgbcbeeeiiaahhgaajbejehjjiiabagjecgcjihjihaaghghicfedecffbchgcgdjgbadbgciiagdhdefehefbcibebgcaheabfiiajffjiijedfghefcigfeigjeggffcbigaijiafajecbbiajdcdccaaifhjbjhebijeigbajifecebiddhhcfcgabhcjchaebfcfhcedjjefbafdhdfhjaddgadgeaefjeicjdehgjhbcbedacejbjebadij'])
let g:r = []
normal! gg0
call cursor(1, 79)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call cursor(1, 200)
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
call cursor(1, 200)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\|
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['本😀é語😀語a語語語😀bc日abc本éa😀本bc本bcabca語é語語bc😀bc😀語éé本a語語bcbc😀a本é語bc語😀a本日😀日日語本abc😀bcbcbc😀日ébcaaabc本本😀a日ééa本日bcé😀本😀😀😀😀é日bc語bc😀é😀語語日aa語語bcé本本aé本a本😀😀😀本é日😀本aé😀語本本語bcé日bcbc語aa日本aa日a語é語😀日日本a語é日本日a語語ébcé日abc語語bc語本abc日é😀a語本😀日本a日語日aéaé😀a本😀😀a語😀éa語本日😀日aaé本本語日本bc日日日語a本a語語é語語😀aéé本ébc本bcéaa😀éa本語bc語😀éabc本😀é語語bc😀😀😀bcé語ébc本a😀a語本😀bcaé日語日語語bc😀a語日é日日語bc本本本é😀日bc語bc本é😀éé語語本日😀日😀aéabcaé😀😀bc日本a😀aa日日語本éé本本語😀語bcbc日日日本aa😀本ééabcéé日本ébc'])
let g:r = []
normal! gg0
silent! normal! 30l
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
silent! normal! gg
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ab
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['éé語bc日éaéééabc本日本語日語😀😀aa日日本abc😀語本é😀a語日é語éé語a😀語é本bc😀a日😀aéa日本aa日é語語本bcbc本本日本日本本日é', 'x日	 	 yy	zzzyy日 	zzz日yy日yyxyy	 	yy日zzzzzzzzz日 yy	zzzzzz	日日xzzz		日zzzzzzxyy 	xyy'])
let g:r = []
normal! gg0
call cursor(2, 150)
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
call cursor(1, 300)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\|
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['theta', 'xzzzzzz', 'degfj'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(3, 200)
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\|
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha	', 'epsil', 'alpha'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
silent! normal! g$
call add(g:r, Where())
call cursor(2, 500)
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
call cursor(3, 90)
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zzz日	zzzzzz日zzzyyzzz日日zzzzzzzzz	zzzzzzzzz	zzz x	yyyy yyyy	 zzz	 	yyxyy日zzz	日zzzyy', 'xxzzz yyzzzzzz日		 yyzzzzzzzzzyy	日zzz日日yy zzz	xyyx 日 yyx zzzxyy	x   x日		zzzyy 日yyx zzz日x日x '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 90)
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
call cursor(1, 150)
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\|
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma alpha zeta iota epsilon eta iota delta beta beta alpha zeta kappa mu kappa gamma zeta beta delta iota delta theta ', 'gabcjadaiheihbfedchdagdfddagighbjediihgeffhdddihjjjcfhiejiiahgjhihfaeajhgcgcdbge'])
let g:r = []
normal! gg0
call cursor(2, 300)
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
call cursor(1, 90)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=…
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['😀aa😀bca😀a本bc😀bc日😀語éa本éé本語日😀本bc本aé語éébcabc日本本本é日😀語日bc😀éaé語本日語ébca語bcbc語本本a日é本😀a本語a😀日abc本bcaabcé😀本日本語a本語ébc日日ééé日a😀日bc日語é日😀a日語abc本日日日語é😀本é日日abcé語😀😀a本aa日bc日bc日bcé本本本bca語日😀😀語語bc語日a語😀abcbcéabcbcbc本語語a本😀bc日本日日aaa本😀日aaa😀日語😀日bc本本éé日éa😀語語😀a語aaa語日bc本本a日語abca日本'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 80)
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
call cursor(1, 300)
call add(g:r, Where())
call cursor(1, 90)
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=->
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gjbcdgddffccgfiifidicdbdedccfadaggcfjhbeejjbaedchcdgajhiaecbchfcfeiediggfjifihhbf', 'beta	alpha	beta	gamma	beta	delta		alpha beta alpha	alpha beta		gamma gamma		delta	'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
call cursor(2, 300)
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gieaihghefggbifcdcecbaggdajgjchbjhdebdgaaifdifcdgaffiagihjabaiedfhbhbbfehaffhaeabd', '😀本語a語a😀😀é本語本本é本語語bc本bc本本éabc😀語語aébcbc日😀aa日日a😀日😀日本日😀bc😀a本abca日日語語bc本😀bcbcabc本日ébc😀日aé語é😀日語bc'])
let g:r = []
normal! gg0
call cursor(2, 40)
call add(g:r, Where())
silent! normal! 30l
call add(g:r, Where())
call cursor(1, 81)
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
call cursor(1, 82)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha theta gamma ep', 'a本a日abc日bca語語bc本本語語😀😀a語本bc日ébc語日aaaé😀bc😀a😀本😀日本本bc語😀bcé語日😀éa😀bc😀😀日日日日😀é😀bc本日本😀本日😀語本'])
let g:r = []
normal! gg0
silent! normal! k
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
call cursor(1, 82)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日bc本bcbc😀bc😀bc😀bc語😀a語é日bcabc語bc日bcbc語a語日😀日bcéé日é😀bcbc本本😀本é😀語語語😀😀é日日aa😀ééééé語😀本bc'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! k
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' xyy日日zzzyy	日zzzzzz 	zzzyy		x	zzz日 xyy日日	日yyzzzzzzzzzxzzz日zzzzzz	yyzzzzzzxx	zzzyyxzzzxzzz日xxzzzxyy 	  xxyyzzzxyyyyyyzzzzzz'])
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=->
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ajdhhbfgiddeadhbdaed', 'lambd'])
let g:r = []
normal! gg0
call cursor(2, 100)
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gcdaahceehgdfebjjghjcigfchagggedbeadhefhjbafffbchfacjcjbigedfdjeaadghdbecgbaeeif'])
let g:r = []
normal! gg0
call cursor(1, 200)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
call cursor(1, 200)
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['hfbdjdddeihdeadbjfihcdigifaecfcicadjcjcggcjeccgeeibbgbcbidcijedjfhebifdajdhjiah'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! g$
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\|
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta	alpha alpha	gamma		delta beta gamma	beta beta	gamma gamma alpha	delta	alpha		delta	beta	', 'yy日	日 zzz日yy	zzz	 zzz', 'gamma	'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(2, 200)
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
call cursor(3, 500)
call add(g:r, Where())
call cursor(3, 300)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=…
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ejfdjgjeafdfaiddgffgjhfdjfbifaabeebecieedeijijeijhdeiicafahfdadjicdaaidihfdgfijebh', 'alpha	beta	beta	gamma		delta delta	beta		beta delta		beta	gamma	delta	alpha delta alpha delta		'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! 100l
call add(g:r, Where())
call cursor(2, 150)
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\ \ 
set sbr=>> | setlocal sbr=+++
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['iota lambda lambda t'])
let g:r = []
normal! gg0
silent! normal! ge
call add(g:r, Where())
call cursor(1, 82)
call add(g:r, Where())
call cursor(1, 200)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 150)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=…
set sbr=x | setlocal sbr=+++
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gfchgghheiacfcidiaajeebggbhjefdijfcaajdcfjfhahbgggciiijgfibifbhfghebjghfhachcecejjagcidcigjibjjcbaacdegiedfbcibbdegfbfhjcfiedjegechgfbicjeadgciaeaddcjcajehageddjfeejfjabh'])
vsplit
vertical resize 61
let g:r = []
normal! gg0
silent! normal! w
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\ \ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['本日本本😀😀日日😀本語語bc語日😀a😀😀'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
silent! normal! $
call add(g:r, Where())
call cursor(1, 90)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>\ 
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['eta delta mu beta mu mu gamma kappa eta theta theta zeta alpha mu delta epsilon iota epsilon kappa theta gamma beta iota gamma epsilon eta beta alpha iota delta gamma kappa theta alpha iota eta epsilon theta delta zeta lambda eta alpha alpha theta lambda lambda kappa gamma gamma eta kappa kappa mu iota delta beta alpha lambda alpha epsilon delta theta gamma epsilon gamma epsilon alpha mu epsilon e', 'egjefehiadeagfahjhjdhgbhgjedbafjfabjajefccijefegfiihjgiifcjiddgeihehhdbhidacgaghgddjcjegeejibabfigaedjgjbijagjjefhcbgihh'])
let g:r = []
normal! gg0
silent! normal! 0
call add(g:r, Where())
call cursor(1, 150)
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
set sbr=x | setlocal sbr=
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日日日yyzzzyy	 xyy  x日日 日日xyyyyyy日yyxx x	zzzyy日yy日yy日zzz日zzzxyy	日日zzzyy xzzzx	zzzzzzx	xx	yyzzzx	yy日yyyy		x	x	zzz zzz 日xyyx yyyy 	zzzyyyy	yyx	x日yy日x	yyx日	 	xzzzxx日xzzz	zzzzzz日日x		yy日yy	yy日yyx  		x日		日zzzzzzxyyyy zzz 日日x	   x xzzz日 zzz	zzz zzz yy 日x zzzzzzyyzzz 		zzz	xzzzyyyy 日zzz	 	 x  日zzzyyzzzzzzyyzzzxxyy日	zzz	x yy日x	yyyy	zzzzzzyy日zzzzzz	 yyzzz日yyxyy日xyy日xyy日zzz 	yyx xyy	 xyy	zzzyyxyy	日日 yyxxxzzzzzz'])
vsplit
vertical resize 61
let g:r = []
normal! gg0
silent! normal! 10l
call add(g:r, Where())
silent! normal! 30l
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
call cursor(1, 82)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['語a語é😀', '本bc😀😀aaé語本語語😀本é😀😀本a日本é語ébca日😀abc語語😀本日é本é😀本éééabcé😀abc語本日日本a日bcé語aaaaa本😀é日ébc日😀日é😀'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 79)
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ab
set nu
set sbr=x | setlocal sbr=
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['eta epsilon epsilon iota beta alpha zeta iota lambda lambda theta lambda epsilon theta alp', 'bbhabdecjhcgcddghagdabdecefcibcbaabecgcidjjdbhfacbbjgcfcjidcjajffjcghhicbjbeghiigacijfjchc'])
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
call cursor(2, 150)
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\ \ 
set rnu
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma ', 'cdibgddefhjiejbhadgf', 'zzz日日'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 100)
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
set cpo+=n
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['caida'])
vsplit
vertical resize 61
let g:r = []
normal! gg0
silent! normal! g^
call add(g:r, Where())
silent! normal! gk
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
set sbr=+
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['a本語😀😀bca本語😀aébc語bc😀😀本本é日é日日語a語a本語語é本bcbcé😀é日😀é😀語aa😀語bc本日bc本語日語本語ébcbcébc語語a😀語bc😀bc', 'alpha	gamma	beta	alpha	delta		alpha alpha	beta		alpha		delta	gamma alpha alpha	gamma		'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 500)
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cfcfdfibffgjbhcjeefcfcffdfcfjfbbhjeeajbaaidjhcabggebhedagbdbegahfagjagdbahgaedaeacfgefeedhjegaigcigdjfaichgachfbjccibdjcajabacbdiijdejhcgigebjcegejafjbbjbchafifibijgadahcbfijffhchbehhbffagiichgfabhbfdciciebgfeghjafehghedfhfecgghccfcbagadedjcfjjaecdej'])
let g:r = []
normal! gg0
silent! normal! ge
call add(g:r, Where())
call cursor(1, 500)
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=->
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha	alpha		alpha	alpha	beta	beta	gamma beta beta alpha	alpha	delta alpha	gamma	alpha	gamma	alpha	alpha delta	delta alpha	', '😀語é日本語本😀ébcabcbcabc語éé語a日é日aaa😀語é本本aa本bcéabca本😀本aé😀本本bcé本é😀語日a本語a本ébca😀aa本aa😀😀😀bc', 'xzzz	 yyxyy			日日xyyyyx 日xxx	yyx	zzzyy				x  zzzx日yy日日  xyy日x	zzz 	x日xzzz x日  zzzzzz日日		   zzzzzz	zzz  		日x	x yyzzzx	yy日zzz日	zzz日xxyy	zzz xyy x x日日 	 日 yyx	zzzyy	x	 yyx	zzzzzzx	yyzzz日yyzzzyy 日zzzzzz 	 x 日  yyzzz日xx	 	x	zzzzzz日yyx日	 yy	zzzzzz		x	日  zzz'])
let g:r = []
normal! gg0
call cursor(2, 79)
call add(g:r, Where())
call cursor(3, 2)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=NONE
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['fjbjejjfdfejagiiaehhdhcaddccaceaghgbcfbfecjfbjidcfffiebfdgiacddjfefabffbjcbbhdhfce'])
let g:r = []
normal! gg0
call cursor(1, 300)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
call cursor(1, 81)
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ab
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日aébcbc😀日ébca語ébc本本日ébcbc日bc語日本😀bc😀本😀bcéé本日語bc😀語😀aaébcé本bcbcbcaa😀😀éa日語bcbca語語😀本語😀日語bc本a本日é', 'bc日aaé日本語日語😀éa語a日é本本😀bc本日éa日日a日😀aéé日😀本日日語a日日😀語é語aé語語a😀ébcbc語éaé日本😀日é語日語本日本日éa語a日bc'])
vsplit
vertical resize 61
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
call cursor(1, 90)
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
call cursor(2, 81)
call add(g:r, Where())
call cursor(2, 300)
call add(g:r, Where())
call cursor(2, 200)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日語é日aé😀日😀a日日é本aaé😀😀abc日語a語😀語éa語aa日語ébcé本abc語aa本éa語é語bc本é😀bcbc語😀abcbcé😀日日本aaabc本😀abc本abc本ééé😀語aé語a語é😀éa😀語bc語語aaa本😀本😀a😀本本abc😀日é😀本本aabcé本bc😀bc本😀日本a本本aé😀😀ééaé日é😀日é😀本語本bcbcaabc', '日😀日a😀éé語bc本aaé本日bc日bcé語éabc😀bca語é本本aa本😀😀本abcaébc日語😀日日😀😀a日語本😀本本😀bcbc日日語ébc語éé本日日日😀本'])
vsplit
vertical resize 61
let g:r = []
normal! gg0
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
set sbr=\|
set nu
set cpo+=n
set sbr=>> | setlocal sbr=
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ahbbhcgaaibdabhbebdfegdahdffdfgjhbachcffdjehfjhefcgjidiifcijdgciecbaghcaghhcidj'])
let g:r = []
normal! gg0
silent! normal! j
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta	delta	delta delta	gamma	beta		beta		beta	delta	alpha	gamma		gamma		gamma		gamma	beta	gamma	alpha		delta beta	gamma	', 'delta alpha	beta	alpha		', 'eiiddhjjcdjcdbigdabcjbegicaijggfaibigjedcgbghagcbgbbjbedjiibebfffijhiaiccfejdchi'])
let g:r = []
normal! gg0
silent! normal! ge
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ab
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['hgahj', 'cibggahjfcggeadigiggigdecghjgecdegjdaihagddajcfhfabeagjccieijjdadcfebiafbdfgceh'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 82)
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha		delta		beta gamma		gamma gamma		beta alpha	beta	alpha		gamma	alpha gamma		', 'é😀aa日本a😀a日bc本語a本日😀😀é😀bcbcé語a日本bcébcé😀😀本本ébc日😀😀本😀a本aéé語語bcé本a語bc語本a日😀語é日aé日bc本本本語aa語本é語😀日a日', 'yyzzzxzzz日yy zzzyy日日x	x		 日日	 x xyyyyzzzzzzzzzzzz  zzzyyxyy 	日yy日zzzzzz日	x		x		yyyy日x日	yy '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(3, 500)
call add(g:r, Where())
call cursor(1, 150)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta gamma		alpha	beta	gamma gamma beta beta	delta gamma		delta	gamma		gamma beta	'])
let g:r = []
normal! gg0
silent! normal! gM
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
silent! normal! 30l
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\ \ 
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x 日yyyy 日 	 xx 日			日x日 日 zzzyy 日	yyyy zzzyy 	日yy日x	日yyzzzxzzz	日yy日日 	yyxx日		日		 zzz'])
vsplit
vertical resize 61
let g:r = []
normal! gg0
call cursor(1, 40)
call add(g:r, Where())
call cursor(1, 300)
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
call cursor(1, 200)
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
call cursor(1, 150)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\|
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['kappa mu epsilon iota iota lambda beta eta iota epsilon iota alpha alpha gamma '])
vsplit
vertical resize 61
let g:r = []
normal! gg0
silent! normal! gm
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
silent! normal! gg0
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['iehbfegaejbeidhibacghbheefdgeadgdaahjcifidhaedbhdgffciaifhhahjefedfefjadhchffjaceccjfijfge'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! 0
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 40)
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
set sbr=\|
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gefif'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 80)
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
call cursor(1, 82)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' x日zzzyyxzzzyyx日 日  xzzzyyyyzzz日日yyzzzyyzzz zzzzzzxzzzxyyx zzz x zzzx	 日 zzzyyyyzzz'])
vsplit
vertical resize 61
let g:r = []
normal! gg0
silent! normal! 60l
call add(g:r, Where())
call cursor(1, 500)
call add(g:r, Where())
call cursor(1, 90)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['lambda mu iota lambd'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
silent! normal! 10l
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=->
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha	alpha	beta	delta gamma		gamma	delta	gamma	beta delta	alpha		alpha delta delta		', 'yyx	x', 'ééa日日bc😀a語本語a日語本語bcbcbc本本日語😀é本語😀a日日本本bcabca本😀😀éa語語本😀日é語本本a語é😀日éa😀本語a語a本本本a😀😀é😀😀bcbcé日é本éa本'])
vsplit
vertical resize 61
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta gamma	gamma		delta	alpha	beta beta	alpha alpha delta gamma	alpha		beta	gamma		', 'ddebheaibgaaajifchifgjgbjjcfgbdbdcjdfjabgdiigeaccaegdfdfagjeaaeiceefiadbdadagbe'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! w
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  yyxyyxx日yy日 yyyy x		zzzx	 xyyzzz	日yy x	yyyyyy zzzx日zzzyyyyyy yyzzzxxxzzz日		yy 日yy', '  	日 yyzzz	xx日 x	日zzzzzzyyxzzz 	x  日   日x	yy	日	yy	zzzyy	日xzzzzzz	日x yyyyxzzzyy zzz', 'afjhd'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! j
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ab
set sbr=>> | setlocal sbr=+++
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['😀😀bcbcbc日éé本é本😀語語日本aéaé日語日ébcbcabcaéé日本語😀bc😀本語a本日éabc日😀bc本é日abc😀aa日😀日bcééaé日é語é本語'])
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
call cursor(1, 90)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\ \ 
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['hbdfahjdafgcdaghahjaecfaifcahbhjdhbjecjdcijbhhijigdfcadgdgbajicddggaifdjibhhggjbjggdddefgabdbhhibdcfeddafiedcdfidhbjjebfgebbeicddbcdfggagbjjaegehichibfihihcchdjahadfbedjfbdhdfggadcbbegedgjgheebihjbbcjigjahjehhijccjfceijhhbhgcbdfhgfcfijfjigehggggbechi', '日	日zzzyyx yyx日	日xxyyzzzzzz日 yyx 	zzz	x zzzx	zzz	日日日zzzx				x  xyy日  	zzzx	yy日yyx'])
let g:r = []
normal! gg0
silent! normal! gM
call add(g:r, Where())
call cursor(2, 80)
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
silent! normal! 0
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['chebjjajgcebadcgcjghjadeafcifdeihdgehhdagcihhcjcdgffeefahajeefceciefbgceegjjibjjffcjadiidfjgghceceiddaefiedfheedgejhchbdgibgjbihdadhacbjdffgijhaeghigadjejijgjghedfbjjggaeifgbciiigeefdgbddjedcfjajibefjgifddheiagdadjedbcdfhdaiifcecfefebdjehdjjaefdjgiichcdgabahbefadhjgafcdffbahigfcdbgdjjchfcegaagcfaahedccdbebjihabafiadifdiighjjahchfaccfcgfgdjjejihiiaaegaidbjdhjbegeaicjjcagceefidijhjicacicgideffgfigij', '本😀aé本'])
let g:r = []
normal! gg0
silent! normal! ge
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
silent! normal! gg
call add(g:r, Where())
call cursor(1, 500)
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本😀é語日日日a😀ébcbc本😀本😀日éébc本日bca本日bcé語本bca本本😀語bc😀日😀日語😀日語😀bc😀éaaa語abc日語😀語本bc日本本éa語日é', '	  日zzz日yyzzzxzzzyyx	zzzxzzz日		日zzz zzz日zzz日x日yy日xyyx  zzz 日		zzzx日yy	日 x日xzzz	zzzzzz		 yy日x 	zzzzzz	 yy  xyy zzz	  yyzzz'])
vsplit
vertical resize 61
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
silent! normal! 30l
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\|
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['abieadjaabbfbchbdaih', 'bdfeabiggbcefaecidggfaechjjfghgagdccbcifijddahbaabbfaghhhhajdfegeihjheiahchihac', 'fgabehgdgjhaibajgefjaggcdbbijajdgahijceehjcbigdhhhgfceejfhddffchedgjbehdggehhfg'])
vsplit
vertical resize 61
let g:r = []
normal! gg0
call cursor(1, 82)
call add(g:r, Where())
call cursor(2, 90)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=…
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zzzxxyy zzz yyxx		yy', '本a日本bca語本日ébc日bc語😀日日', 'ffbefjadhbediababdii'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! 30l
call add(g:r, Where())
call cursor(2, 81)
call add(g:r, Where())
silent! normal! 30l
call add(g:r, Where())
call cursor(3, 81)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['epsilon lambda epsilon zeta alpha gamma iota iota epsilon gamma kappa eta beta eps'])
let g:r = []
normal! gg0
silent! normal! 3gk
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['é語abcbc語a語日aé本😀本bc😀語a語本日語😀本é本abc日bc語😀bca本語😀bcéé😀本bc本bcbcé本a😀😀日a日a本本語bc語é日bc日aaaa日本é😀bcéé本aa日éaabcébc日ébcbca日bc本語a日本語éa日éa日bc😀bc本😀éa本語bc日語語bca😀日日bcé日a😀ébc😀😀本éabc語bcbc語日a😀日a😀日語日é日日本語aé本bc本a語a本本語語日本a語本本日本😀本日本本😀😀é日é😀bc日😀é本é😀😀bca語aa日é日語aébc本本本語日😀日日語a日bc😀bc本本日日😀bc日a😀aééaé本本bc😀日語bcéa本日日aé日日日日😀aé😀bc語éaa語日日😀😀éé😀語語é本ébcbcébcébc本😀😀日本é語ébc日😀😀日本a日bcé語a本語a語éa日é語😀a日本語日語😀本語é日日本😀😀é語日a語a本bc😀a本本本語ébcbc日語bca本bc日a本bcbc', '  x  '])
let g:r = []
normal! gg0
call cursor(1, 90)
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bc😀本bca😀éa😀bc本😀日é😀éabca語aé日本語bcé本日語本語bc語本本bc語é本😀aa😀bc語é日bc😀本aabc😀😀a😀日éé語a日😀a日語a語語éa日a本a本日語bcébc日a語語bc語本語aé日語日ééé本本é語bc日bc', '日x日 yyx日	日zzz日	zzzx yyyyzzzzzzxyyzzzzzz 日zzz zzzzzz	zzzyyzzzyy 	xx zzzyyxyy日	zzzyy', 'delta lambda lambda kappa kappa epsilon eta theta kappa kappa eta lambda zeta lambda delta epsilon gamma gamma eta beta iota epsilon eta theta gamma kappa kappa iota kappa zeta mu alpha delta mu gamma gamma gamma theta zeta kappa lambda mu lambda gam'])
let g:r = []
normal! gg0
call cursor(1, 90)
call add(g:r, Where())
call cursor(1, 81)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(3, 150)
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\ \ 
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['djfaa', 'delta delta gamma la'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 200)
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=↪\ 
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' 日 日日zzzzzz	 x yy日xx zzzxxzzz日xxyy	yyx	日	 日zzz日xzzzzzzyy		yyzzzx	日x 日日 yy日日	zzzyy xyy 	 x '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! w
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
silent! normal! 30l
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\ \ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['jfffbgfjdeeggeijiigjddbcicgjiihajfjjdhcfdgggaiggacejcdhhjjdeaibeaggedfaejgcigha', 'fchjfiehfijcfgfadeeicbdegidfhccccdjgdhfgjfgcahdbbjcbbaefeehaggjagibhbbidhbccihbbi'])
vsplit
vertical resize 61
let g:r = []
normal! gg0
silent! normal! 3gk
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' 		zzz 	日zzz日x日日日日	xxxx日x  zzz日 	日日zzzx	xyy 	 	zzzyy日yy日 日x	x		 yyxzzzzzzzzz	日	zzz日 x  zzz日 yyyy日日日	x	zzz日x	xzzzyyx		日	日xxzzzzzz日 yy  zzzxyy日zzz	zzzyy	 	yyzzzx日xxxxx	x日日 日xyyyy	日	zzz 		x日zzzzzzyy	yy	 x	yy x	日  x		yy		zzzyyyyzzzyy		xyyyy  日	x			   日x x	yyyy  日zzz日yyzzz日	 yy  xxzzz		xyyxxxyyxzzzxyy x日yyxzzz	日zzz	zzzxx		zzzxzzzzzzyyyyxyy  x日yyx  yyyy	日zzzzzz日	x yy日		zzzyy	x	yyyyxxzzz  zzzx	yyx日	x  	日'])
let g:r = []
normal! gg0
call cursor(1, 79)
call add(g:r, Where())
call cursor(1, 90)
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
call cursor(1, 150)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gidjfhfcgaabahijhcfe', 'ajabg'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(2, 500)
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma', 'edijd', 'xzzzx'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call cursor(2, 40)
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
call cursor(1, 300)
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
call cursor(2, 82)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=->
set nowrap
set sbr=x | setlocal sbr=+++
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['eebdfbcebdabidhhigghfcdfiffjhggcghaffbcgidghebhbjjfbfbbcghfbgaafidfbfbafibjjeghfdfajdihbbhbjjdfdiadiiahdfgfecieddgfcfdjgciadcebfcdddhihdeghedjddjbdcffaigjfbidcachcajbjcceiiejgfgebhcjebajaijeaicfbagaffhjdfjddjfgaigebjjjefjffebefhcbbgdhahejbacdhhjicgcahjdaeifhjbaehaifcafhebchbbfaccihceiiicbfiiijehjcgabhdihbecjiiabjcgjcaciefaghegbjhbeeeigfhieaiabibaabhdjbaafchieejiajghajeagacdhfedgffgeaiigbaiceeijebj'])
vsplit
vertical resize 61
let g:r = []
normal! gg0
silent! normal! 60l
call add(g:r, Where())
call cursor(1, 500)
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=->
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x zzzyy	日zzz   xzzzyyx 日	日	zzz		 zzzzzzzzzxx	日 日日	xxx日xzzz x yyxyyzzzyy	zzz	yyyyzzz 日zzz日	'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 79)
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ab
set rnu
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta		gamma	alpha	gamma delta gamma		gamma	beta	gamma alpha	beta		delta	delta delta ', 'lambda zeta gamma la', 'alpha delta	delta gamma beta		gamma		beta alpha beta	beta	delta	alpha		gamma	beta	'])
vsplit
vertical resize 61
let g:r = []
normal! gg0
silent! normal! 4gj
call add(g:r, Where())
call cursor(1, 500)
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
call cursor(3, 90)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=->
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma beta	delta	delta alpha	gamma	alpha	gamma		delta gamma delta	delta delta	gamma '])
let g:r = []
normal! gg0
silent! normal! 100l
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
silent! normal! 0
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bc本bcéaé日bcbcbc語😀語é本😀bc本ébc日bcbc本語日語bc😀😀😀😀aé😀本日本aé😀bcbc本é語本本語本😀本bc日日😀😀日bc日語😀😀日bca本aaa😀😀é語語éabc本éa日本😀日é日ébcaé語語語日a😀😀😀語語😀日'])
let g:r = []
normal! gg0
silent! normal! 100l
call add(g:r, Where())
call cursor(1, 500)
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['mu eta iota kappa kappa zeta kappa kappa alpha theta theta alpha theta epsilon delta gamma beta eta alpha beta lambda de'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 150)
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=->
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['kappa epsilon iota gamma delta epsilon theta kappa theta iota zeta beta kappa mu lambda zeta iota beta mu kappa delta kappa eta gamma kappa eta zeta beta gamma eta gamma theta theta alpha zeta lambda beta alpha lambda eta theta delta eta iota eta gamma eta kappa lambda zeta kappa zeta lambda theta beta epsilon mu theta iota epsilon beta lambda beta alpha eta epsilon delta lambda delta delta zeta t'])
let g:r = []
normal! gg0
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
set sbr=NONE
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['eta beta iota zeta iota gamma eta mu kappa delta zeta zeta kappa iota mu iota lambda lambda epsilon epsilon kappa kappa '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 500)
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
call cursor(1, 81)
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta	gamma	alpha		alpha delta	beta	gamma	alpha	beta	gamma		alpha		alpha	beta	alpha	alpha	'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! w
call add(g:r, Where())
call cursor(1, 200)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=…
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日yy日yy yyzzz zzz	日zzz 日zzzzzzx zzz	yyx	zzzxzzz日日 yy	zzz日 	yyzzz	yyyyzzzzzz日xzzz日', 'kappa kappa gamma lambda mu kappa iota delta delta epsilon beta delta mu kappa epsilon epsilon zeta delta eta alpha delt', 'agbiiahffbedcegbighbehfghjaffcibeajafebgidfeabjbchjajbieidhbedegdbchgjagfibgjjjegchefbieaf'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! gM
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
call cursor(3, 100)
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\|
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dbjdd', '	x yy', 'beta	alpha		gamma	beta	alpha delta delta gamma	alpha	beta		delta beta	gamma	gamma '])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(2, 150)
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
call cursor(2, 90)
call add(g:r, Where())
silent! normal! 30l
call add(g:r, Where())
silent! normal! gg0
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ehihi', 'alpha	delta	gamma	alpha		gamma	delta	delta	beta	beta		delta beta		delta	beta	beta	', 'gamma	beta gamma		alpha	gamma gamma	beta	beta	gamma alpha		gamma		delta	alpha	delta gamma	'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! G
call add(g:r, Where())
call cursor(1, 82)
call add(g:r, Where())
call cursor(3, 2)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ab
set rnu
set cpo+=n
set ts=16
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['theta', 'hjdhb', 'ebjfa'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call cursor(1, 500)
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
call cursor(2, 200)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ab
set sbr=x | setlocal sbr=
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['lambda kappa mu eta zeta theta zeta eta delta delta kappa eta delta zeta zeta eps'])
vsplit
vertical resize 61
let g:r = []
normal! gg0
silent! normal! g0
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=…
set sbr=>> | setlocal sbr=+++
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['hbefjccbffghbgffdaha'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
silent! normal! gk
call add(g:r, Where())
call cursor(1, 150)
call add(g:r, Where())
call cursor(1, 200)
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
call cursor(1, 200)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\ \ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['lambd', ' 日日日xx zzz yy 		日yy日'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call cursor(1, 100)
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aabjhcggibccihcigchgjedjbhjfacaagdejjdjicjicfaeaeihjcbaeidgfhcgbcdajdhfificiecjaea', 'beta		gamma		gamma	beta	', '語é😀a語😀日a日本日語😀日語本本日aééé本😀日😀😀語aé😀é日語😀bca語a日a語日日bc本日bcabcbcbcbcéa語😀本😀é本abc本a😀日日日本本aaaaé本日日😀語語'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! 4gj
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(3, 100)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(1, 150)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aiaedhjdbajhhaccbfhe', '本語bc語aa😀語本ébc😀本aaééé語日本日語日日日日😀aéé😀abc本語日日本語a日é😀éé😀😀語😀a日語😀😀😀😀a日a日本é本bc😀日本a本本日本語bc'])
let g:r = []
normal! gg0
call cursor(2, 81)
call add(g:r, Where())
call cursor(2, 150)
call add(g:r, Where())
call cursor(1, 90)
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
silent! normal! gg0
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bc語語bc日abc😀日aaa😀語本日日😀本語a日abc語本語bca本ébca😀本éé語日bcé語日語éééé日😀é😀😀aa😀語語😀日😀bc😀日語é語日語aéé'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! gj
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	yy	xxxyyzzzyy日yy 日日	zzz 		xxx	xzzzzzz日xyyxxx日x日x	yyzzzx	日日 日	 zzzzzz日	 日zzzx日yyzzz 	zzz xzzz	日yy 日	yyzzzyyx	  yyxxyyzzz', 'beta alpha mu epsilo', 'cajhgcihbhaeccfhieeghbijabdjgdaejebgiicdfgfiejbcddbcfcjhhgjcjffgedchecjbifiajecjaidbecgfiadgdihbeiiebaebdghjhdeabcjifhbiaacffeheegjieciegbhcgaghehhchicigifgbjhcacaebgfcchgfagagbgejchbdejabidhbhghiahfjcchhjafjdjcbfbehidfaegcabhibgbficbdbgagjbfggcacfdi'])
let g:r = []
normal! gg0
silent! normal! 4gj
call add(g:r, Where())
silent! normal! 0
call add(g:r, Where())
call cursor(1, 150)
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
call cursor(2, 500)
call add(g:r, Where())
call cursor(1, 90)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\|
set sbr=x | setlocal sbr=NONE
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta epsilon alpha zeta eta delta theta iota zeta alpha delta delta epsilon kap'])
let g:r = []
normal! gg0
call cursor(1, 300)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
silent! normal! gg0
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['lambd', 'ijidffaejbbbcddaaijb', 'aajhafhcgdedigeadicc'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! g^
call add(g:r, Where())
call cursor(3, 90)
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ab
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	xzzz日日日yyxx		yyyy	yy		zzzzzzzzz日	日		  zzzyy	日zzzxxzzz日日日 	zzzyyyyzzz日			日x		日zzzx	 zzzzzz  yyyyyy  日xzzz	日日yy	 yy 日		yyzzz日yyzzzzzz yyyyyy日zzzyy日		 zzzyy yyxzzzzzzx日zzz日'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! 60l
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
call cursor(1, 300)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ab
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日yyzzz', 'hajhgjhdfggfiebhhacf', 'gbdccadbjggciefafaicdgiegcjebdbciadebcffjijebgicjgfffcdhbaijiiegbbgfhhdadbfadic'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 79)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\ \ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' 日	 	', '語本bc本', 'ecgaf'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call cursor(3, 100)
call add(g:r, Where())
call cursor(1, 82)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['hjjgaicabhghdbgjbfgedcefchbefaibeccffddgahdfiigefjiccgheggdajiadfgiehfjgdggadafgjfjahhbbhjccbbdjbbeiddjccbbifhieahjjffjdgdbifgfhjciihbihhfdagegjcajafaajhdjebedgbjgahgdhhg'])
let g:r = []
normal! gg0
call cursor(1, 200)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ab
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta		alpha	gamma		beta	gamma alpha	delta	delta alpha	gamma	alpha		alpha delta	delta	', 'beta beta		gamma	beta		beta	beta beta		alpha beta	gamma beta gamma	beta delta		delta		'])
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=+
set cpo+=n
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta	gamma		alpha	beta		', 'gaijjjgghichcfjcjbgdbeiacebaejfcadgffecefefgfdadbgfgbchcbdgghbbcaeifgbjhhdiaifdhcg', 'alpha	alpha beta	alpha	alpha alpha		alpha	beta	beta	alpha gamma	delta	delta	gamma	delta	delta		'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 200)
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
silent! normal! gg
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\ \ 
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['icfbibhcgjbihbfdcgijgcjgieecdbhddbcgedicicffieefjeiajcdfaaffcgagbfehcaccbdbjjcedj'])
let g:r = []
normal! gg0
call cursor(1, 500)
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
call cursor(1, 150)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=…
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['mu ep'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 200)
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ab
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ajibaidhjagjijgfigcficgfebijgbfbcgjdhheibbcjigigjehjeahifgidhdegbjigghfbgijhfjcb', 'alpha	delta	delta	delta		beta	alpha		beta	alpha gamma	delta		alpha alpha beta		delta	delta	beta	gamma	beta beta	delta		beta	gamma		alpha	alpha	gamma		delta	delta	delta alpha		beta		alpha	gamma		beta	beta beta	delta	beta delta		delta gamma delta	beta	'])
let g:r = []
normal! gg0
silent! normal! b
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['hgbegjeaccgfgdiigacecbjbgfhhcgebebbcdhdaciddcdegijgjigchedeeeeiieibiegfhjddbhjbbc', 'ddebiiihdiieidddgabhdjaccdidcbjfhacacebcjffabebcjjfhiecafcfgbddideefghijahbffej', 'dfjahbachdgdfigidgiehdfeehhgjeidjbgaihdgggeafibgbhghegadceibjhcffbeciaeejicfjgfjaf'])
let g:r = []
normal! gg0
call cursor(2, 90)
call add(g:r, Where())
call cursor(1, 500)
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
call cursor(3, 40)
call add(g:r, Where())
call cursor(1, 81)
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=NONE
set sbr=>> | setlocal sbr=NONE
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['yy日	日zzz  日	日	xyy日日 zzzzzzyyyy 日zzz	日zzz				日	zzzzzzxzzz	日yy yyx日x 日yy yy	 日zzz 日	zzzxzzz  	xx	zzz 	xx x日日x		 日x日zzzx	 yy', ' 		 	yyzzz yy zzzyy 日xxxx日	 zzz日日日yy	yy	yy 日日yy日yy 日日	xx	日x日zzz	xx 	xzzzzzzzzz yyxyy	xzzz日zzz yy日  日 	 yyzzz	zzzxyy 日x	 日日yy日yy日xx	 日		 xzzzyyx	yyyy日x	yyzzz  	yyyy日日日zzzx'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 80)
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
call cursor(1, 82)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['iota theta beta lambda alpha delta mu alpha epsilon epsilon iota alpha theta ep', '	yyyyxxxzzz	 zzzzzzyyx  		xxyyyyyy yyx 	zzzyy日日日yyx		xzzzzzz  x  zzzx	x日 zzzxyyyyxyy日	 日x日', 'delta alpha iota lambda eta theta alpha kappa gamma lambda kappa epsilon theta alp'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! g$
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=->
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta alpha	alpha		gamma	delta	gamma		alpha	gamma beta	delta	beta		alpha beta	gamma	', 'heiidjgcjjdbcciaihhaicgjhachhbafidfehhdhbhefiiiadjciaibhabffdjichbidifhjjajbgbefdcdegdiied'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(2, 200)
call add(g:r, Where())
silent! normal! 30l
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['epsilon epsilon eta ', 'gamma		'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
silent! normal! g^
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 81)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\ \ 
set cpo+=n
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	zzz			 日zzz	xzzz 	zzz	日	zzzyyyyx	日日zzz 日x日 日yyzzz	 yy日	zzz日日yy	yy yyzzz yy日	zzzyyzzzx zzzx xyy zzzzzzx	yy	日yy	zzz日日 	日日日zzz日	 日	yyyy日 yy	x yyyy 	zzzzzzxzzz	zzz yy  zzz	   	xyy日 xyyyyyyx 日zzzzzzxyy	yyyy	yyzzz	日 日xyy日 	yyzzzzzzzzz	日			x日zzzx日	yy	x	 zzz'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! 30l
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
call cursor(1, 300)
call add(g:r, Where())
call cursor(1, 300)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=…
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['kappa theta delta alpha theta gamma zeta gamma zeta kappa beta epsilon alpha alp', 'delta alpha	delta	gamma	gamma alpha	beta		delta	alpha	delta		beta alpha		gamma delta		', '本é日😀😀bcé日bc本ébcaabc日'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(3, 80)
call add(g:r, Where())
call cursor(3, 79)
call add(g:r, Where())
call cursor(3, 40)
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
call cursor(1, 500)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=->
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gjjhf', 'ebcagedfcacfccfcfdaicffcgdbgaadibhjfjcbjahecgiechbeifahjeaddafdgcdjgfaafheaddbhehdjchggefc'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 40)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha		delta	gamma	alpha		gamma	gamma		delta	alpha	delta	beta	gamma		gamma	beta		', 'bafcggaacgccaifbcjfajjgbeefaidajageigbhdaebcihdbbihfcabhdfgdfheebadhgecdbcadjibdi', 'gamma	delta	gamma	beta	beta	beta	gamma		alpha		gamma		gamma	alpha	beta gamma delta	'])
vsplit
vertical resize 61
let g:r = []
normal! gg0
silent! normal! gM
call add(g:r, Where())
call cursor(1, 300)
call add(g:r, Where())
call cursor(3, 90)
call add(g:r, Where())
call cursor(2, 150)
call add(g:r, Where())
call cursor(2, 500)
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\|
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma	gamma		delta		beta		delta	beta	gamma	beta	alpha		gamma	beta	delta	beta		delta	'])
vsplit
vertical resize 61
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
call cursor(1, 200)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
silent! normal! 30l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=…
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bicjhhcedagajcacejcijcechdbgedgccdgicbfdadejheaiiidejjecchaahfbggiffddabcjdgafhddd', 'epsilon beta gamma delta kappa lambda eta eta lambda theta beta iota mu gamma kappa beta i', 'beta kappa alpha theta lambda alpha epsilon kappa alpha zeta theta eta lambda mu delta epsilon iota beta lambda lambda iota theta beta mu mu alpha kappa lambda mu lambda gamma lambda delta gamma epsilon beta beta iota zeta zeta lambda beta lambda iot'])
let g:r = []
normal! gg0
silent! normal! gj
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
call cursor(1, 150)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\|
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' 日 zzz', 'cahjf', 'theta'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! gg
call add(g:r, Where())
call cursor(3, 82)
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['deedjfbhjfijeeghceadfjciiccebccidiaigfgcdjciejaihighbdidgdgfihijcdcdcggfjdbefgc', 'zzzyyx	yy	日	 yy日 日日yy', 'alpha		beta	gamma		alpha	gamma	delta alpha	delta	gamma	gamma		gamma	gamma	alpha	gamma	'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! g$
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
call cursor(2, 79)
call add(g:r, Where())
silent! normal! 0
call add(g:r, Where())
silent! normal! gg0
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta	', ' 	yyzzz', 'alpha	'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
silent! normal! 3gk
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bca本bc', 'gamma ', '語bc日本'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call cursor(3, 100)
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
call cursor(1, 82)
call add(g:r, Where())
call cursor(1, 200)
call add(g:r, Where())
call cursor(2, 79)
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日日	xyy 	日  日zzzx		yy', 'delta alpha delta	delta		'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 81)
call add(g:r, Where())
silent! normal! 0
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
call cursor(1, 300)
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=->
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['feheddcijjicbihfifdjeifjfijfieciciabhhbbibghdecbagicgajegbghjfegidehchhbabjgidbfji', 'ahjjaaajfggfifjccjihhfiafiibjiajhfijfcggajdcjjfbfcihhabdbijgcfbfbajjdcbcjjhjdechd'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 82)
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma		', '	日yy	', 'beta	delta		gamma beta '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! k
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
call cursor(2, 80)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['jajed', '😀本語a😀😀😀日本日本a語日bc本日語本本é😀😀語a語本日bc日本a日aé語本本ébcé本é本aaabc😀ébc日語本ééé😀日語語é日語é本日a本本語本😀日é', 'cibbceebdjedcbeecjaebbdfdgegajhcegjiheadadhgdbjcbecfhabcaaeijjfhhghjeejaehjfeicafdfagfdihj'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(2, 40)
call add(g:r, Where())
call cursor(3, 81)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>\ 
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha delta	delta	delta		'])
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
call cursor(1, 500)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta	alpha	delta	beta	alpha		alpha	beta		alpha	beta	gamma		gamma delta		alpha	alpha	gamma	alpha	gamma	alpha beta gamma	delta delta	beta delta	gamma		beta		delta gamma beta	gamma	alpha		alpha		alpha gamma		alpha	delta	beta beta		alpha		delta	gamma	beta	delta beta beta	alpha		alpha alpha	beta	delta	beta	beta		beta alpha	alpha	delta	gamma beta	gamma		delta alpha	delta	alpha delta	delta gamma gamma beta	'])
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 150)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\ \ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x日yyx', 'a本a語語'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! $
call add(g:r, Where())
call cursor(2, 82)
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
silent! normal! 30l
call add(g:r, Where())
call cursor(2, 500)
call add(g:r, Where())
call cursor(2, 200)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['afdbdhbejaegjjebijiafifeiififdbidbjbejdafchcefjdachjeifafidafagbiffgebifjhdacgf', '	日 x	 x	 zzzxx	xyy 日zzzzzzxx 日zzz 日 	 yy  	zzz	 yy日	日	日	 zzzx日zzz	xx	zzz日zzzyy日yy'])
let g:r = []
normal! gg0
call cursor(1, 82)
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
call cursor(1, 82)
call add(g:r, Where())
silent! normal! 0
call add(g:r, Where())
call cursor(2, 82)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['kappa'])
let g:r = []
normal! gg0
call cursor(1, 90)
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
call cursor(1, 500)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
set sbr=>> | setlocal sbr=NONE
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zzz日日'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! $
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['		yyx	日x日	x日yy  日 yyzzzyyyyzzzyyyy zzz 	xyy	日	 zzz	yyzzz		zzzzzz  zzzzzzx	x	 yyx', 'yy	yy日yyxyyyyxxyy日zzz日 日yyzzz	 zzz日x日	 日	zzzxxyy日zzzzzzxxzzzx日zzzx 日日xzzzzzz日yyxzzz', 'alpha		beta	alpha	delta	gamma	delta	gamma alpha	delta	beta	alpha	beta	beta gamma	delta	delta	gamma	delta		gamma alpha		alpha	gamma delta		gamma	delta	alpha	delta	delta		gamma alpha beta		gamma		beta	beta	delta		beta		delta	beta	delta	alpha		gamma	beta '])
let g:r = []
normal! gg0
silent! normal! $
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\ \ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['edfcd', 'éé日日語bcé😀é日語é日bc😀bc本a本日é本a日a本日語ééabca本語語a日本😀ébcébcébc日é本本bc日😀😀本語日bcaéa😀a本本bc語日aébc'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 300)
call add(g:r, Where())
silent! normal! 0
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['yyxyyyy  	yy	 zzz 日yy	xyyx日 zzzyy  	zzz	 日	 		 zzz  x	   yy yyzzzxzzzzzzx日xzzzyyxx', 'iebicbfedceaajedhgfcfibgcefieggaaehbjejfdbdabfdcfgagijfgdjeachhhigjeahggcgabjdddfihefcgajf', '😀éa😀éa😀😀a😀aabcé語é😀é語語本é😀bc本本本日語本abcé日日abcaé日本語日本本本語bc日本éa😀本本a😀é語ébc本本a😀日本本語本日😀日😀aé'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(2, 150)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\ \ 
set nu
set cpo+=n
set sbr=>> | setlocal sbr=
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['egbgffcgedbbigdddihdjidgdgfhbhfihbdcfdbbcbfhjijecdbdagcidciiaheegaadbefjifiicdaag', 'mu theta iota eta gamma theta beta eta kappa eta beta mu eta alpha mu zeta theta g', '本😀語語😀'])
let g:r = []
normal! gg0
call cursor(2, 81)
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma epsilon epsilon delta eta mu alpha theta lambda lambda lambda alpha theta epsilon delta zeta alpha delta lambda al', 'bc日bc語aé😀本é😀bc日😀aé日語本日語bc日ééa😀😀語a語語bc語本é本a😀本語日ébc語bc語😀bc語本😀aéa😀a本語😀語😀éé本本é本a語😀é語bcé語本😀é日😀é', 'bc語本bc本語😀é日本😀語語a本語語😀a語a😀日😀a日bc😀日語éébcéé😀😀😀a語😀語本日bcé本語bc本本a語語日bc😀é日é😀é日日😀bcé😀語abc'])
let g:r = []
normal! gg0
silent! normal! gj
call add(g:r, Where())
call cursor(2, 300)
call add(g:r, Where())
call cursor(2, 500)
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
call cursor(2, 82)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['hjeje', '本語bcbc', 'epsil'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call cursor(1, 90)
call add(g:r, Where())
call cursor(3, 150)
call add(g:r, Where())
call cursor(3, 40)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['語日é😀éé語本bcé語語éabcbc日日本é日é😀a😀😀bc😀😀本本語語bca日本😀bcbcé😀😀a😀日😀a日ébc語éé本日語😀😀bc本bc本bc本本abc😀bc', 'zzz	yy	 xx日xzzz 	yyzzz日yyxzzz  x xx日日x日xyyzzz  yy日yy日zzzyyyyzzz日日yy日	日yyyy	x yyyy'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 40)
call add(g:r, Where())
call cursor(2, 300)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\|
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  	zzz日xyyyy日	zzz日yyzzzyyx日yy	x 日 	 日日日yyx日		日 zzz日x yy  	yy日   	日xzzz	日x日 日x	zzz', 'delta	delta		delta		alpha	gamma delta gamma	beta alpha	gamma		delta	alpha delta		delta	', 'alpha lambda mu kappa zeta epsilon lambda gamma eta mu theta kappa lambda mu mu ze'])
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
call cursor(1, 200)
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=->
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gfdca'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call cursor(1, 150)
call add(g:r, Where())
call cursor(1, 90)
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['egjhd', 'beta	delta delta		gamma		delta		beta	gamma	gamma		delta	beta		delta		alpha gamma	beta		', 'iggjhjcjicbeicgjhegigcabaaeicfahiedebagfhjahbabcecdgjggadhifcfcddhechaffgaicihfb'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(3, 79)
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
call cursor(2, 300)
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
call cursor(1, 500)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日	 日xzzzzzzzzz日zzzx	'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 150)
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=+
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['jhhjjbgfaabdeabbegfhfgajeehifihbidhafcheegbjgjfjicdihbcgiagacdcfdeifeeigebbaada'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 82)
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
call cursor(1, 500)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\|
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta	', 'dafgc'])
vsplit
vertical resize 61
let g:r = []
normal! gg0
silent! normal! gg
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
call cursor(2, 81)
call add(g:r, Where())
call cursor(2, 79)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=->
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['hhhacacbficjgdegdcjejgechgdfadccjijihfceacfdgghdiacgcdbhaffcfaebghedhcheefibabff', 'yyzzz  日yyzzzx日日日xx日yyyyx 	日yyyy	zzz		xx  	日yy	yyzzz xyy 	 x 	xyy		xxx日yy		zzz  x', 'alpha		alpha	beta	gamma delta		delta	gamma	beta delta		alpha		alpha		delta		gamma	'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! 3gk
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
call cursor(3, 200)
call add(g:r, Where())
call cursor(2, 500)
call add(g:r, Where())
silent! normal! gg0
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['語ééa語😀éaé日a😀日é語日éébcaaaa😀bcabca本本😀éé😀本😀a😀日語é日本本a本日bcé日本😀ééabcbcé日本本本aé😀語😀abc😀本本', 'cfdhbfbfjeiacjahafcb'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 200)
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\ \ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bjbghgjecijieihafdga'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
silent! normal! ge
call add(g:r, Where())
call cursor(1, 300)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=NONE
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['fbjgbibdggdaejddcdfefhjiiacjheebadgjehjabdcabeejjjjbdgfhjcdcjefiafbaiaghheahfdcaeffcdfaabbahbdjehbecjbfgchgcbhdicahfeddbdcebiccdgbhjacebaagiifiiafghihbghiadcgfbdfibbjebjcgifacbbcfabbfhdageieijaaeajchjhajgiehcaiiddaiehcbichehjahcabcjfhihddegbhcdffebddeccdhheabacagcadaffbifgjjaiiddgiihcfgiabchgdbhbdafbbbajgigceageijchecefehgiaajfcafghhiccicacabaecibbffhebahbagfjchbchcfhhjahicjjaaddgjdhfehgadggigacge'])
let g:r = []
normal! gg0
silent! normal! j
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
call cursor(1, 90)
call add(g:r, Where())
silent! normal! 30l
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
set ts=16
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x	yyyyyy日zzzzzzyy日日	xx	日	yy	日 	yy日	yyyyzzzyyzzz xx yy日日	 yyx日	  日	日日yyyy 日 zzzzzz ', 'beta	beta		delta	alpha		'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
call cursor(2, 500)
call add(g:r, Where())
call cursor(2, 500)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	日zzz		zzzxyyxzzz 日 日 zzzx日xyyx yyxyyyy xyyyyzzzyy yy日 日x	xyy	yy	 zzzzzzzzz日yy日', 'eta beta alpha delta'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! gM
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
call cursor(1, 200)
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
call cursor(2, 500)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zzzx日yyxyy	zzzxzzz		日zzz 日日日	yyzzz 日 x  	zzzyy		xx日zzzzzz日yy	x日 xzzz  	x		 	 	yyxzzz', '	  	 '])
vsplit
vertical resize 61
let g:r = []
normal! gg0
call cursor(1, 80)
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
set sbr=…
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日	yyxxyyzzz yyyy日		日'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
silent! normal! 3gk
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma	delta	gamma	alpha	beta	gamma		beta	alpha	delta		alpha		gamma	delta beta gamma	beta delta delta gamma	alpha beta	gamma	', 'gamma gamma beta		delta		alpha	delta	alpha beta		beta beta		alpha	alpha	alpha	delta beta	gamma ', '語日😀日本bcaabc😀語日本日本本日😀'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 80)
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
call cursor(1, 150)
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=↪\ 
set cpo+=n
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta kappa mu beta beta theta zeta delta beta delta delta beta gamma theta delta'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! e
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=NONE
set cpo+=n
set sbr=>> | setlocal sbr=+++
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['eagiihecichafeigbejidhjajgdgaacaeabijfgccajidciggfadaafdfgefifcdjcchcdgfebijjfcj', 'delta	alpha	alpha	delta delta alpha	gamma beta	alpha	beta		delta	alpha	gamma		beta	'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! $
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ab
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gebga', '語日éé語bc本😀bcbcbca語本😀😀aé語本a日😀語😀abcbc😀本本語bcbc本ébcé本本語😀é語日é日本a日語a😀語日a日bc日語日本日é😀日日日😀語é本', 'cieafffhggiabgaihijebfjjghfabfajaejiijjajjdhiiejbhfiaaccfbfgcaeaajabedcagdgbjid'])
vsplit
vertical resize 61
let g:r = []
normal! gg0
call cursor(3, 300)
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=↪\ 
set nu
set sbr=>> | setlocal sbr=+++
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha delta lambda lambda eta delta beta kappa theta lambda kappa kappa lambda iota lambda lambda eta gamma beta iota delta epsilon gamma gamma iota epsilon gamma beta mu iota zeta beta beta gamma eta delta iota lambda eta iota delta eta zeta mu iota theta theta mu zeta gamma epsilon beta zeta eta kappa epsilon gamma eta kappa theta delta kappa alpha kappa epsilon kappa kappa zeta epsilon mu kappa'])
vsplit
vertical resize 61
let g:r = []
normal! gg0
silent! normal! b
call add(g:r, Where())
call cursor(1, 81)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dghea', 'aibhh'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta lambda alpha gamma kappa iota iota iota delta theta delta theta lambda kappa', 'alpha lambda theta epsilon delta theta zeta gamma kappa lambda epsilon delta ga'])
vsplit
vertical resize 61
let g:r = []
normal! gg0
call cursor(2, 40)
call add(g:r, Where())
call cursor(1, 500)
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['本語本bcbc日本本😀本aéé😀ébcébc語日語bcbcbc日bc本bc😀bcé😀😀本aabc日ébcbcbc語ébcbcbc語😀語abc語本語日😀本é日語é語本'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! j
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=NONE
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma	delta gamma beta	gamma	beta		alpha		gamma	beta		gamma	delta		delta	delta	', 'bc日日本😀bc日語bc語😀aa日本語a語aé日😀語語aé😀a語bc日bcaaaa日a語é日語ébc日日bcé😀😀bc語😀日日😀語本語é本本bc日語語😀本語aé'])
let g:r = []
normal! gg0
silent! normal! gm
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
call cursor(2, 80)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\ \ 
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['jgjeh'])
let g:r = []
normal! gg0
silent! normal! gM
call add(g:r, Where())
call cursor(1, 150)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta		beta gamma	beta	beta gamma gamma beta	delta beta gamma	gamma beta		alpha	', 'ggjbhfefgjiafghccjdiefidihdgicaiihbbfacjifhgjbhbgagcdgijjddajgebdecfcgcgdchhcig'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! G
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(1, 300)
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['adehjaageidjgcajafdcaecedbccegdfjiedcfaabgjihhdieccggbffbhcdhidacdheeddjfhcifjjidb'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 79)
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
set nowrap
set sbr=x | setlocal sbr=+++
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日zzz日x日x		yy	x	zzzx日日x日日yyxzzz  yy日zzz日日 	zzz	 yyyy 	日日zzzzzzyy	x日x 日日xyy	日x	zzzx 	日x zzz yyxxzzz  日 日zzzx日xxzzzyyzzz日zzzzzz日	zzzzzz 日yy 	 	x	yyxx	yyyyxxzzzzzz yy	yy	x yy'])
let g:r = []
normal! gg0
call cursor(1, 79)
call add(g:r, Where())
call cursor(1, 90)
call add(g:r, Where())
call cursor(1, 200)
call add(g:r, Where())
silent! normal! 0
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gagjbiccbijjbefbabidahbiibfaieiejaijihecfigheicidhibjeecchabbfgehjbheaabgebcaijjg', 'djaddgeebeajaafccbebaiagbcbjhcfeieaahbdicbeafadhcbbejagafdebjegbgbghajjbhchdhegcjeibcbcjfdhbdjjahajdifdhffjbcbabeccaabjhagjfcddaccecfhicdaajafbcjbeicbeehhigeeegffggffchadddfhdjjibcajgffibiafeeafbbfcgaebbahdjbchhdhggjfjjcjfebgjdchdjffedjhafaggegdjcjjd'])
let g:r = []
normal! gg0
call cursor(1, 40)
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
call cursor(1, 500)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\ \ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbjhcgaedbeffdeceaeaecbhbhhjjhjcajecijbejdbfeigbeaagfhcccacacjfhbjbiagjijhjcegji', 'alpha alpha gamma beta		gamma	gamma	delta delta		delta delta		delta beta	gamma		alpha delta		beta	alpha	alpha	gamma		beta	gamma	alpha	delta		delta	delta	alpha	delta		beta	', 'bc😀é語本本語日a語a😀a本語a語bcbcbcé😀é本語語語本😀日bca本語é日語a語本語bc語a日éa😀語日語a本日本bcéa😀😀aaa本日😀é日😀語bc😀'])
let g:r = []
normal! gg0
silent! normal! k
call add(g:r, Where())
call cursor(3, 100)
call add(g:r, Where())
call cursor(3, 500)
call add(g:r, Where())
call cursor(3, 2)
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
call cursor(2, 100)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\|
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['yy日 	', 'beta alpha	alpha	gamma gamma	delta	delta		gamma	gamma	gamma		beta gamma alpha gamma	alpha alpha		gamma	beta		alpha	delta	alpha beta	gamma		alpha	beta		beta		beta	gamma	beta	beta	beta gamma		gamma	gamma alpha	delta beta delta alpha		alpha alpha	alpha	'])
vsplit
vertical resize 61
let g:r = []
normal! gg0
silent! normal! b
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['yyyyyyx日 zzz	x	yy	 yy', 'hhdagaabfggfifbedhdc'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(2, 100)
call add(g:r, Where())
call cursor(2, 150)
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=+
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ghcbhfgaccgjgddajihhcibfbdeggdiabfefbdiddfiedfghhjgiejgeffhibgjhedjbbaidcbdedegecaigaeibiaeiaabefghgdgidbicdeaefjiabdgfbebiiidgfgbcbfgifaejecgijdehbfbidibecbiiehfjgffhfibebcagjgbgabhidbahbgbcadbgejcfffahbibhabgghaabgfdcbehcciafjhdhbagdfejibjihbccecjd'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
call cursor(1, 90)
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
call cursor(1, 200)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\ \ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['本a語😀本本本本本bcbc本日é本日aééé日é😀😀aé日bc日bcé本a語本本ébc日本😀😀ébca日語bcbcbc本a語éé本bcé本bcbc本日😀😀😀bc本'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! gj
call add(g:r, Where())
call cursor(1, 81)
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
call cursor(1, 500)
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	 yy日yyyyyy yy日 yy日zzzxyyyyx 日x	zzzzzz zzz 日日日xyyyy日	日日日zzzx日日日	x	xx	 日xx 	 	x zzz	日日	zzzyyzzz	日yy日	 yy zzz日日zzz日zzzzzzzzz日 zzz日日yy	yy  yy日yyxyyyyyy日xyyx日 x xzzzx	 x日日xyy zzz日	 日x zzzx日	x日yy  zzz日x 日日x yy	日zzzx zzz 	 日xx	日zzzyyyyzzz yyzzz		日yy  xxxzzz', 'a😀😀a日éé日日語本😀本é語bca😀abcbcé😀語😀a😀本bc本😀本bc語日éé語日語éa😀a本語ébcé本bc😀bc日日é😀語bc語語本é語本bc日語😀bc😀本日😀é本bc語bcaa日😀a本éé本😀語本語😀a語a本éé語ééabcbcbc日é😀日語😀bcéé😀😀日本語bc日é日本語é本日bc日bcé本😀a😀本本語日é語a本bc語本bc本本éa😀é日語😀本bc語本a本ébc日語日aa😀😀日日é本éé本a日日日é😀a😀本ébcabc😀bc😀語aa日aa語bc日ébc本abc本本語本a日日bc日本😀日aaé日é語éa😀本bcé😀bcéabcbca日日語é😀a本a本😀bcbc語bc本éa本日a😀bc本bc本日日ébcbcaéé本bc本日bc日日é語a本😀ébcébcbc日abc日abcbc😀bc本aabca本a日語é😀日a😀本😀語a語日本語éa日bcééa😀bc語aa本本bcbcé本bc語😀'])
let g:r = []
normal! gg0
silent! normal! 3gk
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ab
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['hhaeehhgbibagdjdafejcefjeadfhhjbggeiifcbdjeagehbebjjgifchjdibfajbefibgaegjjfidh', 'gadjbehgjgaibeiaihefihdicigcgdcgagcaafifdgijhejgfhbhdccdfagiafdgjadigcafbifecbebfheidddjga', '  日	yy日x zzzx	日yy 日  x日日 zzzx 日			 	日zzzx	zzz日yy zzz日日zzz 		x yy日 zzzxyyzzzzzzx'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! gg
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
silent! normal! 4gj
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
set sbr=NONE
set sbr=>> | setlocal sbr=NONE
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日zzz	  	日	yyzzzyy	yy'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=↪\ 
set cpo+=n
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ifeicfegagdegcfgjajigecgcdfjagcddffeeaibbcfeifcbihafedhegjdibagjaifdiicgbaebbidhca'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! $
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
set ts=16
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zzzzzz日yy	x 	xyy yy    	日x		 日zzz日 zzz yyx日	日 	xzzz  日 xyy	日 yy		 	 日zzz		x日zzz	 x'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! k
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
set sbr=↪\ 
set nu
set nowrap
set ts=16
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['本aé語é', '	日xzzz'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
silent! normal! $
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ihfdcddgdibbcbdhedgjhbehbibfjfeifhedadgacbfeihefchbcfbibfbbcafdfidfaifjccifbajjgi', 'gamma		beta		beta	beta	'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 300)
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
set sbr=\ \ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha		gamma alpha	alpha delta beta	delta	alpha gamma gamma gamma	alpha alpha	alpha delta	alpha delta	delta		alpha		gamma delta	alpha delta		beta beta gamma		beta gamma	alpha	beta gamma alpha		gamma	alpha delta delta		alpha	beta delta	gamma	gamma		delta		', 'yyx yyx日	x		x 	x日zzzx	yyzzz xzzz	xzzzzzz	x yy	x日  x  	日日		 yyxyyzzz 	zzzzzz 	 yyzzz日日 zzzzzz'])
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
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
set sbr=->
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' zzz		日yy 日yyyy日	yyyy				yy	zzzzzzzzzyyyy日		yyxyy	  	日日日日yyyyzzz zzz zzzyy  zzz', 'theta kappa zeta mu lambda epsilon mu gamma zeta kappa theta eta iota delta gamma eta epsi'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! 60l
call add(g:r, Where())
call cursor(2, 200)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\|
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zzz日x	日zzz	zzzzzz日 	zzzyyyyyy日 yy xzzz	日日zzz	yyx yyzzzyyyy	日zzz 日x	 日日yy 日zzz	zzzxyyzzz		zzz	日	x	 x		 日  yyyyx	yy日zzzyy yyzzzyy  xzzz xyy日xyyxzzz 	zzz		yyzzz日日日日zzz日 zzzx', 'alpha		alpha		alpha	beta	delta	gamma		beta delta delta		beta delta gamma	alpha	', 'delta	beta		gamma	beta gamma	gamma	alpha		beta		alpha		delta	gamma	alpha	beta	alpha '])
vsplit
vertical resize 61
let g:r = []
normal! gg0
call cursor(2, 90)
call add(g:r, Where())
call cursor(3, 81)
call add(g:r, Where())
call cursor(2, 500)
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
call cursor(1, 90)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ddbhc', 'alpha	gamma	gamma	alpha	alpha delta	gamma alpha		gamma alpha gamma	beta	beta	beta		delta		alpha	delta gamma	delta beta	beta		gamma		delta delta delta	delta delta		beta	gamma	gamma delta	alpha		gamma		delta		gamma	beta	alpha		alpha		delta beta	delta		', 'didcibhcehdagiddcegecfhibjjhbefifhdbbeadhdgiabfebgbccebaigbhdifbddgiijjfffbdifajig'])
let g:r = []
normal! gg0
silent! normal! ge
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
set sbr=ab
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['😀本a本aébc語😀本本日é語a日語a本bc😀a日本本本bc😀bc😀語語😀日日本😀語日bc語é本語bc😀語a本bc😀bcbc本日語本日😀😀bcébc日bc😀日語日本', 'x日yyyy	zzzxyyyyx yyzzz	yyyyzzzyy日x日日日xx	 yy日x 		日zzz	 x zzz日xyy	yyzzz	x日zzz日	 yy', 'hggfdeehjcfahccegdcabahjhcjgbjjffgfhibccdadgfhbjfdfbjijgaaefjbegjaiidcbdicfghgbj'])
let g:r = []
normal! gg0
call cursor(3, 40)
call add(g:r, Where())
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
set sbr=->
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['a語語日bca😀éa語a日語語本😀bc日bcbcébc本a日本bcbc語ébc😀😀語é本bcaébca😀😀日語😀本bc本a😀日語a😀本日ébc語bc語a日本😀語'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 200)
call add(g:r, Where())
call cursor(1, 81)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['fcdjdbbjfhifjcagbdcgbhjgiceijfddacidbagjfefdciddjafcefdidafbbejcicedffcagdicgddgbbbceddeee', 'é語本日😀bca語語日日é😀😀😀語日ééa本語aaéaéa😀😀éaé本日a😀😀bc本本😀bcabca😀日é本éa😀aé本日éé本bcé本本日éé語é本本日a語éé本bc語日本本a本aééaé日語é😀aéa語日😀éaé本語本本a日日😀aé本😀'])
vsplit
vertical resize 61
let g:r = []
normal! gg0
call cursor(2, 82)
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\ \ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['fjjgahdbhjjajhdfadbcbjiabagjbebfcejdbcaihcacaciggjcaagidcjddfaaccaafhagfidgaiefbdeiieecadd', 'delta alpha	beta	gamma	gamma	alpha	delta		alpha delta gamma	gamma	alpha		alpha	gamma	', 'beta kappa theta delta lambda lambda epsilon mu lambda mu epsilon eta mu eta alp'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! g0
call add(g:r, Where())
call cursor(3, 200)
call add(g:r, Where())
call cursor(2, 79)
call add(g:r, Where())
call cursor(3, 79)
call add(g:r, Where())
call cursor(2, 150)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	zzzxyy	zzzzzz		日x yyyyzzz	  zzzyy	yy日日yy日	yy日x	日 x 日	 	日zzzyy日日	zzzyyzzzyyyyx		yy', '日zzz    	yyyy 	 日 日xzzzyy	yyxyyzzzyyzzz 日zzz日 zzzzzz yyx日xxzzz 日 				 	yyyy zzz日日zzz'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 150)
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
silent! normal! 30l
call add(g:r, Where())
call cursor(2, 200)
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=NONE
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日日語語é😀é本😀😀éé本é語bc日😀ébc本bcéé語a本本a😀日éé😀é😀bcbca語a日😀😀語日a日😀a語本bc本日bcaé日本aaé😀éa😀語😀語語日'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! gk
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
silent! normal! gg0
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['jibeh'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 500)
call add(g:r, Where())
call cursor(1, 81)
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=->
set sbr=>> | setlocal sbr=+++
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['giafdcgbaebieedfbbbaddcdccibgagedibfeghigcdfgjhcbhfgehiffdbjaheggggjcfdcibcjfcfjja'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 82)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
call cursor(1, 150)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=…
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bgfbgfbjfghejjagbihdidcdgebhibdjiffijfbcihfafigdabhgcgfedfbfjifcgfjagidhafdcgbbgbedefehdfgcgiefjhjgaajgjifhddheifgdajehfiaeebabebdeaedbahjffagbjihbaaceghibbffeebfgfcjbfaiejbjhcghfbgeedjbjhahafddddgdggebhfcbdhcgabdcdddacbbfcejggdibdaebgheedcabehifccaf'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 90)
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
set sbr=\ \ 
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma delta	gamma		gamma beta	beta		delta delta		gamma		alpha		delta	alpha	beta	alpha		', 'bcbc日', 'baaiafhfdbjdjhidicga'])
let g:r = []
normal! gg0
call cursor(1, 80)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
call cursor(3, 81)
call add(g:r, Where())
call cursor(3, 90)
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['xzzz 	xyyyyzzz日 xxxyy', 'mu la', 'yy	xx  zzzyy 日	zzzyy'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 82)
call add(g:r, Where())
call cursor(3, 81)
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
call cursor(1, 500)
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ab
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['edhhjagcieifefhhafbihjicjdgajagdehihehbhbfedcbgcdegjghffcfcdfddgcacicficbefddjdj'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! gg
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['a本é😀本a語😀本é語本a本bc本bcé'])
let g:r = []
normal! gg0
silent! normal! gj
call add(g:r, Where())
call cursor(1, 81)
call add(g:r, Where())
call cursor(1, 90)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta lambda kappa mu gamma theta iota beta epsilon iota alpha delta lambda mu delta mu zet', 'fajfgbhgfjgccecehhibgbbicceicjjbffhefgajhacjhihibjchhfceiehjbgeejddgfijffgifjffaa'])
vsplit
vertical resize 61
let g:r = []
normal! gg0
silent! normal! k
call add(g:r, Where())
call cursor(1, 200)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['本本😀語bcbc本é本aa日😀bcabc', 'hicedhcjcfjcfifhaajdbjgccecfiafcfedbagbeahgghefichdejcfgdcaejiegfadadjegjhafafj', 'delta		beta		gamma	beta beta		beta	delta beta	delta beta	gamma	alpha		alpha	delta	alpha		gamma '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 300)
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
call cursor(1, 81)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta	beta	gamma	alpha	alpha alpha alpha	alpha delta	alpha	beta	alpha	gamma beta	', 'alpha		alpha alpha	alpha		beta alpha	alpha	alpha		delta		delta		beta	alpha		beta	delta	beta	'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 82)
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
call cursor(2, 200)
call add(g:r, Where())
call cursor(1, 79)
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
set sbr=->
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta zeta theta eta iota gamma lambda gamma lambda lambda kappa epsilon epsilon theta mu ', 'hbjaecccahdafjcdiieahjceebdahijfacieejdbbccedfhaidcdhbcjgdgedijfhgigagddabdbiccahh'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 82)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma	alpha beta	alpha		', 'kappa eta alpha epsi', '😀bc日a'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! 3gk
call add(g:r, Where())
call cursor(2, 81)
call add(g:r, Where())
call cursor(3, 100)
call add(g:r, Where())
call cursor(2, 300)
call add(g:r, Where())
call cursor(1, 150)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['theta alpha lambda gamma eta lambda beta lambda iota alpha epsilon beta kappa epsilon kappa epsilon gamma alpha kappa epsilon iota theta lambda lambda theta theta kappa k', '語日本a語ééabcbcaa😀éé日語é本éébc日bcbc語bc😀日éa日😀😀語本本abcbc日a本bc本😀éaaaé本日😀a😀語本日é本本日本éé日本日bc語'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! g^
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\|
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta	beta	gamma gamma		alpha	delta	gamma		gamma		alpha	delta	delta	beta		alpha beta	delta	alpha alpha		beta beta		delta ', 'iota beta delta eta delta delta eta eta delta lambda theta mu zeta zeta theta lambda beta gamma epsilon lambda eta epsil', 'delta	alpha	gamma	delta	alpha	delta	delta		alpha	delta		delta gamma alpha		beta	beta	'])
let g:r = []
normal! gg0
silent! normal! 100l
call add(g:r, Where())
call cursor(2, 80)
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=->
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['yyyy	yy日yyyyx	yy日日zzzx	  zzzyy 日yyyyx	xxyyxxzzzyyyyyyzzzxx  zzzx日xzzz 	  zzzzzzyyxzzz	yy	日yy zzzyyyy日yyxyyzzzyyyy	日日 zzz'])
let g:r = []
normal! gg0
call cursor(1, 80)
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>\ 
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cighciccajgcbebfbgibbggjiecbcbjjbfeidcjibeccjjfccdiahghbgehiggbdghjchcaeeibeacchee', 'bc語é😀', '	zzz	'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! b
call add(g:r, Where())
call cursor(3, 300)
call add(g:r, Where())
call cursor(1, 81)
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
call cursor(3, 2)
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=->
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta theta epsilon eta beta iota mu alpha mu lambda alpha mu eta zeta epsilon ', 'é😀bcbcbc日é本本語日語語bc本aé😀本本a本aé日é日a本本日bc本a日é日a😀éaé日本a本語a本😀é日bc😀é語bc日é😀語a本日本本語日bcbc😀bc', '本語é😀é日bc日日bcéaé本日abca日bc語éé日bcé語本é本a語本é本é😀日語語😀語😀éaébcbcbc日本日語é日😀bc本abc語本語aé語本日bc本a本é語bc😀bc'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 90)
call add(g:r, Where())
silent! normal! 0
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta lambda kappa l', '語本é語日😀本😀本日本a日語éabca😀'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 100)
call add(g:r, Where())
call cursor(1, 150)
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
silent! normal! gg0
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bc😀日aa語bc😀éa日本語日😀bc😀bc😀本本é😀éé語a語a日aé語本a😀é日本é😀😀本😀本a😀語語bcé😀本bcbcabcé日aaaa語bca日bc本a😀', 'delta epsilon eta mu mu mu theta delta delta mu epsilon eta gamma lambda mu alp'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! 3gk
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
call cursor(1, 90)
call add(g:r, Where())
call cursor(2, 500)
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gjefg'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call cursor(1, 300)
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\|
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zzz日日	 yyzzzx日日xxyy日	日zzz	zzz日日	 zzz日  yyzzz yy	xx 		日日 		yyyy日zzz日 日yy	x	yyx yy', 'habfiicafbfgigagjicfefjcjdhehhhddgjijgigjgjdddjddgdbfheccajiadibigdcjjjcccdhfhce', '本😀aé😀本bc本a日語本bca語a本a語éaa語aéa語語abcaabc日bc語é日😀😀😀語本😀本日日abc😀😀語日😀éébcéa語😀語語語日éaaaa語😀語'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! k
call add(g:r, Where())
call cursor(2, 80)
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
silent! normal! 30l
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=->
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' yy 日	 zzz	x	xyyzzz zzz日	 日日日zzzzzz	 日x	x日	xzzzx日xyyzzz日 yy	yyzzz日 yy  yy  日	yyzzz', 'jicca', 'eeibchafhjicjhebaighfhgcbahiihadbiffgebiehdaaaffeggiejibcdgifaijidiaibafabffgjae'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! gg
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
call cursor(3, 100)
call add(g:r, Where())
call cursor(1, 300)
call add(g:r, Where())
call cursor(3, 80)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=->
set nu
set ts=16
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['jhdcc', 'kappa'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma beta beta	delta beta gamma	delta		alpha beta	gamma gamma	gamma		alpha	beta		'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! ge
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\|
set nu
set sbr=x | setlocal sbr=+++
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zzz yy'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
silent! normal! gk
call add(g:r, Where())
call cursor(1, 90)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['éa語😀bcbc😀aéébc本éé本本😀', 'xyy 	'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
silent! normal! ge
call add(g:r, Where())
silent! normal! 0
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>\ 
set sbr=>> | setlocal sbr=
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ijjii', '日 xx日日日zzzyy yy yyxyy'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
silent! normal! gj
call add(g:r, Where())
call cursor(2, 150)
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
set sbr=->
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta	beta		beta gamma ', 'zeta beta zeta gamma kappa epsilon alpha gamma zeta alpha delta eta mu delta zeta '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 500)
call add(g:r, Where())
silent! normal! gg0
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ejfdh', 'zeta epsilon eta alp'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! gj
call add(g:r, Where())
call cursor(2, 79)
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=↪\ 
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ibbgc', '語日語語😀本bcbc日é語aéébc日bcbcbc本bc語語bc日日aabcaa語a😀本本日語本bc本bcbca語😀本本日a語éa本😀😀bcééabc日😀日日語a', '語日a語語語é本😀bcbc本日語bc本😀語é本aéa語語aabca日aa😀é日é😀😀本本語本日bcébc本bc語語é日日bcé語語😀日😀bc語日本abc語😀語😀éaébc😀😀語bcébcbc語日😀日語bc日bc日é語語aé😀ééabc😀😀本'])
vsplit
vertical resize 61
let g:r = []
normal! gg0
call cursor(3, 200)
call add(g:r, Where())
call cursor(2, 90)
call add(g:r, Where())
call cursor(1, 200)
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
call cursor(2, 79)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['yyyy	zzzyyyy	日	yyyyzzzyy yyx日zzz yyx zzzx	zzzyy 	 	yyzzz xzzz	xzzz 日x日zzzyyzzz yyzzz 	zzz日yy	x日	xxyy xxx zzzx  zzzyyx	zzz 日yy		 yyyyyy yyx日zzzyyx	zzzzzz	yy日日yy yy日	xzzzyy', 'hdcjcdahcdfgejfhehhbfacffbhfijdcfaggecggdeaffbhjhjhgeeehbjbbbddhidjjgceaebcfjdj'])
let g:r = []
normal! gg0
call cursor(1, 40)
call add(g:r, Where())
call cursor(1, 81)
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=…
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zeta lambda theta theta eta epsilon zeta alpha gamma delta zeta eta lambda iota alpha gamma beta mu delta iota beta gamma delta gamma eta kappa gamma mu mu epsilon beta g'])
vsplit
vertical resize 61
let g:r = []
normal! gg0
call cursor(1, 300)
call add(g:r, Where())
call cursor(1, 82)
call add(g:r, Where())
call cursor(1, 500)
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta	'])
let g:r = []
normal! gg0
silent! normal! 3gk
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=↪\ 
set sbr=x | setlocal sbr=NONE
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta', 'alpha		alpha gamma	delta gamma	gamma	beta	beta		delta delta	beta alpha	delta	delta delta	gamma	', '	 		日'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! gm
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
call cursor(2, 81)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bfhdc'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call cursor(1, 100)
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
call cursor(1, 90)
call add(g:r, Where())
call cursor(1, 90)
call add(g:r, Where())
call cursor(1, 90)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=->
set ts=4
set sbr=x | setlocal sbr=+++
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['語😀😀éé😀é本語本日éé😀a本ééa日bc語aaabc語a本語é日😀本bc本😀語😀a日a本日日a😀abc😀語😀bcé語ébc本語bc本a本a語é本😀é本bc日', 'fciigfjidiaeagihejei'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 100)
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
call cursor(1, 82)
call add(g:r, Where())
call cursor(2, 150)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['本本é本日', 'alpha	'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! j
call add(g:r, Where())
call cursor(2, 200)
call add(g:r, Where())
call cursor(2, 82)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>\ 
set nu
set sbr=>> | setlocal sbr=
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' 日x日yy	xxxyyzzz 	xzzz日 zzz	日yy日日x yy xxzzzx yyzzz  日yyyyzzzxxx x日	 	x	x	yy	xzzz日yy'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 79)
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
call cursor(1, 200)
call add(g:r, Where())
call cursor(1, 300)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['語😀é本日é本語本本bc本éé😀bc本a語本😀é本bc語本é本語ébc本aé😀bc😀日語aaaébcaé日aa語bcé😀bca😀語é語本bcbc日語😀bcébcé😀本bcé本bcbcaaééé語語a😀日日a語😀語😀😀語é日日abc語日aa😀'])
vsplit
vertical resize 61
let g:r = []
normal! gg0
call cursor(1, 80)
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
call cursor(1, 82)
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=NONE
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ajide', 'hgaidffhbcdhbaecjiciddhidfccfgfhdgaidcaiihcijcchiefiidbdgfabdjbfdbhfhhdjbgdhijdjaihjcjdgeeajbdeaceccacdbdeibjcggcefjaaeh'])
vsplit
vertical resize 61
let g:r = []
normal! gg0
call cursor(2, 81)
call add(g:r, Where())
call cursor(1, 500)
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
set nu
set cpo+=n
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['lambda kappa epsilon lambda zeta kappa beta lambda mu zeta zeta alpha kappa lambd'])
vsplit
vertical resize 61
let g:r = []
normal! gg0
silent! normal! g^
call add(g:r, Where())
call cursor(1, 82)
call add(g:r, Where())
silent! normal! gg
call add(g:r, Where())
silent! normal! 0
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=->
set ts=3
set sbr=>> | setlocal sbr=
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta	', '語bc日a', 'x		xx'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
silent! normal! gg
call add(g:r, Where())
call cursor(2, 90)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
call cursor(2, 100)
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=…
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta '])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call cursor(1, 80)
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
call cursor(1, 82)
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ejdcceiabahdjfihdcgiedecabbcidadbcgjdfffbfcgaafcbdfhagcfgfcffhiaajfcbgbjcehfccfifjcajacfii', 'aaigfdgaihcachibecbgdgehdhgbgjefdgdchbegfedgdfjhdjibcbjecgfaacifdegichafhihjcbfbeeeibbhjjbcabdffeificjicedihagdehhdgjajdadeihdehjfbcehcccfhhihcehdffdfaehjihecbeeeeefbhcde', 'adcfb'])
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
set sbr=ab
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日😀語😀é😀日é本a本bcabcbcbc語語éabca本bc😀日日aa😀語aéa日本😀a本aé本é😀😀aééa本😀a本ébcbc日日bcébcbcaa本日本bcbc本日日本日😀😀bcbcbc😀語é😀語😀aé日語語😀bc日本日語語a語日本abc', '	日yy日日zzzyyyy  yyzzzxyyxyy日zzz	日 日 x	x	日	日		 yyzzz	xyy	日	zzz zzzzzz  日x	xzzzyy x	日	日  日 	日', 'alpha	delta beta alpha	alpha	beta		alpha	delta	delta gamma alpha		gamma alpha	gamma '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 90)
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=…
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma gamma alpha gamma	alpha		gamma	alpha	delta	beta alpha	beta	alpha beta	gamma	delta	gamma alpha	gamma	alpha	gamma	beta		beta		beta beta	delta beta	beta	gamma	alpha		delta		delta alpha	alpha gamma	gamma	delta alpha	gamma delta	delta	alpha		beta	beta delta delta	beta	alpha		delta	gamma delta		delta	gamma	alpha delta alpha gamma		delta delta	beta	delta	beta beta		delta	beta		gamma	alpha	beta	beta	'])
let g:r = []
normal! gg0
silent! normal! 10l
call add(g:r, Where())
silent! normal! 0
call add(g:r, Where())
call cursor(1, 80)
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
set sbr=>>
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ajghgjggfihadhfhfdebgadfjcicfiehhihhahffdifcjabadbchfiddgabdcgbjefjgddedbhebfibbejfbgcbgbafjceiddbbbchahjehafgjbgffiibie', 'iejgceiibghhhiedhdfeggiiegdegacggaeijieeaaeddgfigfhieddgddecafbadiefjbcaiacgeafcdb'])
vsplit
vertical resize 61
let g:r = []
normal! gg0
call cursor(1, 100)
call add(g:r, Where())
call cursor(2, 81)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=+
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['😀語éébcbc本日日語😀日日本bc本abc本😀é日a本本😀éa日é語bc語ébcé😀bcbcbc語日日本bcbca語本本bc😀😀abc語é本ébca😀ééa', 'cahjeaegfjgaigfgbfcajdfdghfhbcaighgbgeadijdbbcecdhaifccjejiabdebcbagdeiajdjfabihchhgfgceajffiehggjgbgjagieiacdgjdgagfcigdidhhbchiddajejigcjcfceahffihbefjcadhcfccfibfgheih', 'dcdddhbjfaabbfgcadaihgdacddjgcgccajedjhdahdbgdbbaiggcbdgdfhfhhaafajebacbdbbhjbejgjdafgeedi'])
let g:r = []
normal! gg0
silent! normal! 0
call add(g:r, Where())
call cursor(2, 79)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(3, 79)
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
call cursor(3, 500)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\|
set rnu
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha		beta delta alpha delta		delta delta gamma		beta	alpha		gamma	beta		gamma		alpha		delta		delta alpha	gamma	gamma delta	', 'fdeiaggafgfbgdhfecgc', 'xxx日				yy日 yy	  	x日日 yy x	日x日	日	x 日日yyzzzyy	yy 日 x 	yy xzzzyyzzz日x 	xzzz zzz	 zzz'])
vsplit
vertical resize 61
let g:r = []
normal! gg0
silent! normal! k
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ab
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma		beta		alpha alpha		gamma	alpha	delta alpha	gamma alpha		gamma beta gamma	gamma alpha	delta beta gamma gamma	alpha	', 'epsil'])
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
call cursor(2, 200)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta kappa gamma theta lambda theta mu theta epsilon eta eta beta kappa b', 'beta		beta		delta		delta	gamma beta	delta	gamma beta	gamma		beta delta	alpha	gamma ', '	x yyzzz 日zzzxzzzx	zzzyy yyzzzzzz日 xzzzzzz日x 日  x日xxx日xyyx日zzz			日	 日	zzzyy	zzz'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(3, 500)
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
call cursor(2, 150)
call add(g:r, Where())
call cursor(1, 300)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ab
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['epsilon kappa epsilon gamma delta iota zeta beta beta theta iota mu gamma lambda ', 'beta ', 'x 日yy日	日zzz日zzzyyxyyx日日xx日zzz zzz 	zzz 	 zzzxzzzxyy日zzz日日zzzzzzyy	日	yy日	  	 	zzzx'])
let g:r = []
normal! gg0
call cursor(2, 82)
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
call cursor(3, 200)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\|
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['語éa語本', 'ejdhfjjbhbedfheebfcgfdjgefehgeebacacifjdcedhgecacfjgfggigghecbhafeggdedfhabgibcebigjfcehihjgcdgbebbaddfhecaadfieecgjfjjcgjaidiggbhihejgfibeagaeieffghdadjjheffdbadfiieicfhiihjadcijbbcbaafebjhbbaedcffgfdddeedggdbagbhchijchagfjcafeidaagabbhddihajfbafdia'])
let g:r = []
normal! gg0
silent! normal! g^
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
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
set sbr=+
set sbr=x | setlocal sbr=
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha	', 'delta	', 'alpha	'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call cursor(1, 80)
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
call cursor(3, 90)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\ \ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['eta eta kappa delta alpha zeta delta mu eta epsilon delta kappa lambda kappa delta'])
let g:r = []
normal! gg0
call cursor(1, 100)
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
silent! normal! 30l
call add(g:r, Where())
call cursor(1, 500)
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=…
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta		', 'achicbccgaagdiiibajfbagdddbidfcecgbajdbiafcjagfieabafjhicddbiaddfgjghefdgjdcjjbd'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! gm
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ab
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha	beta	beta	alpha	gamma alpha alpha gamma	gamma	gamma beta	gamma gamma	delta	'])
let g:r = []
normal! gg0
call cursor(1, 40)
call add(g:r, Where())
call cursor(1, 300)
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
call cursor(1, 82)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>\ 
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日bc😀abcébc日日😀é😀本本é😀😀😀日😀bc本a語éé語語本😀😀😀😀本日bc😀bc日é本é😀bcé日ébcaé😀abc😀😀éébc本本語bc本😀😀語é本日本'])
let g:r = []
normal! gg0
silent! normal! 100l
call add(g:r, Where())
call cursor(1, 200)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta	gamma	gamma alpha	'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! 100l
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
silent! normal! gg
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
call cursor(1, 200)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' 	zzz	yyyy日 x	yyx xx日 yyzzzzzz日 		日	日yyyy 日 	yyyy yyx日zzz	x		yyzzz		zzzx日日日yyzzz	yy	日  	zzz  xyyzzzx x日	 日 yyxzzzxyyzzz日zzzzzzxzzz xyyyy zzz  zzz	yy 日 zzzyy   	zzzyyzzzyy yyzzzx   	xyy日 日	xzzz	日xx 	日zzz日	xyyyy zzz 	zzzx	xzzz x日zzz日yy  	yyzzzyy	yyxyy	'])
let g:r = []
normal! gg0
call cursor(1, 82)
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=ab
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ieghh', 'hajeedecgdbecgdiaiehbgcajijbdjeiffacjagaheddhiegfdgbjjigbfahbabfjfjaheegidcgfeiidj'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
silent! normal! k
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
call cursor(2, 82)
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
call cursor(2, 80)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['epsilon eta alpha beta gamma lambda mu beta delta epsilon alpha beta zeta mu epsi', 'fgieehddghijhhbjifdejhifeiajigagbiicddcdjjjjibjcibghejdbhjdefgcaiacgafddgcjddiie', 'ciececeadecjhbjcbcacdaeaibbeefccddafhfaffiiiiegbfiihhhhabjecdgfifigfdiajedfgjhdhfedbgeecddejcjegadaachgaibchageabbeieigabfbcfjaejgcbcfggfdjfccebciidbgbhebehjcfefiiiheehdj'])
vsplit
vertical resize 61
let g:r = []
normal! gg0
call cursor(3, 82)
call add(g:r, Where())
call cursor(1, 150)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['		yy日xxxzzz 	 yy 	日日yy		zzzzzz  zzz	日  	xxzzz日	日zzzx x  zzzxyyyyx日	yy	日  yyyy yyxx', 'epsilon beta beta eta theta lambda gamma delta delta kappa gamma epsilon gamma '])
let g:r = []
normal! gg0
silent! normal! g0
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=+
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dihhhacgddjcjgccfhhaffeaicbjdejjdiibbjeaagiciifiafffcbieajegabjfdadeefbjhjbdhifj', 'x	 zzz日日xyy 日zzz日xyyxzzzyy	xx zzzyyxzzzx日	日yy 	yyzzzx日 	 日zzzyy xzzzzzzxyy 日	日日zzz 	  	zzz		zzz 日日	zzzx日	yy	日zzz 	 zzzx日日yyyy日	xyy 日	xyyyyx yyzzzyy zzzx日x		xxx	zzz	zzzx	日yyyyyyxyy日zzz日日 日日	日x	yyxzzzyyx zzzyy		xzzzx	 xx日日yy yy	yy xzzzzzzyy zzz日	zzz		zzz'])
let g:r = []
normal! gg0
call cursor(1, 80)
call add(g:r, Where())
call cursor(1, 90)
call add(g:r, Where())
call cursor(1, 500)
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
call cursor(1, 200)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>\ 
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['effgjcfeaedecbfgcegcfdcfbifdaidaiehdjcedijhfeaccdjjihbccjjdfgffchhhccjgacheeiaid', 'epsil'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! b
call add(g:r, Where())
call cursor(2, 150)
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\|
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha	'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 200)
call add(g:r, Where())
call cursor(1, 200)
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
call cursor(1, 150)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma alpha	beta	delta		delta delta		beta	beta	alpha	gamma	beta	delta	beta gamma	gamma	delta		alpha	alpha		gamma	beta	alpha		alpha gamma		alpha	alpha beta	beta		delta gamma delta		beta gamma		alpha		alpha		gamma	alpha alpha	delta	alpha	gamma	beta	delta		delta		delta beta	beta		delta		gamma	alpha delta	gamma beta delta	delta		delta	gamma	beta		delta	alpha		beta	beta	delta		gamma		gamma		delta	gamma ', 'iiecg'])
let g:r = []
normal! gg0
call cursor(1, 80)
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
silent! normal! 0
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
call cursor(2, 100)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\|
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['fcfgddjcbibededgcgcjajfcfihbdcigdjjedgdheigjfbaiijbghjdhijjdaddadcgdfdabbeciiadicgbchbbjcfdbihhffhbjhchjbcdhdcfchheaiighgjihjccgaiaieahcfidifbfbiiggjbdhgfgcggbhbajhdffjhjhidjggbcfbjeiedbbibgbiajdiaefccefdcdfaddejcacbhchbjjjhdefdhahffehhihedbdgfbjgfag'])
let g:r = []
normal! gg0
call cursor(1, 500)
call add(g:r, Where())
call cursor(1, 200)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 90)
call add(g:r, Where())
silent! normal! gg
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gehgehbfdhdihcebfdjffjifhaceejdjhidiabijebhejhgcghbgbdigjcfjhdadghgfaeaiccgeihghahebhffjbagfafaagdjgbhaehbegijhjihjdfahf', ' 		x yy  日日x	zzzzzz  日yy  		yy日zzz yy 日日x日日yy yy日日zzzyyxzzz x日日 	  xzzzyy	zzz 日', '語é日😀語語語abc本abc日é本本😀本😀語ébca日😀bc日日日日語éé😀bc😀日é日😀bc日a語😀éa😀é語ébcbc日é語語aééa日aabc日日語😀ééa日éa😀é語a本abc😀bc日éé語語語日bc本a日😀本😀日本語日😀語bc本本'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! 4gj
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
call cursor(1, 200)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(3, 90)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=…
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta	gamma		delta		beta alpha alpha	gamma	alpha		alpha	delta alpha	delta		delta	gamma	delta		'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! b
call add(g:r, Where())
silent! normal! k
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
set sbr=>>>>
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha theta alpha gamma eta iota lambda delta epsilon beta lambda beta mu theta alpha eta epsilon delta lambda gamma lam', 'eta theta mu epsilon eta kappa eta epsilon delta theta gamma eta eta gamma eta '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! 4gj
call add(g:r, Where())
silent! normal! g^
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
set sbr=\ \ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aebiijhfcfiedfccbgib', 'beta	'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call cursor(1, 300)
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ajjaajdfdighdajfeiedjidfebhjdgcdidhjgbfggiaeedcjecccafdcecjgjghdhbifddbfeiihdfhf'])
vsplit
vertical resize 61
let g:r = []
normal! gg0
silent! normal! 100l
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
silent! normal! 30l
call add(g:r, Where())
silent! normal! 0
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['yy日 	日yyzzz	xyyzzz日	yyyy zzz zzzx日日yy日zzz		xxyy x zzz	xxzzz日yy	xxx yyyyzzzx	 zzzzzz		 日	 yy'])
vsplit
vertical resize 30
let g:r = []
normal! gg0
call cursor(1, 82)
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
silent! normal! gg
call add(g:r, Where())
call cursor(1, 81)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ehfejaceiajdiicicfjgccbhghgafhcgcfjjhadeafcfhbehhchjehbieeigadiejbbfhagjicdhcjadgh', 'beta		beta	gamma delta	delta		gamma	alpha	gamma	delta	delta	alpha	beta alpha	gamma '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 40)
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
silent! normal! gg
call add(g:r, Where())
call cursor(1, 200)
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zzzzzz	 x日	yyzzz	yy	zzz zzz	yyxx	zzz	   x 	zzz xyy zzzxyy x 	xyyzzz yyyy	 xyy日x'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! 10l
call add(g:r, Where())
call cursor(1, 80)
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
call cursor(1, 90)
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha	', 'delta	beta	delta alpha		delta	delta	alpha	delta beta gamma gamma alpha gamma		gamma		'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! ge
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
call cursor(1, 81)
call add(g:r, Where())
call cursor(2, 150)
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta '])
vsplit
vertical resize 12
let g:r = []
normal! gg0
call cursor(1, 79)
call add(g:r, Where())
call cursor(1, 82)
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['jjfiidccfbcdcjjhbffh', 'zeta mu zeta gamma k', 'figbh'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 300)
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=\ \ 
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日 日		zzzzzzxzzzxzzzxxzzz	zzzxxzzz日zzzx	 	yy yy	yy	  zzz	日	zzz	x	x 	zzzzzz日xzzzzzz', 'iota '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! j
call add(g:r, Where())
call cursor(1, 300)
call add(g:r, Where())
call cursor(2, 80)
call add(g:r, Where())
call cursor(1, 500)
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
silent! normal! gg0
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=…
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['abb日b日 cdbcdcdba日cd日', 'a		cdcd'])
vsplit
vertical resize 6
let g:r = []
normal! gg0
silent! normal! j
call add(g:r, Where())
execute "silent! normal! 81\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! A日\<Esc>"
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aa日	ba	 日  bb abcdcd日cdcd	acd	 b acd日cd	日日b日日cdb日	b	acd  cdba日cd bacd日	a日bbb日a日b日abb a aaa日	 ab日aabaacdbb日a	cdbcd cd日bb	 日 日abcd bba日bab日	bacd	   	a 日a日a cdbcd ', ' cd	b日a日cd	cd 日  b日 	 b bcdbcdaa日b bbbcd日aacd日ba	cd cd 	bcd 	a aab a	a	cdbcda日		 acd	a日b日 cdb		cdbacd日日 b日日 acd日a	 	 a	bcda日b日	 		cdb	cd cd日 b		a 		日abbb日 b日b b日bcd aaaa	 ab日cda	ab日  cdb日bbb日acd	cd	aacd日b  cdcdcd日cdb日acd cdcdacdb日b日b		cd a 日cd'])
let g:r = []
normal! gg0
silent! normal! gj
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
silent! normal! 0
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=abcdefghijkl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cd日ba 日bcd	 acdbb日cd日	 b			aab	  ab	 a	b 	b	日 日a日a cd b日 	 bb abb  b日 a 日 a日ab	 		日 日cd	cdcdcda	日a	cd日日bb	b		cda日aa日 日b日	日 aab  a	cdcd日cd 		b日日		日a	bcd	 bbcd', 'cdbb日 a b	日 a 日b  cdab baacd日bcd日abcdcda	日 b日bb日b日b	cd	bcd 日b日cd bbb日cd日bb  aabbcd'])
let g:r = []
normal! gg0
execute "silent! normal! gJ"
call add(g:r, Where())
execute "silent! normal! o\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=…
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	 a日 b cda	cd	b	cd	b日cd	日 aab日bb aaa bbcdbb cd aacdabaaa日b	b日cd日cdcdacdcdaa	a bb  日b a日			abcd日日ab	cd日bcdb日a bcd日ab	日b日cd  日bbaba	cd 日			 a	 	cdcd bacd		abbb	a	', 'cd 日b日日a 	bbacd	cd日bbb日	b日日cd	a	bbbcd	bbcd  ab日 bacd   bbb日a bcd日aab日cdb	a a   '])
let g:r = []
normal! gg0
execute "silent! normal! o\<Esc>"
call add(g:r, Where())
execute "silent! normal! 3x"
call add(g:r, Where())
execute "silent! normal! 0iy\<Esc>"
call add(g:r, Where())
execute "silent! normal! 79\|a日本\<Esc>"
call add(g:r, Where())
execute "silent! normal! $ax\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=ab
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aaacd', 'bcdb日		日日	日日b'])
vsplit
vertical resize 6
let g:r = []
normal! gg0
silent! normal! gm
call add(g:r, Where())
execute "silent! normal! 81\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! 79\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! 80\|ix\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=12345678
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日aa cda 日	bb'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
execute "silent! normal! 79\|ix\<Esc>"
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
execute "silent! normal! 79\|a日本\<Esc>"
call add(g:r, Where())
execute "silent! normal! 3x"
call add(g:r, Where())
execute "silent! normal! $ax\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=…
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	  abb日cdaa日		b	baa cd	 a a 	日 	cdb 日b 日   日 abcd日日	日 cda  cd cdb cd bcd日	cdcd	', 'a	日cd cdcdbbbbcdb	bcdb日	 日acd日bacd日b		cd	 b  a 日	 ba	acdb 	bb cdcd日b  	abcd	日cdba'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! gm
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' b ab ab 日 日	cdab日ba日', '日 日bbb	日cda日b cdb日bcd  '])
vsplit
vertical resize 12
let g:r = []
normal! gg0
silent! normal! 30l
call add(g:r, Where())
silent! normal! gg
call add(g:r, Where())
execute "silent! normal! A日\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=…
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['acd	ab', 'a	b	cd		 日  日a   '])
vsplit
vertical resize 8
let g:r = []
normal! gg0
execute "silent! normal! 79\|a日本\<Esc>"
call add(g:r, Where())
execute "silent! normal! 80\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! 0iy\<Esc>"
call add(g:r, Where())
execute "silent! normal! gJ"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=ab
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cda	  cda 日 ', '	a日abb  日日 日cd'])
vsplit
vertical resize 6
let g:r = []
normal! gg0
silent! normal! g$
call add(g:r, Where())
execute "silent! normal! 3x"
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
execute "silent! normal! 81\|ix\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=12345678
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	a	  cdcd日 a	cdacdaa b	 cd ab 	a ab日b日 b日	 cdcd	 cd日aaa	 		aabcd	abbcda	b	a	日cdcdcdb	cd日日cd 日日cd cdab日bbb	b 日	cdcd b  cd b', ' cda日日a日日 	acdbab 	日	b日 日cd aabacd cd日	日ab日日日	日 a	cd cd	cd b	bcdbcd		日	b 	a	b日	日 '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! 100l
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
execute "silent! normal! gJ"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=->
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日cdacdb日日a	日ab  日日b	b	a	日cd日cdcd 	 cdbb日acdcd	cd	 a日	 日日		 b b		日acdcd日	 a 日日	 b日cd 日日a	日cdcdaba a日 	ba日bcdb日cdcdb日日bba a日	日日	babbbcd日b	cd	 cdcd 日cda	b日cdcdacda', 'a日acdcda	cd 	日bbab日abb日cdab	cdacd 	日cdcdaa		 日cdcdbb日a日日cd 日b		cdcd日cdcdcd  cd日cdb'])
let g:r = []
normal! gg0
execute "silent! normal! gJ"
call add(g:r, Where())
silent! normal! gg
call add(g:r, Where())
execute "silent! normal! 0iy\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=…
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cdacd	a	baa日日	   bcd', '	 	 	ab cd	日bacdb  aabbcd	 b b日b a   '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
execute "silent! normal! 79\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! 81\|ix\<Esc>"
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
execute "silent! normal! $ax\<Esc>"
call add(g:r, Where())
execute "silent! normal! 80\|ix\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' 日	aab日b	日日日b', '日b  b'])
vsplit
vertical resize 6
let g:r = []
normal! gg0
execute "silent! normal! A日\<Esc>"
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
execute "silent! normal! 0iy\<Esc>"
call add(g:r, Where())
execute "silent! normal! A日\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=ab
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' cdaa日abbbcd日a	 aa ', 'cd日日 日 abcdcd	cdcd	 日ab cd	aab  a 	bba日b'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
execute "silent! normal! A日\<Esc>"
call add(g:r, Where())
execute "silent! normal! $ax\<Esc>"
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=12345678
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['abc'])
vsplit
vertical resize 6
let g:r = []
normal! gg0
silent! normal! 4gj
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
execute "silent! normal! A日\<Esc>"
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=abcdefghijkl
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['		a  a  日日日cdcdcda	 日cdcd  cd日 bcdcd cdcdacd日a	日cd日日日b日b		日b 日日日 bcd cdba		ab	a日日', '	日日cd日	b	cdcd日bacdaacd	 aa日 b  		a cdcdb	cd'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
execute "silent! normal! gJ"
call add(g:r, Where())
execute "silent! normal! gJ"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=abcdefghijkl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['abc'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! g0
call add(g:r, Where())
execute "silent! normal! 79\|a日本\<Esc>"
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
execute "silent! normal! 0iy\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['a		cd	 a	', 'cd 	 '])
vsplit
vertical resize 6
let g:r = []
normal! gg0
execute "silent! normal! o\<Esc>"
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
execute "silent! normal! gJ"
call add(g:r, Where())
execute "silent! normal! A日\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=->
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	cd		cd	   ', '	日 cd		cd日ab '])
vsplit
vertical resize 6
let g:r = []
normal! gg0
execute "silent! normal! 79\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! 80\|ix\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=12345678
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日	 		cdb 	 		b日bb b	日 日b 日	日日 cdcdcdbbcdcd日			cdcdcd	日aba	cda日 bbacd 	 acdb ab	', '	a	aa	cd	bcdacd日日a日acd  a日cdb日	a aaacdb日bba cdacd	abbcd	 	 b 日日	ba  日cdb cdbcd a日   ba日日	 日	日a日cd		日日  cdacd日cdaa b a	b日	 '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
execute "silent! normal! A日\<Esc>"
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=…
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cdbab 日cd日aa日	cd cd日b日日 日cd	日日ba	日aacdba 日	  bcd cd cd		 aa	 a日acd  日	b	aab日abb', '日baba	日日b	cdbcdab	日 bbcd日		    cd cdb  '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! g^
call add(g:r, Where())
execute "silent! normal! 80\|ix\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=ab
set nu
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	bbb 日	  a a ', 'cd日cdbbcd	a日 abcd 日 b'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
silent! normal! g0
call add(g:r, Where())
execute "silent! normal! o\<Esc>"
call add(g:r, Where())
execute "silent! normal! 3x"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=ab
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cda	cdcdcd	a ab	a	cdcd	 cd bcd日日 bcda a', 'abacd日acd日b	日	 	cdcd	cd cd日cdbbcd	b ba  	日 日cd	a	cd		aabbcda			 cdcd日bab	日	日	bcd'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! g0
call add(g:r, Where())
execute "silent! normal! 80\|ix\<Esc>"
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
execute "silent! normal! $ax\<Esc>"
call add(g:r, Where())
execute "silent! normal! gJ"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=->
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ab	日 a	ba   a日 cd日abacdcd 日bacd 	 b  b', 'a日日aacd 	 bcd  cdba	 a	'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
execute "silent! normal! 79\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! o\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bcda	 日a日', 'abaa	日日a	a日 b b'])
vsplit
vertical resize 8
let g:r = []
normal! gg0
execute "silent! normal! 79\|a日本\<Esc>"
call add(g:r, Where())
execute "silent! normal! 81\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! 79\|a日本\<Esc>"
call add(g:r, Where())
execute "silent! normal! A日\<Esc>"
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=…
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' acd日cd	a日日	a	日	b    ', '	 	 	日cd b '])
vsplit
vertical resize 12
let g:r = []
normal! gg0
execute "silent! normal! 81\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! 79\|a日本\<Esc>"
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
execute "silent! normal! A日\<Esc>"
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=…
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' a	acdb	日日	 	bbab	 acdaa 	cd日cdab	 cd	aa ba b日		日cd  		cdb 日	  日bba日 	a	aa日日		acdb	bcd日 b		acda日 	acd  日a	日  cd日日a日  	b		 日cd 日a 	a acd日b日ab日			 b  cdbcdcd ba日', '日acda日	日 日日ab日日baacdb	日日 aacdb  cdb日 		 	b	a cdcdbbb cd	bcd	日b日b日b日	abb		bcd		日bacdab cd		a	日日日b  acda	b日ab日acd日日a日a 日日aa	日cd日cdbaa日ba a日baa日cd bcd	b	a  日babcd日abacd日abbcd日bcda日	   b日bbcdcdbabcd	a b cd	cd a	 abacdb acd	a日bcd	cdbaaaabcd		cdbba'])
let g:r = []
normal! gg0
execute "silent! normal! 0iy\<Esc>"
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cd日baa	b  b acd日日a	日a', 'cda日b 日cd		a	 日aa日cdbcdcd'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
silent! normal! 3gk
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bacda cdcd', '	 baa'])
vsplit
vertical resize 6
let g:r = []
normal! gg0
execute "silent! normal! $ax\<Esc>"
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=12345678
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['abc'])
vsplit
vertical resize 6
let g:r = []
normal! gg0
silent! normal! gm
call add(g:r, Where())
execute "silent! normal! 0iy\<Esc>"
call add(g:r, Where())
execute "silent! normal! 80\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! 3x"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' 		b日  	b	   '])
vsplit
vertical resize 6
let g:r = []
normal! gg0
execute "silent! normal! 79\|a日本\<Esc>"
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
execute "silent! normal! o\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=+
set nu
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbcdcd 日日		a日  日cdacdaaa日a 日cd	cdb	日日 	a', '		cdb aacd日	b 日 cda	日cdb	cdcdcd abcd	a			日b日cdbcd日bcdbb日ab cdcd a 日cd	acd  aa	b'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
execute "silent! normal! 79\|ix\<Esc>"
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
execute "silent! normal! 79\|a日本\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日	b	 ab 	aba a a', 'ba	cd	 a'])
vsplit
vertical resize 8
let g:r = []
normal! gg0
execute "silent! normal! 3x"
call add(g:r, Where())
execute "silent! normal! 79\|a日本\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=abcdefghijkl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['abc'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
silent! normal! gm
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
execute "silent! normal! 80\|ix\<Esc>"
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
execute "silent! normal! $ax\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=ab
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	a日日aa a	日	日ba 日  bbcd ', 'cd		 		日b 		 '])
vsplit
vertical resize 12
let g:r = []
normal! gg0
execute "silent! normal! 80\|ix\<Esc>"
call add(g:r, Where())
silent! normal! 30l
call add(g:r, Where())
execute "silent! normal! o\<Esc>"
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
execute "silent! normal! A日\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=abcdefghijkl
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['a	cd b	b 			cdcd bcd b	cdbcd  a日b	 日a日', '	acdb	日		日	cd  bb 日	 a日	 	日  cd	cda	a  cd日	cdacdcdacda日日cd	b	 b日cdcd日 abacd	 '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! e
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=12345678
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['abc'])
vsplit
vertical resize 6
let g:r = []
normal! gg0
silent! normal! 100l
call add(g:r, Where())
execute "silent! normal! 80\|ix\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' cd	cd			 aa	cd	日b	日日日		', 'acdb 	cdbb'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
silent! normal! 4gj
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
execute "silent! normal! gJ"
call add(g:r, Where())
execute "silent! normal! 80\|ix\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日	 日 cd', 'b  日 日'])
vsplit
vertical resize 8
let g:r = []
normal! gg0
silent! normal! 10l
call add(g:r, Where())
execute "silent! normal! 81\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! o\<Esc>"
call add(g:r, Where())
execute "silent! normal! o\<Esc>"
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日   日日cdcd	cdbcdcd 	b日	abb	a日		a cdcdcd 日	b		cd		a	 b日b	日bbaab日a日日cdcd日abb a日 日日日日 cd	aacdb	日 bb		 a	aa			cd 	 ba		a	 b ab日cd	ba	cd日b 	b  	日a日b	cdacd	 bbaaa		a	 ', '  	aaaacd	 	cdb	 cdabcdaa				cdcda cdbaa	 acdcdcd日日日aa日acd	a ba	abbb 	cd cd a	cd日bcdb b	 bacdcda   b日a bbb bab	bacd	 bbb	a cd aaacdcdcdba baaa   cd a	 cd日日 日'])
let g:r = []
normal! gg0
silent! normal! j
call add(g:r, Where())
execute "silent! normal! 3x"
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
execute "silent! normal! 79\|a日本\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=+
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cd日  b ', '日 日bcd'])
vsplit
vertical resize 8
let g:r = []
normal! gg0
silent! normal! 60l
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=…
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	cdb bcd	a		b cda日 a日cd', '	日日日日acd日		cdb日cd		cdcdaabb	cd日bcd	bba'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
silent! normal! gg
call add(g:r, Where())
execute "silent! normal! 80\|ix\<Esc>"
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
execute "silent! normal! 81\|ix\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=12345678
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aacda日cd ab日日	b cd日 aba日bacdcdbb	 日abbb日bcd	日	b 日aa	a		cd日cd 			ba日abacdba	a日 a	 ', '日cd 	日cdcda日 日cd日  日日	bcdb日abcd 日日日cdbcdcd cdcdbaa		cd  a日cdcd	cdbcd日aacdb	b cd'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
execute "silent! normal! 3x"
call add(g:r, Where())
execute "silent! normal! o\<Esc>"
call add(g:r, Where())
execute "silent! normal! gJ"
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=12345678
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' cdb cd	acdcd			cdcdcd 日  				bcd日  aa日	b', 'a日 a日b日bacd 日日	日日日b	a日日日	日日日b   ab日 b	 日cd	a			 日	b	  a  b cdcd 	日		日cdcdcd b	a'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
execute "silent! normal! 0iy\<Esc>"
call add(g:r, Where())
execute "silent! normal! 81\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! 79\|ix\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=abcdefghijkl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['abc'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! 0
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
execute "silent! normal! 79\|a日本\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	 cda		ba	cdab	', 'cdbcd '])
vsplit
vertical resize 8
let g:r = []
normal! gg0
execute "silent! normal! 0iy\<Esc>"
call add(g:r, Where())
execute "silent! normal! gJ"
call add(g:r, Where())
execute "silent! normal! gJ"
call add(g:r, Where())
execute "silent! normal! o\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日 aacdaa		日 aa 日acd日	 a日cd 	bbb	cd a日日a日	a abbcd日cdbcd	cd 日	日bbcdb  b日日	a  bcda 	日', 'cd bcdcda日bacdacd		 日日cd日	cdbabcda			a日日	bb日日 	cd	ab aa日日cdacda  	  	aa	 	日cd日 '])
let g:r = []
normal! gg0
execute "silent! normal! 79\|ix\<Esc>"
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
execute "silent! normal! 0iy\<Esc>"
call add(g:r, Where())
execute "silent! normal! 79\|a日本\<Esc>"
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=ab
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' abb	 bcd日b	 日a日acd	cd	a	日 cd	a日	cda		baaa 日 a  bbaab 			日日 cd	a a	cdaaa	bb日b', 'cda	a	bb日	aa 	a日日b  	bcd	aa 	aa日日b	a	acd a 	a		日b 日 cd acd cdcdaba ab cdcdab	cdab'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! gk
call add(g:r, Where())
execute "silent! normal! A日\<Esc>"
call add(g:r, Where())
execute "silent! normal! 79\|a日本\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=…
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日日日	bcd日日cd	 cdcd 日a日b	bcd日	bb	bcd	b	 a	a	a  日  	日日b a cd	baa  日cd日cda  日	日 日b日cd		日	日acd cdcd	a	cd 日 acd 日 a日 日日	acdcd日cd', 'b	b	 		 ab		日 日 ab日b	b		cdbb cd bb			 日ab日cd日	日	日aaa	aa日bb		a日日aa	日	b	 b	 	日 		 b'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
execute "silent! normal! A日\<Esc>"
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=…
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日bcdcdb	a	a日 a	abcd aacda 	b  日abb	日a日', 'b	 cd	a 	a'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
execute "silent! normal! 80\|ix\<Esc>"
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
execute "silent! normal! 79\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! 79\|ix\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bcdaacd 		b日cd  aabcd日cd日a 		cdbacdcd	acd', '日	b 日	b	日aacd	b	ab	bbcdcd 	a b 	cdcdcd'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
execute "silent! normal! 80\|ix\<Esc>"
call add(g:r, Where())
silent! normal! 30l
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=->
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cda	b	', ' 日acdcda'])
vsplit
vertical resize 8
let g:r = []
normal! gg0
silent! normal! 3gk
call add(g:r, Where())
execute "silent! normal! 81\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! o\<Esc>"
call add(g:r, Where())
execute "silent! normal! $ax\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=…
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' cd		a日cd	a bb 日 	cd 	日aa日b日	cdcdcd日日acd b	bcdab 日b	a日aa  日 bcd	a日	ba cd		cdcd ', '   日	日	a	日 	bcd	日	 ab a cd	cd日aa 日a	abcd日ab日日cd	bcd	a abb	日cd日b	cd日b 日bb			a 		 a	a b   aa	日	日a	cd日日b 日日  	日 a cd日bbcd	  b'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! b
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
execute "silent! normal! o\<Esc>"
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日日ab cd	日a cd	 ba日cd	b日	bcda 日bcd日cd a		日bbcd  cd	acdaa 	acd	cda 	b	bcd	acd日acd	abcd 日 bb	日a日ab日 acd	日cdcdabb cdcdcd日abb 	日	 日 a ab日cdba a	b日 	 cd bcd   cd日	a	', 'bbbcd 日日	日 	 a b  	ab 日	日	日bb 	bbaa日	 日 bcda	acd 日日	cd	bbcdab	a日a	a日日b日bcd日 	a  '])
let g:r = []
normal! gg0
execute "silent! normal! 79\|a日本\<Esc>"
call add(g:r, Where())
execute "silent! normal! 0iy\<Esc>"
call add(g:r, Where())
execute "silent! normal! $ax\<Esc>"
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['			 a 		a	 cdb ba	 日	日	日日日 日cdcdcd		日 日	cd 日cdbbb 		abb acd日bcdcd	cd	bcdcdcd		bb', 'a日		cdbcdcda 	a  bb		a a日aa	bbbcd bb 	 日日	 		aababa	 日	cd日	cd日b日日cda日		 	cd 	日'])
let g:r = []
normal! gg0
execute "silent! normal! 81\|ix\<Esc>"
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=abcdefghijkl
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['abc'])
vsplit
vertical resize 8
let g:r = []
normal! gg0
silent! normal! 4gj
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
execute "silent! normal! $ax\<Esc>"
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	b	a日cdcd	', '	bcdacd '])
vsplit
vertical resize 8
let g:r = []
normal! gg0
silent! normal! gj
call add(g:r, Where())
execute "silent! normal! o\<Esc>"
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
execute "silent! normal! $ax\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=>>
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['a日	a  日cd	 b b	cd', 'ab日 bacd日b	日cd  	cdbb日日cda'])
vsplit
vertical resize 8
let g:r = []
normal! gg0
execute "silent! normal! gJ"
call add(g:r, Where())
execute "silent! normal! o\<Esc>"
call add(g:r, Where())
execute "silent! normal! 0iy\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ba bb日cd日	b cda ba cdaababa日	cdab日bacd	b日acdcd 	a日a bcd日cdcdcd				 日 cd日acd	bb	a', '	cdbcd		a日cd日日日	b  	b 		a bbcd	 b日日bb '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! G
call add(g:r, Where())
execute "silent! normal! gJ"
call add(g:r, Where())
execute "silent! normal! 79\|ix\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=abcdefghijkl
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日b	cd  baa	 b	日a cdacd	a  b	aaacdcdcd 日	日	', ' abab日aaa日	a	日cda日	 	abb	cdcd	bb日a日日bacd日'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! G
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
execute "silent! normal! 79\|a日本\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=>>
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['a 日 日日	日 cd', ' b   abcd	bab'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
execute "silent! normal! 3x"
call add(g:r, Where())
silent! normal! 0
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=abcdefghijkl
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cdbbaa		cdba	abcd日	 b 	日acdaba 	 a		日  ab', ' cd	abb日日	b  日 b日cd a cda  				 	aa		 日日 cdcdb  b 			cdcdcd babacdb	日  b	  bbb	'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
execute "silent! normal! A日\<Esc>"
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
execute "silent! normal! A日\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=abcdefghijkl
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['abc'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
execute "silent! normal! 80\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! 79\|a日本\<Esc>"
call add(g:r, Where())
execute "silent! normal! 81\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! 3x"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=->
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日日cda日cdb a日abaaa日	日ab 日 b 日日 cdacd 	a	', 'cd日日acd	cd日日	b	b	aabb	bcda日cdcda	cd bb	 	 b日	 bcd  b日a 	acdaacdcdbcdcdb	abbacd日'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
execute "silent! normal! 79\|a日本\<Esc>"
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
execute "silent! normal! 80\|ix\<Esc>"
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=…
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日ab b日a cdb a 	b cdcdb 日  	 cd	acd日bba  ab日		a	cd	cdb	bacdcd日	cdcdb日	日日cdb  b		日 				日日b日cd bab bb	cd	cd日bcd	cd	  bcdcdcd日日	aa    	cdb	cd		日bacdb 日cd		日 		b	', 'cd	bb日b	a 	cdb日日bbcd日cdcd a		 bcdb	 日	  cdcda日		cd日日cda日bbcdcd	 b日日ab	a日  cdcd a 	'])
let g:r = []
normal! gg0
silent! normal! gj
call add(g:r, Where())
execute "silent! normal! gJ"
call add(g:r, Where())
execute "silent! normal! 0iy\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=->
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ba   	日cd日 	cd', 'acd	ab  	acd b 日	b b日a '])
vsplit
vertical resize 12
let g:r = []
normal! gg0
execute "silent! normal! 79\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! o\<Esc>"
call add(g:r, Where())
execute "silent! normal! o\<Esc>"
call add(g:r, Where())
execute "silent! normal! 0iy\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=12345678
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日cd日bacd日	日日 cdaab	日 	 日 a	acd	cdacdcd', 'a	 	cd	baabcdcd	日ba	a	'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
execute "silent! normal! $ax\<Esc>"
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=->
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cd	acda	 b	cdbcd日a', '日日a日	abcd 日cdacd	cd日 日日日bcdb日	bcdb	bbabcd'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
execute "silent! normal! gJ"
call add(g:r, Where())
execute "silent! normal! gJ"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=abcdefghijkl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['abc'])
vsplit
vertical resize 8
let g:r = []
normal! gg0
silent! normal! g^
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
execute "silent! normal! 3x"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=abcdefghijkl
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' 日b		cd日 cdb a	日	a '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
execute "silent! normal! o\<Esc>"
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['a日		b日 日日		b	日	cda ', ' ba	 	日		cdb	ab	cdcd日 日cdcd 日bcd日aaa	'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! k
call add(g:r, Where())
silent! normal! 30l
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=->
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aaacdbb			cda	a 日cda	 cdab cdcd 		cdcd', 'ba	日aaa	b  cdb日acdcd acdaacdacd	b日b 日日cd'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
execute "silent! normal! $ax\<Esc>"
call add(g:r, Where())
execute "silent! normal! A日\<Esc>"
call add(g:r, Where())
execute "silent! normal! A日\<Esc>"
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
execute "silent! normal! gJ"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['b日bacd', 'cd 	cd'])
vsplit
vertical resize 6
let g:r = []
normal! gg0
execute "silent! normal! 3x"
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
execute "silent! normal! gJ"
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['b a 	cdcdbcdbcd  	b aacd  	cda	bb日日	a日日	日	日a日ba	日cd	ba日日b日cd	  bcd		a			日aaa	aa	', '日acdcd日	日cd日b	cdcdbaa日acdcd日b bb	日bba cd	baa日bcd日bb 	cd日aacda	日cdcd 日cd	日bacd	cdb'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
execute "silent! normal! o\<Esc>"
call add(g:r, Where())
execute "silent! normal! gJ"
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
execute "silent! normal! o\<Esc>"
call add(g:r, Where())
execute "silent! normal! 79\|a日本\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  b bcd bcd日b	 cdcda bab bcda	a日b  acdcda日cdbbacd日ba 日 b日cd  bb日cd	cdaaaa 				 日 b	b 	cd  日a日日b日b 日日a日a 日日日b日		bcd日cdb	a a		日日	cd日acd	cdcdb日	日 	日a a	cd日b日	abcd日', '日	a	a日b日	b	bcd	 bacd	 cd aacd a日日acd日	日cd		cdcdbcd日	 a 日  a日ab	 	日bba	日cd a日cd日日a a cdbabaaabbcdcd  a日日日bb日日	b日cd日cda 		 日日	b	a 		cd	 日cd日 日日cda			cdb  bcd	acd'])
let g:r = []
normal! gg0
execute "silent! normal! 79\|ix\<Esc>"
call add(g:r, Where())
silent! normal! gg
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  日bcd', '	日bcdcdcd日a	 		baabba	a	日 '])
vsplit
vertical resize 8
let g:r = []
normal! gg0
execute "silent! normal! o\<Esc>"
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
execute "silent! normal! 79\|ix\<Esc>"
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=ab
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cdacdaaabb日	cd  日b		cda日 ', '	acdcdba	日acd	'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
execute "silent! normal! o\<Esc>"
call add(g:r, Where())
execute "silent! normal! 3x"
call add(g:r, Where())
execute "silent! normal! 79\|a日本\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=12345678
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cd	a		acd	abcdab	 b	日日b ab 日a 	a日cdcd	cd', '		b	cda日b  日cd a	cd a日a b	 b	日 	a日bcdbbcd	'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
execute "silent! normal! gJ"
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['b日ba aaa 	bcd 		 a	cd日日aaaacdaaa ba	cdb', 'bcd  	acd日 bbbaa日bcdcd'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
execute "silent! normal! o\<Esc>"
call add(g:r, Where())
execute "silent! normal! o\<Esc>"
call add(g:r, Where())
execute "silent! normal! 3x"
call add(g:r, Where())
execute "silent! normal! 80\|ix\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=->
set nu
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['b	ab bcd  bcd', ' 日cdcd 	b  '])
vsplit
vertical resize 6
let g:r = []
normal! gg0
execute "silent! normal! 79\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! 0iy\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=abcdefghijkl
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['acdcdb日bcd日	cdcd日cdbcd'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! e
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
execute "silent! normal! 0iy\<Esc>"
call add(g:r, Where())
execute "silent! normal! 79\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! gJ"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' babcda日	 	日 acd	acd', 'aa 日cd cdbbcd日日bcdacda cdbbcdcd  日    	cd'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! gk
call add(g:r, Where())
execute "silent! normal! gJ"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=ab
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	ab日 日cdcdbcd 日a	a	日	日b日cd	b日cdcdaaba	日日b日	 cda	bb日cda cd日cdb	b日	cdbaab	日bbaa ', ' cda日aacdaaa日a cdacd b日cd a	a日	a	 acdbbb cda日cdcdcdb日	日	日baa日cd日	aa b	日acd日	日b日	a	ba ba日日日 b	b	a日	bcda日日 ba日	abcd	 日日日	b日日ba		abb	日日日日	cd		b	 日 ba日cdbcdcd	日  a日	'])
let g:r = []
normal! gg0
silent! normal! gM
call add(g:r, Where())
execute "silent! normal! 3x"
call add(g:r, Where())
execute "silent! normal! $ax\<Esc>"
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=…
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' 日cdb日cd', 'aba日b bb日cdcdbcd	'])
vsplit
vertical resize 8
let g:r = []
normal! gg0
silent! normal! 0
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
execute "silent! normal! o\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=->
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bcd	  日', 'baa		日'])
vsplit
vertical resize 6
let g:r = []
normal! gg0
execute "silent! normal! 81\|ix\<Esc>"
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
execute "silent! normal! 80\|ix\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=…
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	 cd	日 	b  cd日acdcd	', '日日	a 日'])
vsplit
vertical resize 6
let g:r = []
normal! gg0
execute "silent! normal! o\<Esc>"
call add(g:r, Where())
execute "silent! normal! 3x"
call add(g:r, Where())
execute "silent! normal! 0iy\<Esc>"
call add(g:r, Where())
execute "silent! normal! gJ"
call add(g:r, Where())
execute "silent! normal! $ax\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=abcdefghijkl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['a	日 cdbabaaa 日日		日aaa 	 	 	 bcd日	b	cd		cd', 'acd	aa日bcdbcda	bbcdacdcd	 a	acdb		cdcdcd  	ab		日 cd bcd aa  日cdcdacd bb	bcd cda'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
execute "silent! normal! A日\<Esc>"
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
execute "silent! normal! 80\|ix\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=…
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  a日日 	cd日 日	日日		b aa cd日	 日	日 cd日	日acdabb日 bacd日cd	a日b日cdb	 cd	  cdcd日  bbbb', '	日日		日	日	 a日日	日bcdcd	日ba	b日日ba	cd		a日日b	a	acdcda	 cdba		a	 	cdb日日ba  bbbcd日a日a日cd'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! gj
call add(g:r, Where())
execute "silent! normal! 80\|ix\<Esc>"
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' 	 cd 	cd日 	cd 			', 'cd 			日bacdb日	bcd	baaabacdb cdaba	b  '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
execute "silent! normal! 0iy\<Esc>"
call add(g:r, Where())
execute "silent! normal! 79\|a日本\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=>>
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['acd	baa日	日		aaa 	a日cd日日cdacdbb	 日日	cd	', ' b	 		日 cdab 日acd	日cd'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
execute "silent! normal! $ax\<Esc>"
call add(g:r, Where())
execute "silent! normal! 79\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! o\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=12345678
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['acdbb	cd日a b 		cd日cd', '日a 日bb	日cd	b日b日cdb cd'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
execute "silent! normal! 80\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! gJ"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=12345678
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['		b	日bcdcd日acda	 	aa日'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! g$
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
execute "silent! normal! 80\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! 81\|ix\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=12345678
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['abacd 	acd	b日bab日b   日bcd日	cdabbb a日日			cdbcda日 cdcd	cd 日  a 日 日日cd a	日	 acda日日b', 'cd日b日b	 	日		cdb日acdbcdcdb	b  	 	aab cd日a	cd'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! 0
call add(g:r, Where())
execute "silent! normal! A日\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['abbaaa	 cd', ' 日	cd aa日b'])
vsplit
vertical resize 8
let g:r = []
normal! gg0
execute "silent! normal! gJ"
call add(g:r, Where())
execute "silent! normal! o\<Esc>"
call add(g:r, Where())
execute "silent! normal! 81\|ix\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=…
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['b cdaa	cd日日ba日babb日	abcdcdcd日 日cdbbbcdbcd	', 'b cdcd日cdcdabba b a日b日cdbbcdbcda  日 a日acd'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
execute "silent! normal! $ax\<Esc>"
call add(g:r, Where())
execute "silent! normal! $ax\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['			b b日 	cdcd  	', 'cd日cdaacd'])
vsplit
vertical resize 8
let g:r = []
normal! gg0
silent! normal! j
call add(g:r, Where())
execute "silent! normal! 0iy\<Esc>"
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
execute "silent! normal! 80\|ix\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	a b 	日cdba cd	ba	日 b	', ' 日cdacd日ba日日b	a	cdcdab 	b 日cdabcd	baa'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! 3gk
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' 日			 b		a	b', '日	日a	cdcda'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
execute "silent! normal! 0iy\<Esc>"
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
execute "silent! normal! gJ"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' cdb	日 abcd  	bcd	cd	b	cdb日ab  a日cd日cda日	cd	aacdcdcdbabb	 b ab	 cdb日b	acd日b 			', 'cd 日cdcd	 	bcdb日bb  	日	日日	 日cd	bcdb ba'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
execute "silent! normal! 3x"
call add(g:r, Where())
execute "silent! normal! o\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=->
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  日日日cdb b  	', 'b cd	 	cd日ba	日日cdcd 日日bcda'])
vsplit
vertical resize 8
let g:r = []
normal! gg0
silent! normal! w
call add(g:r, Where())
execute "silent! normal! 80\|ix\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=…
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	a	日a日b  cdb	  日日cd	日b cdba日cd		b 	  ', '日 bcd cd aa 	bacda	日b'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! w
call add(g:r, Where())
silent! normal! 0
call add(g:r, Where())
execute "silent! normal! gJ"
call add(g:r, Where())
execute "silent! normal! 0iy\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=->
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日b日cd cd日日日日bab日	bcd bbcdcd日 bcd日日日		aa日日日	a日ba b日b	a cd日日	日	 abcd cd	bcdbb	cd 日	b cdbcd 	 日a日cd 日cd日cd日 	 a日b日b 	acdb	cdcdbcd	bbacd  b日日cd 	 a日bb b日bbb 日	aa 日日cdb	acd日日bcd 	ba日  	cdcd	a 	 b	a 日 a日cda日cd cdcd		aacdbb	日b  	日	 日日a日	 bbbcd	b	 日a', '日ab	b	a	ab 	 a b	  a	ba日	cd日abb日bcdbb日cdcda日		a日b 	cd bb 		abbbcda	cdbb日a	 acdbacd'])
let g:r = []
normal! gg0
execute "silent! normal! 3x"
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
execute "silent! normal! A日\<Esc>"
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=12345678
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' 日日bcd日 cd    b日日 b		abcdbcd日b	日cda日b', 'cd	abbab bcdbbbacdb  b日acd日日日b	日b日	b日 b日 '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! gk
call add(g:r, Where())
execute "silent! normal! o\<Esc>"
call add(g:r, Where())
execute "silent! normal! 3x"
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=12345678
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' 	日		aacd	 	b'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
execute "silent! normal! 79\|a日本\<Esc>"
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日	abbbbb a cdacd 	 aa日ab 日	 a   	cdaa 	cd', 'a  acdcda	b日	a cda cdb	cdcdb日acdcd	 cd 	a日cdbb b日acdba日日a cd		cd	日	 a日cd		 	acda	aaa	cdbaa日cd	cd ba	 ab	b日cd日 a 	 	日cdcd		'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
execute "silent! normal! 79\|a日本\<Esc>"
call add(g:r, Where())
execute "silent! normal! 81\|ix\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=ab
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cd日日 	bbbcdbbcda  cdb日 ', '	cdbbcd	aab 	cd	ba  a'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
silent! normal! gk
call add(g:r, Where())
execute "silent! normal! 79\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! 79\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! 79\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! 0iy\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=12345678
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cd					a acdbb cd b 日b	cd 日ba	aa	 aa日b日abcd 日日aa		b cdcd日日bcdcd日 日b	日acd日b	cdcdcd', 'b	abb		a	cdacdcd	 b	日a 	日 日日cd	babbb	 aacd	 cdabb	 bacda日b	cdbcdcd	cd日cd日cdcd	 ba	'])
let g:r = []
normal! gg0
execute "silent! normal! gJ"
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbcdcd		日	cda		a bbba	a cd日日日cd日	cd日cdab日bb	日日aa	cd	b	日cdaab	 cd  a日cd 日a 日b	baa', ' cd cd	acd日cd acd	cd日ba	cdbb	ba   babbcdcd'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! G
call add(g:r, Where())
execute "silent! normal! A日\<Esc>"
call add(g:r, Where())
execute "silent! normal! 79\|a日本\<Esc>"
call add(g:r, Where())
execute "silent! normal! gJ"
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=abcdefghijkl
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['abc'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
silent! normal! 30l
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=+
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日	日 ba日cd', ' a	bcdb日 a日baa日	'])
vsplit
vertical resize 8
let g:r = []
normal! gg0
silent! normal! gM
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
execute "silent! normal! o\<Esc>"
call add(g:r, Where())
silent! normal! 30l
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=->
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['acdcd		日cd	  日abaaa	  日a	b bb日cd日  		b', ' 	 日	日aba	bcdb	a 日b日b日cda日aabb	cdbcdcdb 日		a	 a日		a	日日日acdb cd日	a 日日	 日cdbcdbb b	'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! e
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
execute "silent! normal! A日\<Esc>"
call add(g:r, Where())
execute "silent! normal! gJ"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=12345678
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日cd日aaa		日	日acd bacd	ba	bbacdbbbb日 cd日b	日aacdcd日a日	cdb 	baa cdbcd	bbab	cd日日日 	日	b', 'a cd		a日b	cd	a日bbcd	cdab	  	aab日cd a 			日日日 a	b b日cd bb日baababb 日  日	 a		日日  日	cd 	 b日bcdcd 	aaba		日		日bbb		日		日日bcd cd	日cdaaab日cd	 日cd cd 日cd	cd日cdcd	 acdacdcd		ba	 	a日		a日	日b 日cdcd	 		b	b	日baab 日cdb bcdcda a日cd acd日	 a		aab日cdcdb  a日日cdcd	b'])
let g:r = []
normal! gg0
silent! normal! gj
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aacd		 日日 cd ', 'aacd cdcd日 	日  	 		 日a日cd cd	日 	 	日	b	'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
execute "silent! normal! 81\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! 79\|ix\<Esc>"
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
execute "silent! normal! $ax\<Esc>"
call add(g:r, Where())
execute "silent! normal! 81\|ix\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=ab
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日日日bb	', 'cdba	日日cd'])
vsplit
vertical resize 8
let g:r = []
normal! gg0
silent! normal! 10l
call add(g:r, Where())
execute "silent! normal! 80\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! $ax\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=…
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['		bb  日	 a 日cdbcd	b	', '				aa日日 ab  b bb	cd		 日	 日cd日aa	日   日	a'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! gj
call add(g:r, Where())
execute "silent! normal! 79\|a日本\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日b日cd	', 'b日b日	cd'])
vsplit
vertical resize 8
let g:r = []
normal! gg0
silent! normal! g$
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
execute "silent! normal! gJ"
call add(g:r, Where())
execute "silent! normal! 81\|ix\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aa	baaba 	cd	abcd	cdb	日abcda日日	b日ab				 	日	bb		aa日日	cd 日	cdb	cd日	ba bab 日b a cd  ', '		  baabbcd	日bbab b日 cd	  a日b 		a aacdcd'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
execute "silent! normal! $ax\<Esc>"
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
execute "silent! normal! 79\|a日本\<Esc>"
call add(g:r, Where())
execute "silent! normal! 81\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! 79\|a日本\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日	日bcdcd	 cd	a  cd	b', '	cd cda  日日 b	ba  b  a  	a	日日日 cd日 日 '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! gM
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=…
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cdaa  cd	a日cdacd	a	a 	 acdb日		日baa日bcda 日	 b  	bb	 b		bb bcd 日日bba日bcd	a日	bbcdcdb日bb日a日a日   	bacdcdb  bb日	日a	abacda日日 cdb	', 'bb日cd  	 日bb	aa aacd a	a acda		  cdcd日日日ab日aacdacd 日acdb cdb 		日cd  b a	 日cdcdbcd'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
execute "silent! normal! 81\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! 3x"
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['a日日cd abba		aa	b日b a	 日	日cdaa	a	cda	 bacdb', '日b	ba	日		cdaaa	abaa日bcd 日b 日 cd 	cd	b	 aa'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! 10l
call add(g:r, Where())
execute "silent! normal! 80\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! 81\|ix\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=12345678
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['abc'])
vsplit
vertical resize 6
let g:r = []
normal! gg0
silent! normal! G
call add(g:r, Where())
execute "silent! normal! 79\|ix\<Esc>"
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['a日cd 	cda日cdcdaa 日', ' b 日	cd bab			acdcd'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
execute "silent! normal! A日\<Esc>"
call add(g:r, Where())
execute "silent! normal! 79\|ix\<Esc>"
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=abcdefghijkl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['abc'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
silent! normal! w
call add(g:r, Where())
execute "silent! normal! 81\|ix\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aaa日a	a  ', 'ab bb日 日日a	b日'])
vsplit
vertical resize 8
let g:r = []
normal! gg0
execute "silent! normal! $ax\<Esc>"
call add(g:r, Where())
execute "silent! normal! 79\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! $ax\<Esc>"
call add(g:r, Where())
execute "silent! normal! $ax\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' cd	日cdaa b	cd cda日b', 'acdcdcdaa	 a日cd b日bbcdb日 a	b	a日bcdba 日b'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
execute "silent! normal! $ax\<Esc>"
call add(g:r, Where())
execute "silent! normal! 3x"
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
execute "silent! normal! 79\|a日本\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=->
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['a日	b 	bcd	aaacdcd日cd			日	b  b日日b b日aa日bcd			 日	 bcd日	b	aba	abab  a	日a	aaa  	a', ' a		  bb日日 b日 cdaacd日 bcdaa日日b日		 cd bb  日ab日cdcdb日日 a 日			cdbb cd a 日a 日a	cda	日acdcd 		bcdaabcd日cdbba	b	日	bab  a日	cd	b日日日'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! gg
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
execute "silent! normal! 81\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! 3x"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=12345678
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['abc'])
vsplit
vertical resize 6
let g:r = []
normal! gg0
execute "silent! normal! o\<Esc>"
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=12345678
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	日b bcd  acd日acd cda日 a 	cdbcdcda日日 	cda日cda	日bb bacdba日日	a	ab 	bb日 babcda日  cd cd', '	cdbba日b日cdb日 acd	cdb日a日	日 abbb cda日a 日cdcd日b	 	acdbb	日日 bacda 	 b日日 	 cdcdb bcd  	a  abb	cd日日日acd日a  	cdaa		cd	 ba	aa a日	acdcdb日bb	cdabb			cd日cdb日日	 	ab b	b'])
let g:r = []
normal! gg0
silent! normal! 100l
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=ab
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['a	日bab', '		b日aa日cd'])
vsplit
vertical resize 8
let g:r = []
normal! gg0
silent! normal! gM
call add(g:r, Where())
execute "silent! normal! A日\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=abcdefghijkl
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cdbcdbacd日日cdcdb	 	cd'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
execute "silent! normal! 81\|ix\<Esc>"
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=12345678
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['a日日日日 cd日cdab	日cd	b日	 cd日a  日cd		 bcda	b', 'aa  cd日cdcdb cd日a日cdbab  a  cd	cdcd	ba	  acdbcd baa日日acd 	b	ab日acd 日日 日ab日	b日 bbcd	cd	ba	 ba	a日 	日日 	b 		cd日b	日a日日bcdcdba日'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! $
call add(g:r, Where())
execute "silent! normal! gJ"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=…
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' bcd 	bcdcdbb日aaa日a	日aa		日 日	aaacd bcd	 日aabb a		a	a		 	日cd日cdb	cd	 aa日a	bacd	b 日aba日日cd日cda日cdaa日日acd cdcda	日acd		cd    bcd日b	a	acd	a ab日	 bcdcd日acdcdcdb日b  			', 'cda		cdb日  a日	日	 日acdaaa	 日 cdb	 cd	b日b日b	cdcdb日日cdcdbbacdbb	bbb			日	b日cd日abb		日bb		日日	b a	日cdaa b	cd  b	aa b日abcd		cd a 	bb日	a日	cdbb	 a	cda		cdcd 		b 	abcdaaa'])
let g:r = []
normal! gg0
silent! normal! e
call add(g:r, Where())
execute "silent! normal! 79\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! 3x"
call add(g:r, Where())
execute "silent! normal! gJ"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=…
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日 a	日 cdb日日abb cda	日b日cdacd日	 	ab			cdb日 aaab	日日a日	日 a cdb日abb	日	日b日 	cd 	a 	a日a 日	aa日	日b 	日bcd日cdaab日ab	bcd	日bb日a acd	cd	b日cdacd	b日a	  acd日cd日bbbb			bcdb日aa	b日', '日日 				 cd	abbb	b ba日a  	bcd	日日日  日cd  cda日	a日 日 	cd日a	 a acdcda		b 	日a日a	bcd日  '])
let g:r = []
normal! gg0
execute "silent! normal! 79\|ix\<Esc>"
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=12345678
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['abc'])
vsplit
vertical resize 6
let g:r = []
normal! gg0
execute "silent! normal! $ax\<Esc>"
call add(g:r, Where())
execute "silent! normal! 79\|ix\<Esc>"
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
execute "silent! normal! 81\|ix\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=…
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bb		日 cd  aa日 日  cd日acdcdacdcd	abb 日日 acda日 acd bcd	 cda日cdb cdb	日日cd 日 cd	 日cdcdb日cdabab	日日日cd日cd	bbcdaa日 abbcd			cd			日日b		日b		cd 	日aab acd		 	b日	b	cdb 	 	cd	', 'cd日bbbacdaa日日cd cdbcda	日	acd 日	 	b日aacd cdba	 abbacd 日a	 cda日a 日cdcdacdcd aa 日 aa 	bbb	日aaab日日abb日日a	日bcd   bcd日日	a 	 bcd	cdcd aaa cd日 cda 	cdcd日 	日日	  	 日 cdb  日bbbcdbbb bbcdcd	ab 	日a  日 日aabacdcd 	日 cdb日acda日	cd	日 日cdbcdbcd日 abcdcd 日cdacd日cd'])
let g:r = []
normal! gg0
silent! normal! 3gk
call add(g:r, Where())
execute "silent! normal! 3x"
call add(g:r, Where())
execute "silent! normal! 79\|a日本\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=…
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	cd	 日日	cd日a日 a日日	日b acd', '日 	cda	b	日 cd'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
execute "silent! normal! 0iy\<Esc>"
call add(g:r, Where())
execute "silent! normal! gJ"
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
execute "silent! normal! 0iy\<Esc>"
call add(g:r, Where())
silent! normal! w
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=…
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['b	ba	a babb	 	acd日cda日日	a	日		bab日cd acd	 cdacd		cdcd日日acd日aa	日a日b b日 日	b	a日ab 	a cd	cda 日b cda a日a日cda		 acd		acd日cdb日bbacdcd 	acdb日b  a 日   日 b 	 cd bacdb		 b b', '	abacd日	cd cdbcdb	cd  日a		a	  cdb		日ba日 cdcdbcd cdacdb	cdb	 b b	日 	a日acdcdb	 ab b  bbcd日	bbcd			日		日日b	b  日b日cdcdba日 a日		b	b	日 	b cd	 日cdba		日abacd日日日bbcdcdb'])
let g:r = []
normal! gg0
execute "silent! normal! $ax\<Esc>"
call add(g:r, Where())
execute "silent! normal! 80\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! 80\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! 79\|ix\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=…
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cd 	b日a	日日日	b	aaaaa日', 'ba日 b 日日cdb	baaba	日'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! 3gk
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
execute "silent! normal! 79\|a日本\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=…
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	cdb日	aa cd  	日a ba	 cdab 	cd 日日a 日cda日cd	cdcda日				日ab	  			日	ba日b   aa  b  bcd', '日	cd aa日cd 	日			bab日b	日日日baa日ab	 日 a日 a'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! gm
call add(g:r, Where())
execute "silent! normal! 81\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! A日\<Esc>"
call add(g:r, Where())
execute "silent! normal! o\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=ab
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	bcdcd	cd ab 日日日b	cd b 日', '  日	  cdbcdb'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
execute "silent! normal! o\<Esc>"
call add(g:r, Where())
execute "silent! normal! 3x"
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=…
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['a日cda日cdba ab cd日cd	日 a	 日cdcdb日 b日日	bbcdacdcd   		日	 日bcdacd日 	ab日a	bbcdcdaa日a acd', 'b日bcd日	 cda日日acd	 a	cdaacd	a 日	b	日a	cd日cd日b	日日bacd日b日a日日	baacdaba  cda 	ab日 abb '])
let g:r = []
normal! gg0
silent! normal! g0
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
execute "silent! normal! A日\<Esc>"
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=…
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日ba bb bb', 'b  bcdcdbb日cdbcd bb 			a日b'])
vsplit
vertical resize 8
let g:r = []
normal! gg0
execute "silent! normal! 79\|a日本\<Esc>"
call add(g:r, Where())
execute "silent! normal! 81\|ix\<Esc>"
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=12345678
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	 cdcd		cd  acd日日b', 'b 	日		a	  	日a日	日bcd 	bb	acdba	cd cd日 '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
execute "silent! normal! 79\|a日本\<Esc>"
call add(g:r, Where())
silent! normal! gg
call add(g:r, Where())
execute "silent! normal! 79\|ix\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	b日 a	', ' 日日cda  b'])
vsplit
vertical resize 8
let g:r = []
normal! gg0
execute "silent! normal! 80\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! o\<Esc>"
call add(g:r, Where())
silent! normal! 10l
call add(g:r, Where())
execute "silent! normal! 3x"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=abcdefghijkl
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['abc'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
execute "silent! normal! A日\<Esc>"
call add(g:r, Where())
silent! normal! gg
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=12345678
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['abc'])
vsplit
vertical resize 8
let g:r = []
normal! gg0
execute "silent! normal! gJ"
call add(g:r, Where())
execute "silent! normal! gJ"
call add(g:r, Where())
execute "silent! normal! $ax\<Esc>"
call add(g:r, Where())
execute "silent! normal! A日\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=abcdefghijkl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['abc'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
execute "silent! normal! gJ"
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
execute "silent! normal! 80\|ix\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=abcdefghijkl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  日日cdcd b日日		b日a日	a', 'bcd cdcdb日aabb	bcda'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
execute "silent! normal! 3x"
call add(g:r, Where())
silent! normal! 30l
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
execute "silent! normal! 80\|ix\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=…
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日	bb	日bcdba 	 	a	ba 	b日	 		日cd	a bb aa   b', 'a		aacdcd日	cd cda	bb ba日cd cd	cd日bcd	日  b	 日cd cdb 日a日babbab b 日  cd 	aa日	 a		a 日'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
execute "silent! normal! 81\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! 81\|ix\<Esc>"
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cdb	cdcd	 a	bbb		日cdb 日日 a	日 cdb cd b日日日日bcd日b	cdacdaa	cd cd	日cdbcdbcd b日 acdb日a日aa日a日a日b	cdacd日ba日b	日日acd	acdba				 a	bb 日	cd cd日cd	b		ba日 bbb日日日ab	日cdb		cd日b	cda cd	cdacda日acd aba  		cd日日b 	cd	bcdaa日日日	cdb日日  abcd  b日日cdacdb cdcdbbcd日a	cd 日', '日	日 日ba cd aa日 cdcdaabcdb 日a		bb ab a  	 	ba	b	cdbbcdb日	bcd	日bcdb日b 日		cd日a 		acd a日 cd	日	a  cdcdcd日	  b日	 acd日bbcdcd  bbcd b日 bacdcdcda	cd		baba 	cdb  日日cda 日'])
let g:r = []
normal! gg0
silent! normal! gj
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=…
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	bacdbcd	cd', ' 日 cd日  '])
vsplit
vertical resize 6
let g:r = []
normal! gg0
silent! normal! g0
call add(g:r, Where())
execute "silent! normal! 80\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! 0iy\<Esc>"
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
execute "silent! normal! 79\|ix\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=ab
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日 	  	bb', '日 a日b'])
vsplit
vertical resize 6
let g:r = []
normal! gg0
execute "silent! normal! 80\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! 3x"
call add(g:r, Where())
execute "silent! normal! 3x"
call add(g:r, Where())
execute "silent! normal! 79\|a日本\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日	cd日acda cd	cd 日	日	日 bb bab	日	cd				 a ', '  	日日	bcda aa日 日a日a	 	cdacd日 a		baacdab'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
execute "silent! normal! 79\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! 81\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! 80\|ix\<Esc>"
call add(g:r, Where())
silent! normal! j
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=12345678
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['abc'])
vsplit
vertical resize 8
let g:r = []
normal! gg0
execute "silent! normal! $ax\<Esc>"
call add(g:r, Where())
execute "silent! normal! 79\|ix\<Esc>"
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
execute "silent! normal! 81\|ix\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=->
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' 	b	cdaaa 		日cd', '	  日 cd日		cd	'])
vsplit
vertical resize 8
let g:r = []
normal! gg0
silent! normal! gj
call add(g:r, Where())
execute "silent! normal! 80\|ix\<Esc>"
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
execute "silent! normal! 3x"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=12345678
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	bbaaa	日cdaabcd cdaaaab日bcd 	a cdb 日日	cd b日cd	 bb	b 	日acdcdcdcdcd cd日b b日	cdcd日 cd	 cd	日b		b日日	日	cd 日bbcda	cd 日cdaacd日cd日 bcdbcda bbacdcdcd	cd cdcd		 cd日bcd 日 日', 'a bb  acd日	日日 	abb日日cdcd	日bcd  a	cdcda日日日日cdacd日	 cdb日  	日cd	bcd日日cd	b 	cd 	 b日ab日cdaacdcda abcdcdcdacdbacdacdcdcdcd  b日	cda 	bcd	日a日cd 	日	cd	a日a	日日 日日 b日 cd日a日a'])
let g:r = []
normal! gg0
execute "silent! normal! $ax\<Esc>"
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=ab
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日cda日cdcd', '日	日cda'])
vsplit
vertical resize 8
let g:r = []
normal! gg0
execute "silent! normal! A日\<Esc>"
call add(g:r, Where())
execute "silent! normal! 79\|a日本\<Esc>"
call add(g:r, Where())
execute "silent! normal! 79\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! 0iy\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=…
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bcdcd bcd', 'b日		日日	'])
vsplit
vertical resize 8
let g:r = []
normal! gg0
silent! normal! 3gk
call add(g:r, Where())
execute "silent! normal! 79\|ix\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=ab
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	 日日	cdaa aacd	 bcd日日ba日  cd bba a		cd', '	日bbcda	日a	aab	acdacd'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
execute "silent! normal! A日\<Esc>"
call add(g:r, Where())
execute "silent! normal! 79\|ix\<Esc>"
call add(g:r, Where())
silent! normal! 30l
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=->
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' 	cdbb 日'])
vsplit
vertical resize 6
let g:r = []
normal! gg0
silent! normal! G
call add(g:r, Where())
execute "silent! normal! 79\|ix\<Esc>"
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
execute "silent! normal! 0iy\<Esc>"
call add(g:r, Where())
execute "silent! normal! $ax\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=ab
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aa	日	 a		a日cd日	 a aacdcd	 	日cd		   cdab日cd日	日a日 cd  	 	 bbbcd	cd	acd 日cdba	cd	  日bcd  a日cd  	 日cdb 日b	ab	b cdcda 	a acdaa日日 	 	ab日  aab 日cd  	日日abb日a 日b a日bcd', '日  日b		cd	b cd	cdb日cd日 	ba日a  b  日	 日acd	日	a  aa日abcd  日aacd 		 bbaacdcd 	abcdba  b cdcdba b日b	cd日b	baa 	b 日	bcdbcd	日日	 		cd	acda 日 日b日cd	日acdaabb b 日aa ba	 cd 日aa日日  	b		ab日日日  bb日b	b日cdcdcdcdbabb 	abcd日  日a 日bba b日cd 日日	bcd日	b 	abbb cda	aa日'])
let g:r = []
normal! gg0
silent! normal! 60l
call add(g:r, Where())
execute "silent! normal! $ax\<Esc>"
call add(g:r, Where())
silent! normal! e
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cdcd日b bbb日日日cd	bcdb 日bcd	日abacd日cd 日', 'cd ab 日日acd日b日aacdbbcdb	 cdb日cdb日aaabcdcd 日 cd日 	ba	b		  b		 日'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
execute "silent! normal! 3x"
call add(g:r, Where())
execute "silent! normal! 3x"
call add(g:r, Where())
silent! normal! 4gj
call add(g:r, Where())
execute "silent! normal! $ax\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=abcdefghijkl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['abc'])
vsplit
vertical resize 6
let g:r = []
normal! gg0
execute "silent! normal! 80\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! 80\|ix\<Esc>"
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
execute "silent! normal! 80\|ix\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cdcd b', 'abaaa	acdcd  a日 '])
vsplit
vertical resize 8
let g:r = []
normal! gg0
silent! normal! 30l
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
execute "silent! normal! o\<Esc>"
call add(g:r, Where())
execute "silent! normal! 79\|ix\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=…
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	日日 日 日 cd日	 	  日b	aaa日b 日a 日日 a日b cdbb', 'b 日 cdcdbcdb	日日bcd日cd b cd	cd	b	日 abbcd  '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
execute "silent! normal! A日\<Esc>"
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bcd  日 aabbb日 acd a cdab日	cdb	日cd cd b 	a', '日a cd	日  日ab b acda'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! gj
call add(g:r, Where())
execute "silent! normal! 79\|ix\<Esc>"
call add(g:r, Where())
silent! normal! b
call add(g:r, Where())
execute "silent! normal! 79\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! gJ"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=…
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	bcd日日日日 aab	bb	acd ', 'cd	  日bb b日b b日a	abb日	a	 b aa日	 日a日a 	ab'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! 100l
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
execute "silent! normal! 81\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! 79\|a日本\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=abcdefghijkl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbb日cdab	b bb b    cd	aa日 	cda日	cd   	cdacda日cdacd日cdbbbcdcd日日	cdb日 bcdaba	 日	日cd	acdacdcd	 acda日bcdbcda 日  cdb		cd日日b		日  cd日 日cd ba	aa	日 aa	 acd日bb 	bba	aa', ' b cd 	日日a	日			cdbcdcdcdcd	a	cd 	cd日		 cd	a 日abcdcd 日日	b a bcd	日  b cd日abb	bacd 	cdcd日日  日cd日bcd	 	cd日a  b	b a 	日cdb	 日日b日日acd  b	acdb	 baacd	cdb	b日b日abcd	abb日 '])
let g:r = []
normal! gg0
silent! normal! 10l
call add(g:r, Where())
execute "silent! normal! 3x"
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
execute "silent! normal! A日\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=abcdefghijkl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' a 日	abcdcd a	日a日b		bab日a	aabab cdcd 日日 ', ' bba日 bacda	a日aab日a cdba  日cdcd日日bcdaabbacd  b		  a ba 日a日bbbbcd ab日 a 日日日b日cdb a'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
execute "silent! normal! 81\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! 0iy\<Esc>"
call add(g:r, Where())
execute "silent! normal! A日\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=abcdefghijkl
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['abc'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
silent! normal! gM
call add(g:r, Where())
execute "silent! normal! 0iy\<Esc>"
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
execute "silent! normal! 81\|ix\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=ab
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aa日 日 ba	b 	 acd	日日bcd日 cd日 bab日 日	日日b	a  日bcd a cd ba日日日		aba日a	   日日b日	cdbabcd bcd b日cd	日bcda日	cdb   acdcd日日		 cd b	cd日	b cdb cdbacdbcd日 ba日a日acda acd acd	  b', '日 bcdacd	aabcdcd日	bb日日cd  cd 		 a日a		cd bcdaa	b	日 b日bb  acd日  acdb	cd日bacd	b acda'])
let g:r = []
normal! gg0
execute "silent! normal! 79\|a日本\<Esc>"
call add(g:r, Where())
execute "silent! normal! 0iy\<Esc>"
call add(g:r, Where())
execute "silent! normal! 81\|ix\<Esc>"
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
execute "silent! normal! 79\|ix\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=->
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cd日 abb	', '		 cd			bbcd'])
vsplit
vertical resize 6
let g:r = []
normal! gg0
execute "silent! normal! 79\|a日本\<Esc>"
call add(g:r, Where())
execute "silent! normal! 80\|ix\<Esc>"
call add(g:r, Where())
silent! normal! gg
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=12345678
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['abc'])
vsplit
vertical resize 8
let g:r = []
normal! gg0
execute "silent! normal! 80\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! 79\|ix\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=->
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	 	cd	日a 	a 	', 'a 日	  日日cd	b	日 acdb  	b'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
silent! normal! w
call add(g:r, Where())
execute "silent! normal! o\<Esc>"
call add(g:r, Where())
execute "silent! normal! 79\|a日本\<Esc>"
call add(g:r, Where())
execute "silent! normal! 79\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! o\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=…
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cd a日 	cd日a 日	a	abbaacd日	', '日cdacdb a日日 	日'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
execute "silent! normal! A日\<Esc>"
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
silent! normal! gj
call add(g:r, Where())
execute "silent! normal! 81\|ix\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=->
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	 a日bcdaa日', 'cdcd cd'])
vsplit
vertical resize 8
let g:r = []
normal! gg0
execute "silent! normal! gJ"
call add(g:r, Where())
execute "silent! normal! $ax\<Esc>"
call add(g:r, Where())
silent! normal! 100l
call add(g:r, Where())
execute "silent! normal! 3x"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=abcdefghijkl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['abc'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
execute "silent! normal! o\<Esc>"
call add(g:r, Where())
silent! normal! $
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' cd	日日	cdaaa日 cdbbcd		日		a		a cda cdcd日b  ab	 	cd	 b	cdab cdb		cd bcdb日a日   a日bcd', 'b日cd aaaabb 	 b a	cda日日bb 	b	日acd日		bcd日cdacda	aa			 a	bb日	日日b日b日b	日cd 	 日aaa	'])
let g:r = []
normal! gg0
silent! normal! 0
call add(g:r, Where())
execute "silent! normal! 3x"
call add(g:r, Where())
execute "silent! normal! o\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=+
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['a	 	 a	a	b b 			日	ba	cdcd	a	cd日日日日	b 日  cd', 'cdcd	日日a日bcd ab b 日 abacd日bbb	b日acda 日ab'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
execute "silent! normal! $ax\<Esc>"
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
execute "silent! normal! 0iy\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	b日日a 	b	 cd 	acdb 日cdaab	日日cda日a日b   b', '	b	 	日日 日	 	日bcd		   a	   	a	cd	b cd	cd acdb	日abcd bab	b日a  日	b ba cda	日日	a  	cdbb		aa	cda日a日日 b 日a	aacd日日cdbcdbcd	b日acd 日'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
execute "silent! normal! 80\|ix\<Esc>"
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
silent! normal! gk
call add(g:r, Where())
execute "silent! normal! 3x"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aa b日	a日日bcdcdcd	cdabaabb日b日 bcdbcdacdb日日aa	日bcda cd	日日	abba	a 	日acdacd日日日	日cdcdabbba cd cd	cd日ab 日 	aab日aacdb日 cd 日acdaabcd cd	日bb  日   a日a日cdcdb日	acda			a  日ba', 'cd日	 cd	日日日bcdcd	 cd b		b日日cda 日a日 	 a	日cd日	cd日			 bb   bbb		日  cd日cdb abba日日日a'])
let g:r = []
normal! gg0
silent! normal! gj
call add(g:r, Where())
silent! normal! 60l
call add(g:r, Where())
execute "silent! normal! A日\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=12345678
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbcd		a日 cdacdb b	日	cdabb cdcda 日a ba日日日  日abab日a	cdacd	b		cd 日cd日日cd	 cd abbcd', '	b	b日日 acd b	a 日	日日 	 acd aa日bb	 cdacd	'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! k
call add(g:r, Where())
execute "silent! normal! 80\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! 3x"
call add(g:r, Where())
execute "silent! normal! 80\|ix\<Esc>"
call add(g:r, Where())
silent! normal! g$
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['b日日a日bacda  cd	bb 		cd日cd		  bcd  日 	cdabbba cd	a	 b a日	cd	b	b	日acd日日aba		日b 日aa', 'b	a	cd日a	a a b	日日cd b日	a	b	 	a日	cdcdbab	日cd日a	日  a 日cd	a日		aa		cda日		cdbb日日cd	a'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
execute "silent! normal! 3x"
call add(g:r, Where())
silent! normal! gg
call add(g:r, Where())
execute "silent! normal! A日\<Esc>"
call add(g:r, Where())
execute "silent! normal! 0iy\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日 	cdabbcda cdacda	a日cdcd	', 'a日b	a 日cda	日	cd cd'])
vsplit
vertical resize 8
let g:r = []
normal! gg0
silent! normal! gj
call add(g:r, Where())
silent! normal! G
call add(g:r, Where())
execute "silent! normal! 0iy\<Esc>"
call add(g:r, Where())
execute "silent! normal! 81\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! gJ"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=…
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' b 日a日a 日bcda日 日cdbab日', '日	日 日	 日cd日bbcd日	 a'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! gg
call add(g:r, Where())
execute "silent! normal! 79\|a日本\<Esc>"
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
silent! normal! g^
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=12345678
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['acd bcd	cd'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
execute "silent! normal! $ax\<Esc>"
call add(g:r, Where())
execute "silent! normal! 0iy\<Esc>"
call add(g:r, Where())
execute "silent! normal! 3x"
call add(g:r, Where())
execute "silent! normal! A日\<Esc>"
call add(g:r, Where())
execute "silent! normal! $ax\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	aa	ba a日bcd	日 	a 日bcd日', ' 	cd	a日		 	acdcdb日		cd 日 '])
vsplit
vertical resize 12
let g:r = []
normal! gg0
execute "silent! normal! A日\<Esc>"
call add(g:r, Where())
silent! normal! gg
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cdaa 日cd	  日	a日 日cd a日 日b b cd a日	 b	a日aa日 ba日acd	 acd 日a日bbcd', '日cdb日	  b	 aba	cd日日ab			aa	日cdcd日 a  '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! 30l
call add(g:r, Where())
execute "silent! normal! 3x"
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
execute "silent! normal! o\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=abcdefghijkl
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['abc'])
vsplit
vertical resize 6
let g:r = []
normal! gg0
silent! normal! $
call add(g:r, Where())
execute "silent! normal! 80\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! 0iy\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cd			cda cdcdcdcd cd 日aa日', 'b日	日	aa ba'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
execute "silent! normal! A日\<Esc>"
call add(g:r, Where())
silent! normal! gm
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=->
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日	b日日bb   	a		ba日    b日		日cdcd 日	 a	abb日cdcdb	aabbb日cdbcdb日	日cda	日a	a	日	b	bcda', ' 	 cdbb	cdb日cd	cd 日 cda日bbaba aaaaacdcd	   日		日	cd日 	b日ba cd			aa	bcdba	日aa cd 	ab 	bab 日cdacdcdab bb b aaa a b 		cd日 	ab 	 	cd	日		日 a 日  b b日a  	cdcdb 	a日ba日	日日'])
let g:r = []
normal! gg0
silent! normal! $
call add(g:r, Where())
execute "silent! normal! 79\|ix\<Esc>"
call add(g:r, Where())
silent! normal! ge
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbbcd cdb	a acd 	 bb	日a', 'a 	acdacd日cd日 acd	 cd日 		 a	b	cdcd	日		'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
execute "silent! normal! 81\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! o\<Esc>"
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
silent! normal! 30l
call add(g:r, Where())
execute "silent! normal! o\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=+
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日a	cd日	bb	b ', '	 cd 	cdcdcdcdcd日日b	'])
vsplit
vertical resize 6
let g:r = []
normal! gg0
silent! normal! 4gj
call add(g:r, Where())
silent! normal! k
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['a日cd日  cdb		日	a		cdbacdcdcd日 		cdacda日a	日b b					 日日 	 	acdbbb', 'cd 	bcdbb	  	日b	acd		 bb	日abcda		cd b	日'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
silent! normal! g^
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
silent! normal! g0
call add(g:r, Where())
execute "silent! normal! $ax\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=abcdefghijkl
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bcd	日日  日 cda cd 		bb	a bb 日 日  日cd日日 cd cdcd	b 日日b	 a日b  a 			bbb日a日	 日 a cd	cd', 'b日b	ab	cd a	aa日cd b		日		b	 cd日 acd日日	  	日  	acd	日日 	b日 a	 aa			acd日日	日 cd b cda  '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
execute "silent! normal! 79\|a日本\<Esc>"
call add(g:r, Where())
silent! normal! 0
call add(g:r, Where())
execute "silent! normal! 0iy\<Esc>"
call add(g:r, Where())
execute "silent! normal! 79\|a日本\<Esc>"
call add(g:r, Where())
execute "silent! normal! 81\|ix\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日日bab 日 aa日日cd', 'bb a日cdcd 	'])
vsplit
vertical resize 6
let g:r = []
normal! gg0
silent! normal! j
call add(g:r, Where())
execute "silent! normal! gJ"
call add(g:r, Where())
execute "silent! normal! 81\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! 80\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! 79\|ix\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
set sbr=12345678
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日	bab日 		a	'])
vsplit
vertical resize 12
let g:r = []
normal! gg0
silent! normal! 30l
call add(g:r, Where())
execute "silent! normal! 79\|ix\<Esc>"
call add(g:r, Where())
execute "silent! normal! 81\|ix\<Esc>"
call add(g:r, Where())
silent! normal! 0
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['a日a	 cd b日bcdb 日 a日 	bb	cdaacda	 日cdcdacda日	  cdbcd	 日  cd	cdacdbcdb cdbb cda	日', ' cdacdb  ba日 cdb日		acdcdabcdcdcdba a	a	cd日b日	abcdb	aacdcdbb	a	b日	 a  b    a		'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! normal! gk
call add(g:r, Where())
execute "silent! normal! 79\|ix\<Esc>"
call add(g:r, Where())
silent! normal! 3gk
call add(g:r, Where())
execute "silent! normal! 81\|ix\<Esc>"
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set nonu noru nosc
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	b  日 	a	cdbaacd	bcd b', '	aaab cd 日b日abaa 日'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
execute "silent! normal! o\<Esc>"
call add(g:r, Where())
execute "silent! normal! gJ"
call add(g:r, Where())
execute "silent! normal! o\<Esc>"
call add(g:r, Where())
silent! normal! gM
call add(g:r, Where())
let g:d = Win()
echo g:r
echo getline(1, '$')
echo g:d
"---
set sbr=>>
echo &sbr &l:sbr &g:sbr v:errmsg
set sbr?
setlocal sbr?
"---
set sbr=+
echo &sbr &l:sbr &g:sbr v:errmsg
set sbr?
setlocal sbr?
"---
set sbr=…
echo &sbr &l:sbr &g:sbr v:errmsg
set sbr?
setlocal sbr?
"---
set sbr=NONE
echo &sbr &l:sbr &g:sbr v:errmsg
set sbr?
setlocal sbr?
"---
set sbr=日
echo &sbr &l:sbr &g:sbr v:errmsg
set sbr?
setlocal sbr?
"---
set sbr=ab\ 
echo &sbr &l:sbr &g:sbr v:errmsg
set sbr?
setlocal sbr?
"---
set sbr=\|
echo &sbr &l:sbr &g:sbr v:errmsg
set sbr?
setlocal sbr?
"---
set sbr=>>
setlocal sbr=+
echo &sbr &l:sbr &g:sbr
setglobal sbr=-
echo &sbr &l:sbr &g:sbr
set sbr?
setlocal sbr?
setglobal sbr?
"---
set sbr=>>
setlocal sbr=NONE
echo &sbr &l:sbr &g:sbr
setlocal sbr<
echo &sbr &l:sbr &g:sbr
"---
setlocal sbr=+
split
echo &sbr &l:sbr &g:sbr
wincmd w
echo &sbr &l:sbr &g:sbr
"---
set sbr=>>
split
setlocal sbr=+
wincmd w
echo &sbr &l:sbr &g:sbr
set sbr=-
echo &sbr &l:sbr &g:sbr
wincmd w
echo &sbr &l:sbr &g:sbr
"---
set sbr=>>
set sbr&
echo &sbr
"---
execute 'set sbr=' . nr2char(1)
echo &sbr v:errmsg
"---
execute 'set sbr=' . nr2char(0x65e5)
echo &sbr v:errmsg
"---
let &sbr = '>>'
echo &sbr
let &l:sbr = '+'
echo &sbr &l:sbr &g:sbr
let &g:sbr = '-'
echo &sbr &l:sbr &g:sbr
"---
set sbr=>>
set wrap
call setline(1, repeat('x', 100))
redraw
echo screenstring(2, 1) screenstring(2, 2) screenstring(2, 3)
setlocal sbr=NONE
redraw
echo screenstring(2, 1) screenstring(2, 2)
"---
call setline(1, repeat('x', 100))
set sbr=+
normal! 90|
echo virtcol('.') wincol()
set sbr=
normal! 90|
echo virtcol('.') wincol()
"---
set sbr=>>
set sbr+=x
echo &sbr
"---
echo getcompletion('showb', 'option') getcompletion('set sbr=', 'cmdline')
"---
set nonu noru nosc
set cpo+=n
set rnu
set scl=yes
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
call setline(1, ['本本日語é', 'ahhia', 'é本é本é日語bcabc日bca語語語a日語😀語bca本ébc'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 94 line=3 name=SA buffer=1
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cul
set sbr=>>
set scl=yes:2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma eta iota mu eta zeta eta', 'fiibbahbdiffcgbeebgfhjfagbheggdjcciagfghfcaacebejdeacjebhiegfeiecigiehcfghiadfagcgfjcggfcjgiiifjbifd', 'eciageddagfgaffacifejjcbicdbfijhgacfiajejhegbfcfeijifdddheha', 'kappa beta gamma iota delta beta theta kappa kappa delta alp'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 34 line=2 name=SA buffer=1
let g:r = []
normal! gg0
call cursor(4, 1)
call add(g:r, Where())
call cursor(4, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set fdc=2
set cpo+=n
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
call setline(1, ['日日éabc語bca本日a😀語語本本本é😀a本日é日bc😀a', 'gamma '])
2,3fold
normal! 2Gzc
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set scl=yes:2
set scl=yes
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['epsilon iota beta beta beta eta theta kappa eta alpha eta beta alpha eta beta zeta delta zeta eta io', 'dhbiejjighcfhfbaabifbijiijcfiafhicehgbfefifiebjejbhbigcjjhgafaidghicgecejghfdiefbihhcjahdhibebdfbdcb', 'fccieeheiebdeebicfdiigiaebaaeg', 'gedhb'])
2,3fold
normal! 2Gzc
let g:r = []
normal! gg0
call cursor(1, 40)
call add(g:r, Where())
call cursor(3, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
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
call setline(1, ['alpha		', 'epsilon alpha kappa kappa gamm', 'éééé語aa本日bc日bc本😀語日a本本a日本😀本😀é😀本'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 15 line=1 name=SB buffer=1
2,3fold
normal! 2Gzc
vsplit
vertical resize 40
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
set scl=yes:2
set fdc=2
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
call setline(1, ['cacab', 'alpha	beta gamma		delta	gamma alpha	beta	delta		alpha	gamma	'])
2,3fold
normal! 1G
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 40)
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cpo+=n
set nowrap
set nu
set fdc=1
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
call setline(1, ['bc語本bc', 'gcfgj', 'jafddiidagehjddfgbddiejahaafbc'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 79)
call add(g:r, Where())
call cursor(2, 79)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set scl=yes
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
call setline(1, ['iota zeta gamma delta delta lambda iota delta epsilon beta b', 'eaaiceejifiihbjfdhfgifddcefibfbbdjbfjcedeedhdehdjjbdbghabehh', 'delta'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(3, 79)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set fdc=1
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日xyyx日zzz	日yy日zzzxzzzzzzzzzzzz日zzzzzz	zzz	zzz zzz日 		x	zzzxx', 'zzzzzzzzzx zzz 		日 zzzzzz x日yy日	日yyyy	yy日日日 zzz		zzzzzz日yy	日', 'bieifecbhaeedgedecfcbebcighefa'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 95 line=2 name=SA buffer=1
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 79)
call add(g:r, Where())
call cursor(2, 79)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
set fdc=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ccdiheihabiacaiddehcdihebbhadj', 'mu lambda beta kappa theta bet'])
2,3fold
normal! 1G
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 79)
call add(g:r, Where())
call cursor(1, 40)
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
call setline(1, ['fegadefcjhhhbgceaeejgfegecffcjdhcigaghbdaebeddcaedfdeceicbbaegddjaajeebhadeagjfdfiagddjicjibijfcfaca', 'delta delta beta epsilon gamma theta delta eta theta mu alph', '日zzz	', '語aa😀日本é本bcaa日ébc日語bcé本語本éé日aé本é語bcébc語a日ébc本😀bc本本é日本日bcé本😀é語😀aébcéébcabc本bc😀a😀aa😀😀語bcbc😀😀😀é😀é本😀ébc日本', 'gamma	alpha	delta		gamma		gamma alpha	beta	delta gamma	alpha	'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 25 line=4 name=SB buffer=1
let g:r = []
normal! gg0
call cursor(3, 79)
call add(g:r, Where())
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
call setline(1, ['gamma', 'bca本語😀ébc😀é日bc日bcébcééé日bc😀日日😀😀😀語本語語語日語😀éaé日bc本bca本é本語😀bc😀本語'])
2,3fold
normal! 1G
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set scl=yes:2
set cul
set fdc=2
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['theta theta lambda eta mu delt', 'ibbcj', 'alpha		alpha	beta	alpha gamma	', 'gdjcajcehjhaibdgecdiefecfhhjahhhfbdabdaeaaeggbbdjajcahiabgejcfcfejjijjeaabedfcfajbhgggchiaidjaehejff', '   x日'])
let g:r = []
normal! gg0
call cursor(5, 40)
call add(g:r, Where())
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
call setline(1, ['alpha alpha	beta		beta	alpha	alpha	', 'bgiefabjcbfcggifgihagegejibaabdhdehddcefdffbhiiggffhdabcadfi', 'fjbdcejieffeggeigggacgidgaghifafhdeihdcgcdghgdhjgghhhhfihhei'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 8 line=1 name=SA buffer=1
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
call cursor(3, 79)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cpo+=n
set sbr=>>
set fdc=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['epsil', '😀😀bc😀本日😀日aabcbc😀😀日bc語本bcé語a本éa', 'ababj'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 71 line=1 name=SA buffer=1
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 79)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set fdc=2
set cul
set nu
set nowrap
set fdc=1
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta delta mu theta gamma epsilon iota theta epsilon gamma ', 'delta', 'jibijdjgddaaecdabgeiifbfedcbiahcbcfjcfbjabdhgcbhjhjdeifgeeaj'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 92 line=2 name=SA buffer=1
2,3fold
normal! 1G
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 79)
call add(g:r, Where())
call cursor(3, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set cpo+=n
set scl=yes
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
call setline(1, ['becfafgefedgdbijedeehehcjaijdidjfecjhedebfbfeddddjaciajjgdgj', 'a語本é😀😀a日é😀本ébc本😀bc語語本本bc語a😀😀éé', '	yyxyy'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 84 line=3 name=SA buffer=1
sign place 74 line=2 name=SB buffer=1
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 40)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set fdc=2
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
call setline(1, ['語語a語bcé語😀bcbcé日日a語a😀bc日bca本é本éaa本ébc日語本日bc日a語bcbcéé日本日a語😀a日語', 'dijchabbgicjdghchhajabeaidbchcfddcciciabaagdahbjachiegejjegh'])
let g:r = []
normal! gg0
call cursor(1, 40)
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set fdc=2
set sbr=>>
set rnu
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
call setline(1, ['dbfci', 'gamma ', 'delta alpha eta eta iota gamma'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 79 line=1 name=SB buffer=1
sign place 50 line=2 name=SB buffer=1
2,3fold
normal! 2Gzc
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cpo+=n
set scl=yes:2
set fdc=1
set scl=yes
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['eta alpha mu alpha zeta kappa zeta eta lambda theta zeta bet', 'delta', 'é語語語本a本aé日語bcé語語😀本a日😀語ébcbcbcé日bc語abcbc😀本日éaa日日本éa😀語日語日語本bc😀aé語bc語bc語😀日本本😀本a本本😀aé本語本ééaa語語😀bc😀😀é語😀本😀'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 94 line=3 name=SA buffer=1
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set fdc=2
set rnu
set cul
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
call setline(1, ['	yyxzzz', 'addhe', 'gamma alpha		alpha		gamma	beta		'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 46 line=2 name=SA buffer=1
2,3fold
normal! 1G
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 79)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set nowrap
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
call setline(1, ['dcaii', 'alpha'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 57 line=1 name=SB buffer=1
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 40)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(2, 79)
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
call setline(1, ['hjbeg', 'iahaadebcdcfaiddihggedihhigfijeigcaieejgageaecihdjcjafhfhjff'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 76 line=1 name=SB buffer=1
2,3fold
normal! 2Gzc
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 40)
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
call setline(1, ['日ééabca本😀本日語bc日日😀😀bc日aa本語日語本本本', '本日a日本é😀日é日aé😀é😀語語本😀a本語abc日日bc日é本日bcbcabcéé語a😀語é語本😀é日日😀語bc日本語é😀日😀本語😀ébc本a語abc日😀é本語a😀a語本bc日😀aa本a語é日本日bc', 'fhfceceaciijgahichagagadghfdca', '	日	yyxyy日	日 yyyy	yy日x 	zzzyyx	', 'aggccaffabjgfcecjgihacdfcdecjh'])
2,3fold
normal! 2Gzc
let g:r = []
normal! gg0
call cursor(3, 79)
call add(g:r, Where())
call cursor(5, 40)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set fdc=1
set scl=yes:2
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
call setline(1, ['fdbeahdgefchejigdhgidihddceffeeejfcjijejjghihdcjgifficcbceigbabacadcgfdfehfcgceafhcecjbgdjiabeifacab', 'beta		', 'yyzzz 日	xzzzyy日zzzx	日zzz日日yyzzz日yy yyyy	yy yyyyyyyy 	 zzzyy	'])
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set scl=yes:2
set cpo+=n
set rnu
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
call setline(1, ['日😀日日😀', 'a語日bc'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 15 line=1 name=SA buffer=1
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set fdc=2
set scl=yes:2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha		alpha	delta beta alpha	alpha	delta delta	gamma		beta	', 'bc語aé本a語日本a語bcbc日a😀aé語😀éé😀😀本本本本日語😀本a語😀😀😀本本日語bc日éé本a😀aé語本本日😀é'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 30 line=1 name=SB buffer=1
2,3fold
normal! 2Gzc
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 40)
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
call setline(1, ['beta delta		gamma		delta		delta	', '		 yy'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 8 line=1 name=SA buffer=1
sign place 54 line=2 name=SA buffer=1
2,3fold
normal! 1G
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 79)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set scl=yes
set nowrap
set cpo+=n
set fdc=2
set fdc=1
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['語a本語a', 'hdbgcfgdadbfjgbjcebdbjfdhfjachibcibiahdjhdjihjcbdajfhjhjihjg', '日日😀本本', 'éé😀aé本aé😀é語本日bc😀aa日éabc😀ébcbc本'])
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cpo+=n
set scl=yes
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bcfhj', 'bgaia'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 29 line=1 name=SB buffer=1
sign place 50 line=2 name=SB buffer=1
2,3fold
normal! 1G
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 40)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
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
call setline(1, ['😀a😀bcaé😀本😀😀日本é本日bc😀本é語bc本a語😀😀語bc😀bcaaaé本本日bca😀bcé日a本😀é本日日日bc日bcbc語😀a日日😀本語é😀日本a本😀😀日ébc語日本本😀é本é語é本bc語a', 'yyzzz日xyy 日日日x		日	 日日xzzzzzzx 	 yy  	yyyyx	日zzz日x日	zzz日yyzzz'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 20 line=1 name=SA buffer=1
sign place 28 line=2 name=SB buffer=1
let g:r = []
normal! gg0
call cursor(2, 79)
call add(g:r, Where())
call cursor(2, 40)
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
call setline(1, ['aagfibjjcibcjfiahaeaifdfbbgaciaiacgcdfcfciadibcgaeedhjcgddjcebjihgghjccfidfciijhgedaghfcechchchbabfa', 'gamma	'])
let g:r = []
normal! gg0
call cursor(2, 40)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
set fdc=1
set cul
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
call setline(1, ['a本語本本bc本日a😀語語語a語😀bcbc😀😀語語😀日本日😀語aa語bca😀a日日日é日bc😀bcé日😀a語本aaa語a', 'iota alpha iota mu epsilon gamma theta mu theta gamma gamma ', 'hggdb'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 72 line=2 name=SB buffer=1
sign place 36 line=1 name=SB buffer=1
2,3fold
normal! 2Gzc
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cul
set nowrap
set scl=yes:2
set fdc=1
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['mu gamma zeta gamma zeta lambd', 'ébcabc日a😀bc本語a本😀é😀語éa語bcbc😀é😀é'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cul
set cpo+=n
set sbr=>>
set fdc=2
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
call setline(1, ['😀😀😀a本😀日bc😀a本本é日aa😀本bc😀本a日a日éé😀', 'yyzzz'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 53 line=1 name=SB buffer=1
sign place 24 line=2 name=SA buffer=1
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
set nu
set fdc=1
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma beta theta kappa iota gamma eta mu theta alpha mu kapp', 'delta alpha gamma		gamma	gamma	delta	beta	gamma		alpha	delta ', '	x yy  日日	 yyyyxzzzzzz  yy	 zzz日zzz	zzzyyx日 yy日 xxyy xzzz zzz'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 66 line=3 name=SB buffer=1
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 40)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cul
set nu
set scl=yes
set scl=yes:2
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
call setline(1, ['ighcgaeeihcbddjiidbceggcfcdjdgfagdfghdaecdbfggdbdddfaajfjgjh', 'delta iota epsilon gamma delta epsilon iota epsilon kappa et', 'adiijbfjhjjceaegfgfiggjaegghehjabceidabhgbjgefdehfbhjebbgbdh'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 72 line=2 name=SA buffer=1
sign place 36 line=1 name=SB buffer=1
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 79)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cpo+=n
set sbr=>>
set scl=yes
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dhefcfeefdbjcdibdcacjedahjhdjbficajjdhfdjaijahifcijjceagifaa', 'cdedbjhhfdajjegbihddgbecghcgejjcgchjigbhfjfabcbdgfaibhbfjgic', '語日日é😀bc本本a😀😀本a本é本abcbc日bc😀bcbc', 'éaé😀a'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 83 line=1 name=SA buffer=1
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
call cursor(4, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set rnu
set nu
set cpo+=n
set scl=yes:2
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
call setline(1, ['beta	', 'eta e'])
2,3fold
normal! 1G
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cul
set cpo+=n
set fdc=1
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['delta alpha	alpha gamma		alpha	', 'bbifjaiefacefjefchffefigiiffdj'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
call cursor(1, 40)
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
call setline(1, ['alpha		gamma	gamma	beta	gamma	', 'cfghjfihheagdffcihaedjbbieabggajihhfchfgjfafhjffgidgdbjbcefe'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 35 line=1 name=SB buffer=1
2,3fold
normal! 2Gzc
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cpo+=n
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
call setline(1, ['alpha iota delta kappa zeta be', 'eafacdfbgdaigjfifhifadaaaidebaecjcdfdegfidbffiihjfgbfgdeacii', 'aiajchdfdcbjjjccaicjdigijacffe'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 27 line=1 name=SA buffer=1
2,3fold
normal! 2Gzc
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cul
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
call setline(1, ['zeta theta mu kappa mu mu mu alpha lambda eta beta delta alpha kappa theta mu zeta iota beta mu gamm', 'bejaibifjgfjafejaadcghjabijdbdbcahhghcfjiahegjjieidabjcbhfcf', 'ccjdibhhhhhedaiidgeddgfcefehajhffecjhdaaicbbcbfcbfdjhijhgagd'])
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cpo+=n
set rnu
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
call setline(1, ['yyx zzzxyy	 yy	日zzz	zzz日x	xyy ', 'x日yy日zzzzzz日日日	日yy	yyzzzzzzyyzzzxyy 日 日zzz日yy xzzzx日yyzzz  zzz', 'gamma	delta		beta delta	gamma '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cpo+=n
set nowrap
set scl=yes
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
call setline(1, ['theta', 'ecbfdjcdijdffbdagfbaagcjejgecb'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 68 line=1 name=SB buffer=1
sign place 75 line=2 name=SA buffer=1
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 79)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set sbr=>>
set scl=yes:2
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
call setline(1, ['yy  yy  yyyyzzzx  yyzzz		xyy日日 x日yyx日日 日zzz zzz	yy zzzzzzx日	', 'eebii', 'zeta delta beta gamma kappa lambda lambda kappa theta mu zet'])
2,3fold
normal! 2Gzc
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
set fdc=2
set fdc=1
set cpo+=n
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
call setline(1, ['本日a日本a語bc語😀bc日éabcé日😀語é😀a本日é本日', 'xxzzz'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 21 line=1 name=SA buffer=1
sign place 57 line=2 name=SA buffer=1
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 79)
call add(g:r, Where())
call cursor(1, 40)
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
call setline(1, ['icfccchacaddbcgefdiagaahajjjgb', 'zzzzzz'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 79)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cpo+=n
set fdc=1
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma gamma	gamma		gamma gamma ', 'x	日	xx 	yyzzz日zzz 日zzz	zzzyyx	', 'kappa kappa alpha delta iota d', '本aaé😀日bcaa語bcabc本語日bcbc本日aa😀bc日a😀😀bc😀語é日bcé語本aé本a日日本bcéaabc本😀a本😀bcé😀語本日日日日ébcaé本語😀é本😀日😀日ébc日éé日本bc本語', '本😀語本本本本😀abc😀本é本日語bc語😀a本a本bcbc本'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 13 line=2 name=SA buffer=1
sign place 40 line=1 name=SA buffer=1
let g:r = []
normal! gg0
call cursor(5, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cul
set nu
set fdc=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zzz日yy yy	 		x  zzz	yy	日日xx  		日 		x		日yy	zzzyyyy	zzz 	xyy日  zzz日zzzzzz 	日x 日 x  zzzyy	zzzyy	yyx日zzz', '語語日éé', '😀aé語本日😀😀abcaa本bca日語bca😀本bc語😀😀a😀語é本本ébcaa語😀é語éaaaa😀é😀日aaé😀日a日日日a😀bca日bc😀é語語語bc本本😀語日日日😀語日本bcbc本日日😀aaaa'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 58 line=3 name=SB buffer=1
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(3, 79)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set rnu
set nu
set scl=yes:2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' 	yyxzzz 日	xyy日yyx日 yyyy yy yy', 'beta epsilon epsilon lambda lambda gamma iota lambda alpha l', 'dihidehjadifebbahbccadcdhgddbg'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 31 line=1 name=SA buffer=1
sign place 81 line=3 name=SB buffer=1
2,3fold
normal! 2Gzc
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(3, 79)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set scl=yes:2
set scl=yes
set nowrap
set sbr=>>
set fdc=1
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bc😀日bc', 'eidejeebcejhddhhgfgcjfccbaedff', 'aieafbaiebdbfgghfahagbdbeibdaa'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 55 line=2 name=SA buffer=1
sign place 45 line=3 name=SB buffer=1
2,3fold
normal! 2Gzc
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 40)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set rnu
set fdc=1
set scl=yes:2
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
call setline(1, ['yy日zzzyy日yyzzz yy 日yy日yy zzz日yyzzz日xx日yy 日x  日yy		xzzz 	yyxyy', 'cbehhbhcgfedghaabhhejcfcdjjjja'])
let g:r = []
normal! gg0
call cursor(2, 79)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set rnu
set sbr=>>
set cpo+=n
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
call setline(1, ['delta	delta	beta		delta delta	delta		alpha		alpha delta	delta	', 'yyxyyyyzzzzzz	x yyyy 	 yyyy日  ', 'xyy		', 'bc日éaéé😀ébc語本bcbc😀bc語bcé日abc日bc', 'x  yy'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 8 line=3 name=SA buffer=1
sign place 19 line=1 name=SA buffer=1
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set rnu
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
call setline(1, ['	yyyy', 'yy日yy', 'gamma	delta gamma delta alpha '])
2,3fold
normal! 2Gzc
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set scl=yes
set rnu
set scl=yes:2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bc語本😀é😀😀ébcé😀abcé😀😀日bc語😀abcé語😀éabca語😀本a😀bc日語日語a日語aé日bc本語日é語ébcé日本日本日😀日éé本éé語本a😀é😀本日éa日a語😀bc😀aé😀😀本a日bc', '日yyzzzyy日zzzzzzzzzxx	 zzz日zzzyy', 'delta delta mu gamma eta gamma lambda eta eta iota zeta eta eta eta lambda kappa theta epsilon mu io', 'febce'])
2,3fold
normal! 2Gzc
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
call cursor(3, 40)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set fdc=2
set nu
set scl=yes:2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['jejcjaeebfjhcdjegfhdjjbcfghhah', 'ifjae'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 78 line=1 name=SA buffer=1
sign place 49 line=2 name=SB buffer=1
2,3fold
normal! 2Gzc
let g:r = []
normal! gg0
call cursor(2, 40)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['beta	delta	delta	gamma		alpha		', 'jihhbcfffjehfidjadbabiadiejdii'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 69 line=2 name=SB buffer=1
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set fdc=2
set rnu
set scl=yes
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma	', 'beta	'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 21 line=2 name=SB buffer=1
sign place 81 line=1 name=SB buffer=1
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 79)
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set fdc=1
set scl=yes:2
set sbr=>>
set cpo+=n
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
call setline(1, ['日aébc', 'cbcjdjbcbjhicfihjbahcbjiaafgeb', 'hbijfahggjbbbheidihbbbjdbbagbe'])
let g:r = []
normal! gg0
call cursor(2, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
set cul
set rnu
set fdc=1
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日zzz日日 x日 yy日zzz zzz 日日zzz日日日 x日zzz日x 日xzzzxyy	日  xx zzzyyyy', 'iegfh'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 3 line=1 name=SA buffer=1
sign place 80 line=2 name=SA buffer=1
2,3fold
normal! 2Gzc
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set scl=yes
set fdc=1
set nu
set nowrap
set fdc=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['本日日語日bcaé日bca本bc日語aa語😀日bc本éaéa本😀a本😀bc😀é本😀😀ééa日bc日é本😀bcaa😀日本日', '	x日x日 yyxxxzzzyy yyzzzxyy 日日	yy	zzz日 zzzzzzyy日	yy   yy 		yyx', 'beta	beta		delta	alpha		delta	delta	beta		gamma	delta		delta ', 'bbejbbfjghehjhfiaaaiibjfijffgcjjffibjhdcbedfifaiaacihhedddif', 'gejfe'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 79 line=2 name=SB buffer=1
sign place 24 line=1 name=SB buffer=1
let g:r = []
normal! gg0
call cursor(5, 79)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set fdc=2
set scl=yes:2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha alpha epsilon gamma gamma theta gamma theta epsilon epsilon gamma beta lambda theta kappa thet', 'alpha		delta alpha beta	gamma	delta		delta delta gamma delta	', 'alpha	gamma	delta		alpha gamma alpha		alpha alpha		alpha		delta		beta		beta	delta	delta	alpha delta '])
let g:r = []
normal! gg0
call cursor(2, 40)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set fdc=1
set rnu
set scl=yes:2
set scl=yes
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['			日xyy日yy 日 x 	zzz zzz日日日yyzzz', 'beta alpha	gamma	alpha delta	alpha		'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(2, 79)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set fdc=2
set scl=yes:2
set scl=yes
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	zzzx yyyy	zzz  日	 yyzzzxzzz	 zzzyy xyy	日	日 日  yy日 zzz  	x	 ', 'dehdh', 'zeta ', 'kappa mu mu alpha delta delta ', 'bc😀é日語éaaé本本日a日語a語😀aé語😀語😀😀bcé😀bc日本a日😀😀bca😀a😀é語😀a語語語語bcaé語a😀é'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 35 line=3 name=SA buffer=1
sign place 7 line=4 name=SB buffer=1
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
call cursor(4, 1)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set fdc=1
set sbr=>>
set nowrap
set cpo+=n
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
call setline(1, ['x日x  	xyyxyy	日yy日x日日日zzz		yy日x日  zzz 日xyyzzz		日日日	   zzz日yy日', 'delta kappa theta lambda lambd'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 27 line=2 name=SA buffer=1
sign place 60 line=1 name=SB buffer=1
2,3fold
normal! 1G
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 40)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set fdc=2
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
call setline(1, ['a日語😀é本本😀ébc😀本本é😀😀😀語日本😀語😀語本é日é😀bcbca語本bc本本é日本日語日😀語abc語😀ééaa本é', 'gamma	delta delta delta		alpha '])
2,3fold
normal! 1G
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 79)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set scl=yes
set fdc=1
set sbr=>>
set cul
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
call setline(1, ['delta delta kappa epsilon alpha theta mu epsilon theta delta', 'beta		'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 79)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set scl=yes:2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['iota lambda iota theta alpha i', 'bc語bc語😀語日本bc日本日日bc😀bc語語😀本ébc😀😀', 'gcijhhjihefcecchibhbbjhdbgcaca'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 3 line=3 name=SA buffer=1
2,3fold
normal! 2Gzc
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 40)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(3, 79)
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
call setline(1, ['bc日日日本😀語bc本bc😀本本本日語日日a日日日語bc本bc', 'beta '])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 80 line=1 name=SB buffer=1
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cpo+=n
set fdc=1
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
call setline(1, ['lambd', 'eta lambda beta iota lambda eta alpha epsilon gamma lambda m'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 5 line=2 name=SB buffer=1
2,3fold
normal! 1G
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set scl=yes
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['hggffadaabcheebgecidgdfjfgifah', '😀語bc日', 'beta	'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 55 line=2 name=SB buffer=1
sign place 21 line=1 name=SB buffer=1
let g:r = []
normal! gg0
call cursor(3, 79)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set fdc=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['acdje', 'hjbchfchbdiafcjdghhdcggbghfdhibffdhhjffaabeggdjbajfichcgibie'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 81 line=1 name=SA buffer=1
2,3fold
normal! 1G
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['	日	日 ', '語a😀本本日éabc😀a日é語本bc語aaé語bcaé語日éé語語😀bc😀é本😀bcé😀😀日本日日語éé日日本bc語語é', 'fafeieeiecgcfagaeiccgddcjcdeigebdhbhibcjhccbgdbbdcdcbighghja', 'jadfhgfhaacjijcbegcgjifdeegfefaaibjhiaegdfcgibhfidhfdbbdbbfb'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 18 line=4 name=SA buffer=1
sign place 26 line=2 name=SB buffer=1
2,3fold
normal! 2Gzc
let g:r = []
normal! gg0
call cursor(4, 2)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set scl=yes:2
set cpo+=n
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
call setline(1, ['éébc日語aabc語本語aa語本日語bcbcé語bcéé日abcbcbc本a😀😀本本é本bc本é😀é😀bcé日😀😀😀😀', 'dcjjabfiegiabgdafffaaefiefhdahjbbcfaabfgfjhceadbhbigbhccbhjh', 'a😀aé日', 'hfajbjfcgdbgdgbbbfigdejhhjgcjadehffebgfjiegabhigjdjhgejbbcif'])
2,3fold
normal! 1G
let g:r = []
normal! gg0
call cursor(1, 79)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set fdc=1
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
call setline(1, ['ecagiiccdjiiejbbddiggfacebiijjibefajidhbddagecjfafabhdhibbjijebecagahbbcgfihibajddiggdigdiaacccgfcde', 'dfhjijahfheehacfhcaigaadbgfagjjbfbbhgehcahhehfdaicbbchcifjia', 'alpha		gamma delta alpha	gamma	gamma		delta gamma	alpha gamma	gamma	delta	beta		alpha	beta	gamma beta	'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 20 line=2 name=SB buffer=1
sign place 76 line=1 name=SB buffer=1
let g:r = []
normal! gg0
call cursor(1, 79)
call add(g:r, Where())
call cursor(3, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cul
set sbr=>>
set nowrap
set scl=yes
set fdc=1
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['hfhfaggjbafhjgfchbbifeegjaaiecjhiggibiefjjfedaceahacdjcfejjc', 'fhceiijigehdgaggfeabgjbcdcecia'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 32 line=1 name=SA buffer=1
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 40)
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
call setline(1, ['	x	x xyy日	 xzzzyyyyx日x		xzzzzzz 	  xyy日zzz  zzzxyy日日zzzyyx日日', '日日é日bcaéa本語é本😀😀語語語a語😀😀語本日本é😀a本', 'gamma epsilon lambda delta mu mu gamma theta kappa iota kapp', 'bcébca😀éa😀a😀日😀本bcbc日bc😀語é😀abca'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 45 line=2 name=SA buffer=1
sign place 56 line=3 name=SB buffer=1
2,3fold
normal! 1G
let g:r = []
normal! gg0
call cursor(4, 79)
call add(g:r, Where())
call cursor(4, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set scl=yes
set fdc=1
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
call setline(1, ['zeta ', 'bc本bc', '😀本bc本a😀日😀語é語語a日ébc日語bcéa日語日bc😀'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 55 line=2 name=SB buffer=1
sign place 47 line=3 name=SA buffer=1
2,3fold
normal! 2Gzc
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(3, 40)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set rnu
set sbr=>>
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
call setline(1, ['beta	gamma		gamma	beta	alpha	beta beta	alpha delta	beta		gamma		', 'fdfhhabgeceejfbgehfdgaifcfbgehdfcbdcchcbhjhhjijhfgeifjhecibi'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set scl=yes
set scl=yes:2
set nu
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
call setline(1, ['x日 日		zzzzzz	zzz x日	x  	zzz	日 ', 'delta		gamma		delta alpha	beta ', 'zeta eta gamma delta zeta delt'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 70 line=3 name=SA buffer=1
2,3fold
normal! 1G
vsplit
vertical resize 20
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
set nu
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
call setline(1, ['日zzz	 	 zzz		yyyyyyx日 zzz yyyy	yyxyyzzz日x日yy 日yy zzzzzz x	zzz', '	yy	xzzzzzz日 yy日yyzzz日zzzx日x yyyyzzzyy x  zzzzzzxxx zzz日zzzyy', 'eeabdiifegfgadjggbddjdeeaccddafggifaahecdhcfjchhdejfacefdcgc', 'ejifiicjhiaadcfghbifbejjicbbfj', 'x		日	zzzzzz zzzyyx日zzzzzzx	yy zzz 	x	 	   	yy	yy日  日		yy	yyx'])
2,3fold
normal! 2Gzc
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(4, 79)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set rnu
set scl=yes:2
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
call setline(1, ['a本本bc本abc😀語a本éabc本本a本😀😀日bc本日é本', 'alpha	delta	delta		gamma alpha		', 'kappa beta eta alpha lambda lambda epsilon beta epsilon zeta', '語a😀bc本a語abc😀😀é日bc本bc😀é本本é語本😀bcé本本語é語abc日日a日bcé本日a😀aé語bc日bc本😀本aaabc日語bc語éa日日aa日本bcé日😀aa日bc本😀a本日é本a本本bc'])
2,3fold
normal! 2Gzc
let g:r = []
normal! gg0
call cursor(1, 40)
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
call setline(1, ['	yy日日yy日	日 日xzzz日	zzz		 日 x yy', 'dcjefcacdcfijfifajccggaiffjcca', 'alpha		', 'gamma beta	delta	delta alpha	gamma	delta delta	delta alpha	delta		alpha	delta		gamma		gamma beta alpha	', 'alpha theta lambda lambda zeta zeta gamma beta gamma kappa a'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 16 line=4 name=SA buffer=1
let g:r = []
normal! gg0
call cursor(1, 79)
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
call cursor(1, 2)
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
call setline(1, ['egigfdbdefheefcdeddibjichgdidhfhbafdcafdghdjiiachgjgjceegegcidbjeadfaaaaadbcbeghcbffbhgfccjcjjaigjjb', 'dfajh'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 30 line=2 name=SB buffer=1
let g:r = []
normal! gg0
call cursor(1, 1)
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
call setline(1, ['		zzz 日日yyyyx日 日xyyzzzzzz日x	xzzz', 'x日日 日 	x	zzz日yyyy yy日 yyzzzyyzzz', 'bbedd'])
2,3fold
normal! 1G
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set rnu
set cpo+=n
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
call setline(1, ['	zzzzzzxzzz	日日日zzzzzz日zzzzzz	xzzzyyxzzz xx x	zzz 日zzz	x日yyyy', 'fiajh'])
2,3fold
normal! 2Gzc
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set fdc=2
set fdc=1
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
call setline(1, ['  x  ', 'hicac'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 21 line=1 name=SA buffer=1
2,3fold
normal! 2Gzc
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 79)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set scl=yes:2
set fdc=1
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
call setline(1, ['😀日語本a本😀😀日本bcé😀é😀本bcé語語日éé😀a語日本', '😀abcbcbca本bc日日bcbcaébcbcbc日日bcébcébc日é日😀a語bca日語é語日本bc語語本é日é語', '日a😀bc日é語aaabcbcbcabca😀é語本😀aa日日'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 42 line=2 name=SA buffer=1
sign place 84 line=1 name=SB buffer=1
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(3, 40)
call add(g:r, Where())
call cursor(2, 1)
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
call setline(1, ['ihafchebcghgjfgafhajabddicadihdbibhjjijhbheieidcifebcabhhgiihfaffbjhhhjiaiabfgjadabbaeijifjjhbadcafi', 'zeta gamma mu iota eta delta z', 'é本éé語日é日😀abcé語ééa日本bc日日本é語語bc本', 'gjgbebhbiccddjjdhfahdajeaiahadidaachgdidjjgfefiadhjfcejeadffbbafjedfbdgbebhdgejihjdjaccdejehcaajdacd'])
2,3fold
normal! 2Gzc
let g:r = []
normal! gg0
call cursor(4, 40)
call add(g:r, Where())
call cursor(4, 79)
call add(g:r, Where())
call cursor(4, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cpo+=n
set scl=yes
set scl=yes:2
set cul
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
call setline(1, ['hehaa', 'hifcbjffccgafjigeiffbhbfhfeeee', 'bc本語語😀éé語😀日éébc日a本語a日é😀bc本bca😀😀😀éébc日本😀本abc😀bc語bcé日bca語😀本a語語', 'yyzzz	yyx日日zzzzzz日x	zzzyyzzz	日xyyzzz		 xxx	x	x yy日日 xzzz xx	 	 	 	x		日日日xyy	yy	日yyzzzzzz	x	yyzzzxxyy'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 22 line=1 name=SA buffer=1
sign place 10 line=3 name=SA buffer=1
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
call cursor(3, 79)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set scl=yes:2
set nu
set scl=yes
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
call setline(1, ['		日	yy', 'delta beta		alpha	gamma delta	alpha	delta		delta		gamma		alpha	', 'yyx日zzz'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 60 line=2 name=SA buffer=1
sign place 78 line=3 name=SA buffer=1
2,3fold
normal! 2Gzc
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set scl=yes:2
set fdc=2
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
call setline(1, ['gamma	delta beta		beta	gamma	beta		', 'delta'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 75 line=1 name=SB buffer=1
sign place 7 line=2 name=SB buffer=1
vsplit
vertical resize 40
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
call setline(1, ['gbeeggcghdjaifebceeadhcfjdhejg', 'gebdjafaghgichidefifcejiejchfi', 'faddgjiigabejdefdffiffaebfdggigfaahaceecjfbgdfjigjhbbbfhhgej'])
2,3fold
normal! 2Gzc
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set fdc=1
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['eecdffhdhgbjiibdbaejihihhjjfdagdjaagicicejecibjfafghidaafcea', 'eta gamma delta eta theta beta', 'fabchfgfeghijbfehicbghifjcfgbhigidffajgiddcihjjchfhdfcagabcc'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 71 line=3 name=SA buffer=1
2,3fold
normal! 2Gzc
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(3, 40)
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
call setline(1, [' 日	yyyyzzz日zzzxzzzzzz  	x日	yyzzzzzz日yyxyy	x yyzzz	日日日yy 	yy ', 'delta mu alpha gamma iota lambda eta alpha kappa theta gamma', 'zzzzzz日yyyyzzz	x x	zzzxxyy	zzz日x	 	yyxyy 日yy	日日xzzzx	yy日x日x	'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 20 line=2 name=SB buffer=1
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set scl=yes
set cpo+=n
set nu
set sbr=>>
set fdc=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['hffdh', 'cfghdfiifbgeaagggaicahgdfegjgcijgeijdhjdfgagagaccjjbhhjedcbc', 'xyy		 日zzz	yy zzz日zzzx yy 日	日 '])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 69 line=1 name=SA buffer=1
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(3, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cpo+=n
set nowrap
set fdc=1
set scl=yes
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
call setline(1, ['alpha	', 'beta	beta	gamma		delta	delta		gamma	alpha	gamma	delta		gamma		', '   		日 日xzzz 日zzzzzzxxxxyyx zzzzzzzzzzzzxyyyy	zzzzzz		zzz	zzz'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 82 line=2 name=SB buffer=1
sign place 57 line=1 name=SB buffer=1
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(3, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set scl=yes
set cpo+=n
set fdc=1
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
call setline(1, ['beta		gamma		gamma	delta	alpha	beta alpha	gamma		alpha gamma ', 'beta		beta		beta		gamma	delta		', 'beta		gamma alpha	gamma delta	alpha		gamma delta	delta gamma		beta		gamma	gamma	beta		delta delta	alpha		', 'é語éa日é日日bc日a本本😀bc日語本bc本bc本😀語語bcaé日😀語éa語bcbc本é日😀本bc本語語語本😀bc語本', 'zzzxxx		xzzz  	xzzz	zzzyy	x yy'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 11 line=5 name=SB buffer=1
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(2, 79)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set sbr=>>
set fdc=1
set rnu
set scl=yes
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['theta iota mu theta alpha alph', 'é😀bc日bc本語語本ébc語aabc語bc語bc語bc本bc本😀😀本日bc😀本日本a語bc日本bc語本😀本éa本😀abc'])
2,3fold
normal! 2Gzc
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 40)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set scl=yes:2
set scl=yes
set cpo+=n
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ichig', '本語é語a'])
2,3fold
normal! 2Gzc
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set rnu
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
call setline(1, ['é😀😀é😀😀😀本😀語日日bc日本bcbca語bc😀bcabc', 'deeccegagaibhgcjebddajihdabchicdfihjhjfigjhgddbhbfbahagbagddbfjdabehjdbiiadhbeccjdiifbfdaefihfdccjeh', 'yyx日	xzzz日日xx日zzzyy	zzzzzzxyy 	日 日x zzz日yy	xzzz		日xyy日 	 yyyy', 'ccafc'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 41 line=4 name=SB buffer=1
sign place 5 line=2 name=SA buffer=1
let g:r = []
normal! gg0
call cursor(4, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set rnu
set cpo+=n
set fdc=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta delta		delta		alpha	alpha beta	beta	delta	gamma	delta	gamma		', 'é😀😀a本日語aé語語aa本語é😀😀本日語本本本ébc日bc', 'idjaaigigjafhgeehcadigfjedbhfdjaghgbjhfhhbcdjcgfibfgdahdfcee'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 35 line=2 name=SB buffer=1
sign place 87 line=1 name=SA buffer=1
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
set cpo+=n
set scl=yes:2
set scl=yes
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['mu gamma gamma beta mu zeta theta gamma epsilon delta alpha ', '日日bc😀', 'bcaé語'])
2,3fold
normal! 2Gzc
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(3, 40)
call add(g:r, Where())
call cursor(1, 2)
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
call setline(1, ['iota ', 'kappa', 'lambda mu theta epsilon iota b'])
2,3fold
normal! 2Gzc
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
set scl=yes
set fdc=1
set nowrap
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
call setline(1, ['delta	beta		delta gamma beta	alpha alpha	beta gamma	beta		alpha ', 'iota mu mu zeta gamma delta ka'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 29 line=1 name=SA buffer=1
sign place 55 line=2 name=SB buffer=1
2,3fold
normal! 1G
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set cpo+=n
set sbr=>>
set scl=yes
set fdc=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dcddffffehaaicdiiahcieghigcicaabdaacfifabgcgdidjjjiafihhceeb', 'gdfijchcjjbjgbgigjcfijggaafffghbeddbcgebiifgeibgjbfggdcafeeahijiiicieibaigegedggejfiihbdaedgdjjhidah', 'alpha iota iota alpha eta beta lambda delta gamma lambda alpha theta beta eta lambda theta mu iota z', 'eta zeta eta theta kappa eta zeta eta alpha alpha iota kappa eta eta iota zeta gamma eta eta iota io'])
let g:r = []
normal! gg0
call cursor(2, 79)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set fdc=1
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma ', 'eaiahacifcchdaihbcfjcjhgfjgccfaabhcbgbgbhbdjeiihgeehiejhaehi', '日x zzzzzz zzz 	 		日	zzzzzz zzz  	x日zzzyy日  	zzzyy zzz  yy yy yy	zzz	 zzz xyy 日xxyyzzz 日日zzzzzz	日zzzzzz', 'bc本bc', 'beta '])
2,3fold
normal! 2Gzc
let g:r = []
normal! gg0
call cursor(4, 79)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
call cursor(5, 79)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set sbr=>>
set fdc=1
set nowrap
set scl=yes
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['éaa語ébc本本語日語日本a語本本日語bcébc日aa語😀bc語😀bc日bca😀日語a本日a語bc😀語語é😀語語語abc', 'a語日é日bcébc本😀日😀日bcbc😀日a日😀éé😀aaa'])
2,3fold
normal! 1G
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set scl=yes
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
call setline(1, ['bc😀bc😀😀😀本😀😀語abcbcbc本語😀ébc😀日語語語', 'abjbc'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 48 line=1 name=SB buffer=1
sign place 57 line=2 name=SA buffer=1
2,3fold
normal! 1G
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 79)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set rnu
set cpo+=n
set fdc=1
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha	beta		beta beta delta	delta ', 'jacigcidgjcggjjjfchdhggdagiihj', 'alpha	delta	alpha alpha	alpha '])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 73 line=2 name=SA buffer=1
2,3fold
normal! 2Gzc
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(3, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set scl=yes
set fdc=2
set cul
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
call setline(1, ['aéaaé本bc😀a語a語日😀日日😀語語本語bcé😀日éa日語語日é本bc語abc語aa本bc語😀語ébc日é本本a😀本', 'gamma	delta gamma		beta gamma	', '	 yy日'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 79)
call add(g:r, Where())
call cursor(2, 79)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set scl=yes
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gjjidcjbfeagffcbjhiibggcgjijeeajiagccaeadieffdibbaaagahfhcba', 'epsil'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 95 line=1 name=SA buffer=1
sign place 72 line=2 name=SB buffer=1
2,3fold
normal! 2Gzc
let g:r = []
normal! gg0
call cursor(1, 79)
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set fdc=2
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
call setline(1, ['zeta iota lambda alpha kappa d', 'gamma	', 'lambda beta epsilon epsilon iota alpha delta theta alpha kap'])
2,3fold
normal! 2Gzc
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set scl=yes
set fdc=1
set scl=yes:2
set cul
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
call setline(1, ['zzzx	', '😀bca語', ' zzz日	yy	zzzx	x日x 	日yyzzzx yyzzz日日 日xzzz  yyzzz	yyzzzx日	 日  '])
2,3fold
normal! 2Gzc
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 40)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set fdc=1
set sbr=>>
set fdc=2
set scl=yes:2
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
call setline(1, ['cjciafjebdeijhbehafjadejahhbddbeeacbcbbhiccgbbihafgaacggdjcf', 'febahbaafbdhdfhgjdejefcjeejgjgacecijaedbhagjfbjcbechhjgjcdeg'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 52 line=1 name=SB buffer=1
vsplit
vertical resize 20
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
set fdc=2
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
call setline(1, ['djegh', 'beta	alpha		beta alpha	gamma	beta		'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 68 line=2 name=SA buffer=1
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 40)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nowrap
set fdc=1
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
call setline(1, ['日yy日日日xx  yy	x	x日   日日		日 	zzzyyyyyyzzzyy 	日xzzzzzz	yyzzzx	x', 'ccbfhifiehcggfebfcediadefejfdi', 'chcagbachbbggjhgjacbecbjbhejai'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 60 line=1 name=SA buffer=1
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cul
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['figiijidfeeggffdgicjjjibehfdgjdjcgdghaahdicfifhhhebegfaejhfe', 'alpha alpha kappa gamma zeta mu beta iota eta eta delta iota kappa gamma kappa kappa eta eta delta i', ' yyyy', '日😀日bc', 'iota delta theta gamma gamma m'])
let g:r = []
normal! gg0
call cursor(2, 2)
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
call setline(1, [' yyyyzzz	zzzyy日日日xyy 		xzzzxzzz		zzz zzzyy日	yy	 zzz日	yyyy zzz', 'icfhbeeaabhchecgijgafibaafdgie'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 95 line=2 name=SA buffer=1
2,3fold
normal! 2Gzc
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 79)
call add(g:r, Where())
call cursor(2, 79)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set fdc=1
set scl=yes
set cpo+=n
set sbr=>>
set fdc=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma	gamma	delta	alpha	beta		delta		beta beta	delta	alpha alpha	', '日zzz	日x日yyxzzz x zzzx zzz yyyy', 'dhjhagdjhfjcagfedeceeagfhcjhccjbjhgidhhehjjfcbhbffjdbebbdfgb'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 29 line=2 name=SA buffer=1
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 79)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set scl=yes:2
set nu
set scl=yes
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aé語😀本😀😀é語bc本語a😀😀本a日aé語本語語bc😀bc', 'achffgjijjcceijabdechidfeejgfb', 'delta		gamma		beta		delta		alpha alpha		alpha	beta		beta	delta '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(3, 79)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['語日bca本a本本bc本本日本😀日日日ébc語bc日bc😀é語語語a本本éaé本語😀a😀aa😀bcbc本aé日bc日bc', 'jicjghdfcjbbcgcgdfcgidhjdajjjh'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 37 line=2 name=SA buffer=1
sign place 50 line=1 name=SA buffer=1
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
call cursor(1, 2)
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
call setline(1, ['ahcfjhcfcajbiggebfjeaijdcajghe', 'alpha', '語é本aa日a日😀é語日語a本é😀語語語a語😀日日日bcbcébc本語bc😀é本ébc😀a😀語日本é日é日a日bc語aaé日本日語😀日aé語é語本本語日語é😀bc本語bca😀語日é😀😀本bc😀語😀本本', 'fhchbhbbcbjfijiacafhedeaahgbfd', 'yyyy	 xx xzzz日	zzz yy yy	日  xx'])
2,3fold
normal! 1G
let g:r = []
normal! gg0
call cursor(4, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set fdc=1
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['fgbehibbdaccjbfhccdhjhbibfhejf', 'ajicbcahhajfiaibgcedabidgdhfdfddigficcjfhiaeifbeccjbgajfhifc'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 48 line=1 name=SB buffer=1
sign place 4 line=2 name=SA buffer=1
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 40)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set scl=yes
set fdc=2
set cul
set nowrap
set fdc=1
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ejjcjcfjdfbgajhifbidjafaheajihbdeeiiggiiicjegjgeccbdfaegcief', 'zeta eta mu alpha beta alpha a', '😀本本語本本本bc本語語bcé日é日語本abc😀日本a日éa本日😀bc😀語a本bcé本ébc語😀aa日本語a日本本é語日'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 60 line=3 name=SB buffer=1
2,3fold
normal! 2Gzc
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set fdc=1
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['😀é語本bc', 'hjfeeecfjeejdeabfgcefcfcieccgcfgffajghheaghecefehgbfhdhjbeji', 'ffaaifbdghheechjbhaeajdjcjegdd'])
2,3fold
normal! 2Gzc
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(3, 79)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
call cursor(3, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cpo+=n
set nowrap
set scl=yes
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	zzz	 yyx 日 zzz 日yy	日 yyyy	x 日yyzzzzzzx zzz日	zzzzzzyyzzz日日zzz', 'bffgi'])
2,3fold
normal! 1G
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 79)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set scl=yes:2
set scl=yes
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
call setline(1, ['bgbjfeajhagijfgdaaabfagcbhgcga', 'jfgff', 'zzz	xyyzzz	xzzz zzzzzz	 日zzz日x'])
2,3fold
normal! 2Gzc
let g:r = []
normal! gg0
call cursor(1, 79)
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['cdifbdbjjdidhicibefeiiaajjbbjacgbhffjbiiabgejdbadaficccchiafdbbejifajaifddgbgaebbgjjcchajjahgbijhica', 'beta epsilon theta epsilon gamma zeta lambda gamma iota lambda eta alpha gamma zeta eta beta epsilon', 'eagbihdiffahgedaffaieaggibcgdfgaejhccgicfefhecgahcheeeadaffj'])
2,3fold
normal! 2Gzc
let g:r = []
normal! gg0
call cursor(3, 40)
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['ehifi', 'gbfhdciahaehebaebehffehdcidgdecjfjcaifjfcgabeeiihbbajcaeiigj'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 95 line=2 name=SA buffer=1
2,3fold
normal! 1G
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cpo+=n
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
call setline(1, ['😀日a😀日', 'zzz	zzz		  日yyx x日xyy		 yyzzz	', '語日a本a😀日é語éaé日😀日é語日bcébcbc日😀日本a', 'gamma'])
2,3fold
normal! 1G
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 79)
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
call setline(1, ['bhcjbbccghffghaeidaidjdghfgfjhfjfgjchjbejhibiejbdgcjhgffgfed', 'é😀bc本日😀日bca😀日éa本日bcbc😀語😀a本日本abc語bc語語本日語語a😀bcé😀語本本語語bc日語😀😀é本a', 'delta alpha	gamma	delta	delta	'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['lambda epsilon epsilon theta beta kappa theta mu zeta delta beta lambda mu gamma epsilon gamma iota ', 'ghagj', 'jfedb'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 68 line=2 name=SB buffer=1
let g:r = []
normal! gg0
call cursor(3, 79)
call add(g:r, Where())
call cursor(3, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cul
set scl=yes
set scl=yes:2
set nu
set fdc=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日	zzz', '日	zzz	 x	 日xzzzx日xyy		 	日xzzz日'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set fdc=1
set cul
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
call setline(1, ['habac', 'iiddjbecabicbgaeaehagacdgjgdgeifbdeeaihafacbhgjedahadjchbdhi'])
vsplit
vertical resize 20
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
set nowrap
set fdc=1
set scl=yes:2
set scl=yes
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
call setline(1, ['beta ', '😀日😀😀語', 'delta	beta		alpha	delta		alpha	gamma		beta	alpha	beta gamma	'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set fdc=1
set sbr=>>
set cpo+=n
set scl=yes:2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['mu be', '😀語a本語'])
2,3fold
normal! 2Gzc
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(2, 79)
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cpo+=n
set nu
set rnu
set nowrap
set fdc=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ébc😀本ébc語a日日a日語語a語😀😀語日ébcébca本😀日日😀a日😀ééé語é😀a語本日日😀bc語é日😀ébc本日', 'alpha'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 68 line=2 name=SB buffer=1
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 79)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cul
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
call setline(1, ['beta		gamma gamma	beta		beta delta gamma delta alpha delta		', 'beta	alpha	beta alpha	alpha beta	'])
2,3fold
normal! 2Gzc
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 79)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cpo+=n
set fdc=1
set cul
set fdc=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['é本ébc😀abca語a語aéé語本bc日😀日語éébc本bc', '日x日xx日xzzzzzz	日zzzx日	yy日yy	xzzz', 'fdifhaadcdicbhifecabiigedccfgcibajhffciadffbdaebcagecbcgjhfc', 'hbbejchacfgcaddgbfbfbffiebgjbeicagjbifhbidchjdecdfccjjgijjfghdhiegehgfgajghbjhdgafcfhfhbebdjcegjcccc', 'zzz日yy'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 6 line=4 name=SA buffer=1
let g:r = []
normal! gg0
call cursor(2, 79)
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
call setline(1, ['alpha alpha	beta		alpha	alpha	', 'é語語éaé日bcé😀本語本本本bcbca日本é語語日語語語abc😀語a日日語本bcé日本bca😀😀a😀語bc日é語語a'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 79)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set rnu
set scl=yes
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['jcjbg', 'cdfgc'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 79)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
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
call setline(1, ['theta', '本😀日本a本語😀😀😀😀本😀bc😀日bc語語aabc日😀語aé語é😀aa語😀日本😀aabc日éébc語語a語日bcéaé本', 'x	日x zzz	zzzyyzzz zzzzzz日zzz  	zzz		zzz 日 x日yyzzzzzz 	日xx日zzzxx yy日zzz日zzzyy 日	zzzx  xyyxx 	日yy zzzx', 'delta		delta delta		delta		alpha		beta		alpha		gamma	beta	beta alpha alpha	alpha	gamma	alpha	alpha gamma	'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 92 line=2 name=SB buffer=1
2,3fold
normal! 2Gzc
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set fdc=1
set nowrap
set fdc=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bdhbfggceiebedajaehjffhcjcffjjfagdajaeghggcbiacghcjegaajabcf', '😀bc本éé日日😀a😀語bcbc😀a😀日本日本é日😀語aé語'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 8 line=2 name=SA buffer=1
2,3fold
normal! 1G
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set cpo+=n
set nu
set nowrap
set fdc=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['fjhcabbidcfbagjbeehgeiehfdcbdf', 'igeffchdbdgbjgedheciggbfdafghb', 'bcbc😀a本語本😀日a本aé😀日bc語bcbc日本ébc😀'])
2,3fold
normal! 1G
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set sbr=>>
set cul
set fdc=2
set scl=yes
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
call setline(1, ['ddbdecbihhcfcejbeacjjceajedbdhdjbfefgiijjedhbagfebfegegcfgfj', 'delta		delta		beta	delta delta	alpha		gamma alpha		delta	delta	', '  日	x日 yyyy	   xyy日 	日	yyx		zzzyy 日	  zzzx日  	xyy 	日	x	xxzzz'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 56 line=1 name=SA buffer=1
sign place 19 line=2 name=SA buffer=1
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(3, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set rnu
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['zeta alpha iota kappa eta zeta', 'iota '])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 48 line=1 name=SA buffer=1
sign place 60 line=2 name=SB buffer=1
let g:r = []
normal! gg0
call cursor(1, 79)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set rnu
set nowrap
set fdc=2
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['epsil', 'gcbff'])
2,3fold
normal! 1G
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set rnu
set sbr=>>
set fdc=1
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cedifichjejaficacfdjjaeacjhjbgbbacjhjeagaegbgfgccjhfjaiiaibhaibagecjhebehhjhicfjijjgdfedabbedgjcajbd', 'lambda iota kappa beta eta zeta alpha mu gamma delta mu beta', '語aé本本語😀日é😀😀本bc日aéa日本é本😀本bc😀日本bc日abc語a😀bc本😀語😀é語語日😀😀é日日éaa本abc本😀本日語😀é本bcaaaébcbc語😀語aé語日語😀bc語日😀本語éébca本'])
2,3fold
normal! 1G
let g:r = []
normal! gg0
call cursor(2, 79)
call add(g:r, Where())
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
call setline(1, ['ehfcgbcheigbceadjcejjdhhcegagcbjbefcgbffifgejbcffjehfjcaedjd', 'alpha		beta	delta	beta		delta	'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 5 line=1 name=SB buffer=1
vsplit
vertical resize 20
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
set fdc=1
set fdc=2
set nowrap
set scl=yes:2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['lambda kappa kappa epsilon beta iota gamma kappa gamma delta', 'alpha	gamma alpha beta alpha beta	', 'alpha delta epsilon lambda lambda delta eta zeta lambda epsi'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 40)
call add(g:r, Where())
call cursor(1, 2)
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
call setline(1, ['日日日x日		 yy日zzz日日yy日xxxyyxxzzz日yyx 	yyyy xzzzzzz  		 zzz		日日 ', 'xx	xx日日zzzzzzzzzzzz	x	 yy 日日zzz'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 95 line=2 name=SA buffer=1
2,3fold
normal! 2Gzc
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 40)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call cursor(2, 79)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set scl=yes:2
set nowrap
set cpo+=n
set fdc=2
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
call setline(1, ['beta		gamma		gamma gamma	alpha	beta		alpha delta	gamma		alpha		', 'yyyy '])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 80 line=2 name=SA buffer=1
sign place 80 line=1 name=SB buffer=1
2,3fold
normal! 1G
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set scl=yes:2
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
call setline(1, ['日zzzzzzx 日 xx  xzzzyy  	zzzx日日yy日xx		zzz日x日x日		日yyzzzzzz	 xyy', 'dceafgfbifaechdefabffebehfghcgbgifeibgahifhbadchcacjeecebfie'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 68 line=1 name=SB buffer=1
sign place 83 line=2 name=SA buffer=1
2,3fold
normal! 2Gzc
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set scl=yes:2
set nu
set sbr=>>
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
call setline(1, ['lambda gamma iota kappa delta ', 'jdbfg'])
sign define SA text=>> texthl=Error numhl=Search
sign define SB text=!! linehl=Todo
sign place 86 line=1 name=SA buffer=1
2,3fold
normal! 1G
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(2, 79)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set fdc=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['😀本bc😀é日語本日😀a本😀語bc本aa本日bcéa本bc語abcbc日本😀éébc語bc語日本a本bc日bc😀a語bc', 'kappa iota eta beta mu kappa epsilon epsilon alpha mu alpha ', '😀bcbc'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set fdc=1
set scl=yes:2
set fdc=2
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
call setline(1, ['alpha', '日日日x日	 zzzxzzzxzzzxyyyy zzz	zzzx日zzzzzz	xzzzyyx xzzzxzzz	日yyzzz	x		xxyy	zzzxzzz	yyyyzzz日zzz zzzzzzyy', 'fccej'])
2,3fold
normal! 1G
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set nu
set scl=yes:2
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
call setline(1, ['yyzzz', 'gijiacahhefbhcdeagcighjgifdaaj'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set fdc=2
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['abcabcé😀é😀é本日éaa本é本😀😀bc本語éé😀éé語é本bca本語é日😀日😀é語😀😀😀a😀日aéaabc日語bcé日😀é語a日bc語bcbc😀語é😀日語日bc語bcé😀😀a語😀本日aébc語', '本語日bc', 'delta	alpha	beta beta		beta		delta		gamma	delta		delta	delta		delta alpha		alpha delta		gamma gamma	', 'bhiadcechjdijcbfcedfgdchfdbdajhhhbbdafhficcidhjdafhihbjaigae'])
2,3fold
normal! 2Gzc
let g:r = []
normal! gg0
call cursor(3, 40)
call add(g:r, Where())
call cursor(1, 79)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
