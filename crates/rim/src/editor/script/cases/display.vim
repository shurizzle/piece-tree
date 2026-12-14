set nonu noru nosc
set display=msgsep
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
call setline(1, ['f gdbihed hjaebcic bcffj fjd dghhacafefeacgbeiaccjiggcigfddeifdfjj ae beehcccbegjg fib j gcchh ehfi ecjhiabcifiace dce edegcgcj ie bjjihedddijgeecdfaefecgg ib e', 'xx本é日xaxax本日aa日本é本ééaxéax本本日本éa本xéé本日a本éx本x日日日日本axa日本日x日本日日日aéa本x日本é本x本xxx本日xééx', 'bbbejjbaegeaegiieiabfijbh b gdi ibfiehehbfaia iccbddgddjceje', 'aéa本aé本éa日日aéééé日axa日日é本a日a本本本éx日本xéx本a本本xa日x本日本日日', 'cgfjdfiha '])
vsplit
vertical resize 40
resize 6
let g:r = []
normal! gg0
call cursor(5, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,truncate
set scl=yes
set nowrap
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
call setline(1, ['xa日日xé日axéx本é日aé日ééxa本a本ééx本本é', 'xééaxaabbaxbb', 'hjjaji dig', 'caeifhieih', '本xxé日a日本xx本本日aéxéa本aéa日a日x日x日本本日本éaxxxx日a本éxx本日xé本'])
vsplit
vertical resize 40
resize 4
let g:r = []
normal! gg0
call cursor(5, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(4, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(5, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['éaéx本本本本日éa日日x本', 'dghfhahacccci  bid b g b j i cggjdjeihfdbj edcbebcchdajgcaed', '日本a日日x本本日本本本日aé日日é本éx日x本xa日a日xé本日本本日x日日日日x本éxaéxax'])
vsplit
vertical resize 20
resize 4
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,uhex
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
call setline(1, ['bcibbifhhagejcfjadejejebjcjhgehiddid jchgfdaichggbfcdbgdgbhi', 'éaééaxbbaxxbéaxaaéxaaxbbbabaaxbbbbbabaab', 'gb i  dcc gjajddacajgb ibi ecj aeibe aijfa i ec bbdeg fefbfj efheadhecjbbb efe aaaejcjhgabicfjd ffbiijbjihageifehhjbdae aaajhicfahaf cb bgf ifaiffcbjhgafdajjf e', 'h afhbg acfefhdhagb efchidhga '])
vsplit
vertical resize 40
resize 8
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(4, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=msgsep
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
call setline(1, ['df  djfjcaacgbfcheefeahcgfb aef ahi hajcjhhaf a bgae hjh hadc jdfae acgjicadhcjfecfabjcabfaghegehebbdfgicacabj bcbefijebihaicaggchh jiafabjaebbeijja bebjda iife', 'aa本本本', 'fhhcchahdiagd  hejfffahad fhghfeicfgbaj ai ggijedijcdedcijcbhc edh ahgdfbjdhe bjbifbigdgh gbfhbfbca hbedhehchajgidhcdice a iee jdfegddffghffahjcbj bcaai fghceeg'])
vsplit
vertical resize 40
resize 8
let g:r = []
normal! gg0
call cursor(1, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate,uhex
set cul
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
call setline(1, ['d  baj fedjjfcb hccgfceihhgecffidbb agfcebbehifeaidebg dichb', 'éxbéx'])
vsplit
vertical resize 40
resize 12
let g:r = []
normal! gg0
call cursor(1, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline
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
call setline(1, ['aaébbbbbabxbxabaééabxaaxbééxxbbxbbaxbé', 'gijfd cga cebichhcfgca iegjbibgahcbdaehhfbifefegijdiba cb ibhaibdc aggafgd dbdjfjffdijgjajbfi ihihbbf  j geagfbdiddjb bciii dafgebd fbbeghdeacj jf hdfcd gajbjdh'])
resize 8
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=msgsep
set sbr=>>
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
call setline(1, ['xaxbaabb', 'xxxxxxé日x本éxaéé日日本aaxxa本日éxéaé本éaxéxxxa本x本aéé本a本本x', 'bxaabaébxaxxébabééxxxxaaxbaxaxbaéxabbxéxbébax'])
vsplit
vertical resize 40
resize 12
let g:r = []
normal! gg0
call cursor(3, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,truncate
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' jhe cbdghjah ifcgibdhifii ebfbia f bhchdfhgcie caeegcabfgjfbffi dbchif  fcb egebajiggagajdfhe egiefajgchhbi gfegihhj hgigijgaabfjifdbe afdebegg jhbiiajceia aja', 'bgigjabfjdiajgfi aaihbeiajbgaaifhibhgdbfg adjbefddjhchfjchfd', 'jidehcadijheg fjgahieajfbciccficjc dfjdhbbcicbiegh bifecd bb', 'hggbediicch beieacghjeigbfegaegdacchfchabcgfehciiheiedigdh abbaajbcaegbfdjaccefjdfhfdbeji aic hjiad ', ' ecb  gfjg'])
vsplit
vertical resize 40
resize 8
let g:r = []
normal! gg0
call cursor(2, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,truncate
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
call setline(1, ['fcecbeieeajaheeaae hebdeha ahd', 'fedjhf c bii bhbegab ch cabcga', 'fdabhchaghihhjabci dcha bcdabieadcbifjciibeaghdjfjghdddeachhhaijcadhfcbhcfheeicgcjedgeagaj feebcachgafgebehigheedgfjccigjbieiebbea ffcdab ebh aibgjjc hedbjjedag', '日é日日x'])
vsplit
vertical resize 40
resize 6
let g:r = []
normal! gg0
call cursor(3, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=uhex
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
call setline(1, ['id jfghf d', 'die agcjceabfagcbha ffchaegj d'])
vsplit
vertical resize 20
resize 12
let g:r = []
normal! gg0
call cursor(1, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=uhex
set sbr=>>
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
call setline(1, ['jfib bfa  ibhbeebfab bbjeieedb', 'jjdfcbhjbd', 'x日日日本日axé日xax日a本日xx日a本本x日本ééé日axa本a日日éx本a本xx日a日éaa日本本日x本a日本日日xéxxéé本本x日x本é日本xéax'])
resize 4
let g:r = []
normal! gg0
call cursor(3, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=uhex
set nowrap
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
call setline(1, ['cbccf cbhe', 'aéxbéxaébaxxxbaébxééabbéxaééaaxaaabéé', '本xa本本a日a日aé日xxx日é日a本x日日日本éaé日a', 'éé'])
vsplit
vertical resize 20
resize 4
let g:r = []
normal! gg0
call cursor(3, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate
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
call setline(1, ['日aéxé日本本é本日é本a本日a本éa本éxx日日a本日aéa本éaaxaxaaxé日éé日aax', 'xébébébéxéaébaaébébxxxééaébbbxxéaxbbéébaébxéb', 'xbb'])
resize 8
let g:r = []
normal! gg0
call cursor(1, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,truncate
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' hcfc aefd', 'aabhccjbcdh hgbfbhbfifcgfcjefcdejd jidiaib bedafgjf fhga hhf', '日éaé本日日é本日x日xa本xéaé日xxxa日xé本ééx日x日本日日aaax日本x日本axxaaaé日é日éé日ax本x本xé本x日x日éa本日x本日a日', 'bcgcgefcga', ' ad iabjdbf ehgee baicffbfe ee jgdjidjfaiabgefbjidbfabd afgec ffhhibihbeicg cihe ejhhidbeijhebehfe b'])
vsplit
vertical resize 20
resize 8
let g:r = []
normal! gg0
call cursor(4, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(4, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=uhex
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['xaéaé日日日x本éx日xé', 'é本éxa本axa本日xéa日本xx本本aa日xé本aaéx日é日xa日é日éaéxéaaaaxaxa日x日本xé本axxx日éé本aé本本aa本日x本x日x本'])
vsplit
vertical resize 20
resize 4
let g:r = []
normal! gg0
call cursor(1, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate,uhex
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
call setline(1, ['aaeeibdjjiacbjgagjihdfgaebaa aijigfjc fihf be bc ggcjficeh b idecji gjebhgdhiaagadbacfdfdhhhjhfehciiebfh d djbjd igiaggdidhfjjhcbh  hj aj hdbhbhba faed hcffjagj', 'hbbd bdadabjjh ehihfbhiaehbdjf iecjgeiighg  e jbhdbigfi he e'])
vsplit
vertical resize 20
resize 8
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=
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
call setline(1, ['a', '', 'agdec hfd jcffebdgjbacaffec j hbehceiacieghdj jbhjhc efgdgch', 'bbbabbéaéxééxéxaaxaxxxabéébaaéé'])
vsplit
vertical resize 20
resize 12
let g:r = []
normal! gg0
call cursor(4, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(3, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=
set cpo+=n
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
call setline(1, ['a日xéé', 'ébééxxaaéaéxééxéxaébxbxaxébébbabbab', 'xé本本x'])
vsplit
vertical resize 20
resize 6
let g:r = []
normal! gg0
call cursor(2, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(3, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,msgsep
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['jcjjjcah jigig ghhbhgfbfeaeechfjfehjhhebefbgdc bcdbhbaciadg fbjeeahjjhbcbjdjcc  aeagfhdgdc ebeeadaecc eehdadh a fjhdbhabgfei hafihagcghhaigfaiidhidhfihfdhh jfcf', 'é本x日a', 'dajb cfcfibciagcbbcejeafei hhaid g  jbiiajbffbchehecejjbajgechedeahbdhbihcfcigicheh bbfhaedcfgeghdgagjgf hfihefgaedjfgbe gaigcecdeab hhadgdgadc dfdjjgii ejfhhj '])
vsplit
vertical resize 20
resize 12
let g:r = []
normal! gg0
call cursor(3, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate,uhex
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
call setline(1, ['é本ééaa本xaéééx本日本ééx本xa本本é日日日日ax本xxa日日本a本axa本x日axaa', 'hjeifagaiaaidffifdafbghfigb ghhgifcajjgjhdidgifaef bgfjjhfajcjjcjjcdiddfdecgjceeaieeb ij jb hebaaidceedjeffeeibee deghgbciafbfjegdc dddgff ica daaghdcfefghggcai', 'a日ééaa本a日日本xxéa本aax本a日ax日日本x本x', 'a日aa日é日éa日x本日日日a日日a本本a日本日éé本本x', 'ah  agj bgdfjfc c aejh e i ggi'])
resize 12
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,msgsep
set rnu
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
call setline(1, ['bhaaeiahggjaghagijgbhfaafc cah', 'aé日é本', 'bfbejjbjb fdaabaefgijgfbdjeeiefhichhfbdaaffcif gjbbbijci adaafeiabfcecf  cdi ibii bjc acgiceef  dh degbhjddfbiecffighbg eiajjedjbibcbdgdc jjacgijce  fdddhgb iff'])
vsplit
vertical resize 40
resize 12
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['xa日本本本x日日xx本x日é', 'a  hjajhbdaihheb ijjgcd abcchgdigdcdgfbjiebcchbeajab fbid hijagefafbjcfbbaibhhhgbhac d ibhfcidhgdcijbgi chajfhcidjgdegf ecdgje gehf d  ichdjggfhighc afgj ighfca', 'a ddhgcigbhj  jeaiaegiecjjidjcci eabefac cejdgfgd fggejcg aehfhegebgegfh dbag j afijcehjjbafcfdifdeighb dj dgiac cdiabhifhj  gj ibffgbfcacdedf igjifjhe ffih dha'])
resize 6
let g:r = []
normal! gg0
call cursor(1, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,msgsep
set rl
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
call setline(1, ['日éx本x', 'xa'])
vsplit
vertical resize 40
resize 12
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate
set scl=yes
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
call setline(1, ['gdi f gjdbhccjedhicbfcgb dbgfffahcjdaadiaacaggjafbaigfcg igg', 'hihi ajdjdabijjhajajfgha    cc', 'xbbéxbxaéabééa', 'a ibjgjcigghj ihaebfa fcficichc ejdca i  edbjj hfdidbi cieebgaciiibajhia fjgeadcicegcgbchb fif d daj'])
resize 8
let g:r = []
normal! gg0
call cursor(4, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(3, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=msgsep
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
call setline(1, ['djjccefij h eig jeibheaijdf dhadjagdffhjhjjiejjie iedjidhhbj', 'ffcj djcbf'])
vsplit
vertical resize 40
resize 12
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=uhex
set sbr=>>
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
call setline(1, ['c idiieigihbaefg did hddag hbddc cajgih eedfgbgj ge bae ci f', 'x日xa本a本x日a本x日axa日a本xaa本é本xé日xxxéa日aa本x本x日本日本本本xaaxa日ééaxa日日xaéx日本éxéxaéxxé日本xééx'])
resize 12
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate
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
call setline(1, ['a本aa日', 'jfdieii fdebdijbajfehcbc b dej'])
vsplit
vertical resize 40
resize 12
let g:r = []
normal! gg0
call cursor(1, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=msgsep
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
call setline(1, ['bj db cgcajabc acbeceaiijfdjcfbdjaieb bedah agchddcaib faebjfj gdffeabhdjedibjffi dcjdee fc cegfgcbi', 'gghhgbijfhcjdghbfaeihgeffhahefafe dfecbfeeaigfg adcabibfihhbc hchfefdjhdfaffjjeafhaf agagacaidfacaafg gff cighecjegecidibajjageajj bbegijbihjhiefhbdjibdabhfgiha', 'aéaééxbéaxaaxxbaababxxaéaé', 'ééaaxxxxéa本本日本本xx本日日本a本本axxé本本', '日本xé本xaéxxx本日é日x日日本aéa本本x本日aéaxx本éé本日x日aé本xxxééa日日本日本本é日é日aéé日aa本日éaéxa本xx本日aé日日', 'jifhiigedjhacif ehcdec ehiccjbcijaijdggfaa  gchbibcgach icac'])
resize 12
let g:r = []
normal! gg0
call cursor(5, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(4, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(4, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=msgsep
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ébaébabébbéaébééébéaxééé', 'éx本日x', 'bdddg dgifbacbfffic gefhifadj iae dhijibi edf fdcbgghah cgeeedhedbhjedfdbb iidddadcceghhaffe bffeddb'])
vsplit
vertical resize 20
resize 8
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate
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
call setline(1, ['idegddcfa  fafbbgbiebhj hchhjf', 'e edicbgjfgjh g fddddd aehfhci', 'icefiigcdhdef bijhgaejbegfbjbd', 'bbe egjhhebahhcj bdajbdjighij ecdeghdfaifchgce ehg hfiebibjidagiaeggafhiggiecaagffb fjgfiebfjafibcabgbcbjijcbfabdegdijdjjhgafbc gddiib baciegfhjcffaif gjad effa', 'ehjaie ecb', '日ax日xéxxaxxééxxx本é本xx本本本日x本a本xéxé本xaé日xé日x本本日日本éé本'])
vsplit
vertical resize 40
resize 12
let g:r = []
normal! gg0
call cursor(2, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,msgsep
set cpo+=n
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
call setline(1, ['éa本é日日本aa日xxa本本a日本ééaxaa本axxx日axa日éxx本x日x本aééx日xxaaa本xxaé日aaéa本xééxé日日日ééaaéaaax', 'xxxééaéa本ax日ax日', 'abfbjehcjbiehaggbic ihjgfgagabdjdffieedfbfeaii eh j fabheafjhiggbjihbjfbjbgeeaaficccdhbeiifj dafcgjc', 'gf eaj be b bjeegji cac hfgg ibibf fbiaiihcj bihdfd hgeeejacehe bidgj bhf ejhhc gggjcgd edcbjd cjafjjjceggb bf b djbfgijdbhcaafcebhhjfaibf d iiidagfbcabhaiegfc ', 'fhiefedfdacfhhjhfii bcjfgcjidfjj eeeaiaiibbfedfaaaddagiifjac'])
vsplit
vertical resize 40
resize 4
let g:r = []
normal! gg0
call cursor(3, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(4, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate,uhex
set list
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
call setline(1, ['agagficefbehbigjgceiaaijfibgebcfae  badadgacdddj jifjh gcbbbegecaicafccfihhbdcd jeggfigjbhffbijifhidjjcabgiaj aghhheigibbecgageabhcjagfihcabgdfidhahjjbbj ihfia ', 'iedbjffedfijffag ijhbjgfjdcfiiefhg iijdjijgijgga hfjahdcdcdi afff ciifheeh jcfgcghiddhdjjdcj  hdefjd', 'xébabbxbxéabéxééaaxbab', 'h ahedca c', 'axbaaaxxbaaaéxébxbaééxééxéxéabéaxéxaxéé', ' ajfddjd b gg chdegbdf de jfbhhhhhjffjfj jbjifedehbcahbj  hihhb dghecfaidieidhbiehgf ffahehiaciiebdf'])
vsplit
vertical resize 20
resize 12
let g:r = []
normal! gg0
call cursor(5, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=
set rl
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
call setline(1, ['éa本a本a日x日éx本日éa', '本日日本x', 'jh ffbfgejdfcfbg edijaachaabahfdbjhedhjibfjabccg bedj acaafhdia  beiajgicje aifjd jdhaag ifeeaaja f i igd bgbdfjcde dgdbgedcbfehfccdafi ghjiifgdgigbejjcgcddjfg ', 'bxaxbb'])
vsplit
vertical resize 20
resize 12
let g:r = []
normal! gg0
call cursor(2, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(3, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,msgsep
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ahdagcfcfg', '日a日日a日aé本éxxxa日éxxaaa日xxa日éé本x本é本a本a日x日éx日é本x本aé本éa本x本xééé日本éééxééx本本日本x本aaé日é本本', '本日é本日é本éxa日éaxxa日本日éx本本日aéaéé本', 'dbicjfjehbb jia bicjceahdbf aibdjadea jjhaehcjfh eae fabcida', 'faaiahagdajghehabhaifgaef jfeaeifgeaf ejcbaejccfghciecdij ccgcbgbab ebhjdgjhheijcgegf iibcafee  aidj', 'béaxbxaaaa'])
vsplit
vertical resize 40
resize 12
let g:r = []
normal! gg0
call cursor(3, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(5, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,truncate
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
call setline(1, ['xaéaxéa', 'cdedjf  aabbjbc df hjdfhc abhgecehgeiifj cabjfgbjd cd e jbb ehiibfi icbecaeiagiihhdei ajiecieb eehbj'])
resize 4
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,truncate
set sbr=>>
set list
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
call setline(1, ['chfhhjcgiii abghdadje c cceacchaiahefacgb ijefjfcabhijhihffe gfigg ghcf ddddie cjjjefdff  c cbgjfjhhjadafcabcbaaaahgebgh ecgfhegdaiadicighcdd dfiebjgeej be hi d', 'cihfjacihhbii dghhggc bfjifbia'])
vsplit
vertical resize 40
resize 12
let g:r = []
normal! gg0
call cursor(2, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=msgsep
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['feihdifagbfihdab heaigjiihadcjdcgidcc ahaefaedeafaegdgjbj fbfbeg  ghhgafege ehiadjadbhdgci b afe  hc', '本x日xaééaaaé日é本aéaaé本a本a日é本xaaéax日本日ax日xxéa本aax本xé本', 'hfjbggjgijcdchgdhejigbajabjbgf', 'aé', ' gga a ehiif  hdhhiac jgijeiciahfgcaaabhg iiibjaicdiajfcabiefbeffe jhjaa  jidjhchigfeiffefe fbaediii', 'xxéabxbb'])
resize 4
let g:r = []
normal! gg0
call cursor(6, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=msgsep
set list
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
call setline(1, ['é本ax日本日xxéé日aéé', 'x日本aaé日aa本x本本xxéx本本日ééa日本x本a日axéaéa日aé日é本本é本x本日x日é', 'afajffiaebdgb cbeaafhgiibddbha', 'éabbéxéaéaxx', 'cdie diebh gcbh hbicai g dgc ejidc g b j cbfdbhhhbhb jcbchfcciaebjbeefj  bhah ebfadeidaiaebafiaaicbb'])
vsplit
vertical resize 40
resize 4
let g:r = []
normal! gg0
call cursor(5, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(4, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(5, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate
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
call setline(1, ['fdaecc fiebcfgdhefecggjgea ecafibidhhgbgacijaaiefcdhfhci eb ', '日éé本ééé本axxa本a日xx日日x日é本xééa日a日日é日éa日axa本本日ax本éxa本é'])
vsplit
vertical resize 40
resize 12
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,msgsep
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
call setline(1, ['abbééxé', ' d chihgfhcicfie fgbfghcgajgdi'])
vsplit
vertical resize 20
resize 6
let g:r = []
normal! gg0
call cursor(2, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,truncate
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['é日aa本日ax日xxéa本é', 'cjhfacibdh', 'hfgceihiffchfccfedhba djedb iacfji cibbieadbdjc bbfbc jciigj'])
vsplit
vertical resize 20
resize 6
let g:r = []
normal! gg0
call cursor(3, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,truncate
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
call setline(1, ['dfjhdafjaia cdebgbedddc dj bjjf diiid jeabhaicf dfijcacdhddggihecabfajcbhhcbdcgb  iie jh egihbggcdej daahbafbfehbfhajgbfbjdjb baacighdjiffeigjgfcgejcjafib edagi', 'xxaaa', 'dg  dgh bhdagfde jchgbecifbbjgddf bggehgei h b dbbhfgfeegdgfgheegjefbfbdb a ichi ea  bhdhd hihjf bhhbiicbafjgbbccd ebd gga ededd ca iiedjff fj ehfhiaj ehjfgjbcc', 'bahjjiib feifbf ibchfi  eebcbiddagchefbc iefcegaegecgcddhfdd', 'é日本aé本日本éaaé日本日x本本a日日日日éx日aaé本axé本本é本日日aéxx日日本x日aé'])
resize 6
let g:r = []
normal! gg0
call cursor(3, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,truncate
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
call setline(1, ['ébbbaxébb', 'fijgdfeej aiaajjhjgi hfd  cebd', 'xbabéééébbaxbxaéxabbééxabébabébxxééébabaaébb'])
vsplit
vertical resize 20
resize 8
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(3, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate,uhex
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['eagfij efi', 'faccb b higdjhifcd bbd ih fjhibcjbhjbfigdgdbghgj bh gjfiijg didecidehddfdagjbedbdieejfb jbgefgehjdgi'])
resize 6
let g:r = []
normal! gg0
call cursor(1, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,truncate
set list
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
call setline(1, ['日本本aé本é日日ax日本é日xa本日日é本日日本日aéa日x日éxaa本ééa本éxéaéaxx日é日ax本xééxé本a本a本x本本xé本日é本a本xx日é', 'x本日a本é日日a日日xé本x本x本é日xxé日本日本日éééx本本本ééaééa本axéa日aa日aé日本éaaa日xxaé日日a日本x本日éé日日éx日é日', '本éx日a日日日日é日éa日ééx本ax日x本日xé日é本本本本日a本日本本a本x本x日xaéxé本', 'abahcbdcibegjf dhdggjaehcdciij', 'ig gfhbhi adjie ieghdgeicjfchdfiiddaiadegeagiegjgjfffhgdbiib'])
vsplit
vertical resize 20
resize 12
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=msgsep
set rl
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
call setline(1, ['xaxaaéxaaéa', 'é日éaéé本本xxxé日日本éx日xxéax本é本日é本本本日a本a日a日xa本é日xéé本a本x'])
resize 6
let g:r = []
normal! gg0
call cursor(1, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=msgsep
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['c jeda ha hf geef ahggjjdbegcf abbf gdheeibafifgggfaaciaadidehahchhci cdibgccgbdcabhhdehcjafebjcfcic', 'a日axéaa日xxax本本本', 'dhbeibdggb', 'aijcegbcj  db djhcjgejhigijcbacjhfabbccehhgfiac bcbdjajhdhffdieeij fjfggcdjcbj bjfhcde idighghgia  c', ' ddefdejhidhcjdifbebfjg   gebfcejgaic fbbjjfdg  agb dh jjhihdfdjacjhjadjgcga hii idbh icdgdafjijicjh'])
resize 12
let g:r = []
normal! gg0
call cursor(4, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline
set rnu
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
call setline(1, ['bdgab ijd  ahbgjhedjhdjghcghegjibi b cggcgaebi j jc c  ijidg', '日本本éx本xx日éaaéx日ééa本本日aééxxx本é日'])
vsplit
vertical resize 40
resize 4
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=uhex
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
call setline(1, ['dbbccbehhjfjab abjjiacjcfjdchi', 'jj dfeij cbe acceigahdghheidcjfjhjdeihhafafjgigeiaajcca hjajgb   ahhhdaa jjjaghfecjc efbfbghgde cecc', 'iffgjjhhhhebegggciideiejjhadddjafjai hedbghcjgcffd cbigcgiidjjicbacdbabffeig cihfj jcfjcbbih gabiehg', 'b aieb abdhe hdjij dc edeh cab', 'ejihcdidaebdichbbcefeeehaha ajh ggdicgajjfggahbch gfdij hcjaij  bccbdfad cc bbibgifgji baddj ecgf  eab  baeccdicgifheaegbdabggf hge jdg fbi ieeecjjdfeiddjjfiice'])
vsplit
vertical resize 40
resize 12
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(3, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(5, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,msgsep
set sbr=>>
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
call setline(1, ['ééaxé日éxxééxx日本', '本x本本本', 'é日xxé', 'jdgaadjihhfd dcfdhajdga behcgdai hjbh acc hjbfjhhdh bagdehbf'])
resize 4
let g:r = []
normal! gg0
call cursor(2, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=uhex
set rl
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
call setline(1, ['hej ehfibhdfccfiaba ccffhdbhecieieeg  jbhbahfg daj accd babj', 'bcdbcgigejgbhheffcjceca g cbfjeagdecdghiab iiacaee diaaic i  ijed idgf egafhcchag  hhehfj eci ajahda', 'iej bghc  edcfd   aebbgaidfhcjagjieg egbhibdcddecdacfdcjiddjiag da gc icbejfff cdgahhe chahgcecdf jj', 'cebjagc   hiifcfacbehafedbjdee  cbi hhbhj ecagf fijjb fahah jijjfb djbigbaje jcjdhjgigcfegfggegif bajadcfeihehbhcffbejhbc  jfehcbi jffci gahgjghif g   gfjbbf j ', 'ae icjicbfi gagefaigacidahhje dfcjaabjjcefcjhjcgdiaja gifhga eici fjb bhdce iibhidfiecj j ga gbh jbg'])
vsplit
vertical resize 20
resize 12
let g:r = []
normal! gg0
call cursor(4, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,uhex
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['babxxa', 'fb  jiejaehcceeegibbehf  bfdfb', 'fh difgc ibfdcbci fjhccciafgfjjhiahhiee hebieebbbdgdbhh fcjf', 'cahgecbeigfbjcih bdjgae a eejaig djchejdbgfiih g ifeaedj dafbbcbgabidjgdjefibefbfgceiejdcdjebjchjcbhcb  hiic g dfhejjbjc c b bibjijb cegeeghei bjg cddaaddfheg a', '本a本ax本a本x日a本xa日a日日日ééééaé本日aax'])
resize 8
let g:r = []
normal! gg0
call cursor(5, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(5, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(4, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate,uhex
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
call setline(1, ['a本本本本xéxé本本本éé日日éx日xé日aaxa日xaxxx本x本a本x本aaéxa本日x本xé', 'aéaxébbxéxébxééxabébéxéba', '  gaheb ci'])
vsplit
vertical resize 20
resize 6
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=msgsep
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
call setline(1, ['ciehifbdia', 'icd  edfciafibffceadchajgb hig', 'x日本a本', 'xaéxax', 'jiia jijac jeabifi fhgi  dddah hbeiagfjaba fjfhjefegciggifibagjadbaedjejhabfiafffdgh cadi jadfccgddj', 'ddaahhde f bccdcjhchcahi jiibgi jfhbgac de ba jdae dch dej ddfdee ccihddijchjhbebjdgcgeigdiddahahcje'])
vsplit
vertical resize 20
resize 4
let g:r = []
normal! gg0
call cursor(5, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['xéxaébbabaéxbxaaaxbxaébaabéaa', 'ajcacdajbeeabcdgcf jjihifcfagg', '日ax本éaxééé日xééaax本a本ax本axaxéaé本本x日aéxxxéxx日éé日xxéa本日xx日本a日é本é日é日é日xa日xxaéx日aé日ax', 'giffjcgcfhabda baheb jabcjgcjdaddca gcidebjeghcjabeab b aie ihbbjgajjbjdehf efj  ijbaafaciebbfccehefcbebegf bjifcihj heddacjahbhfead dah dibadgdjjcecgfggh dfieh', 'xa本éaéa日é日本é本éa'])
vsplit
vertical resize 40
resize 4
let g:r = []
normal! gg0
call cursor(4, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(3, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=msgsep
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
call setline(1, ['cjeeijbahicihc egcijbhiaecaehchbjecdheieieieabiiejigh aag ei', 'babéxaébéaé', 'bééaxéaéxbéxbxaééébaxbabaéaéb'])
vsplit
vertical resize 40
resize 8
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate
set sbr=>>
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
call setline(1, ['x本日日é', 'éxxxaéabxaaéaaaaaaéébééxaéba', 'ghejddghag'])
vsplit
vertical resize 20
resize 4
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(3, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=msgsep
set rl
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
call setline(1, ['gccjgfcdbbfgdjaigdfggcbe fjic ', 'fbhfeg cbbabafeeihef gdhegijbcej e iggaf de cbeibij jgfgifhj', 'éxaxa', ' hb ifbagdd eeabeabbgehffbdfga heajj gjaghf gie ig cbabhdfbd', 'ghdahadahiididiajbaba jagageaejdbjdjific ijb  cba didaaehdch'])
vsplit
vertical resize 40
resize 6
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,truncate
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
call setline(1, ['xxéééééxbbbabébéa', 'jeggfecbad'])
vsplit
vertical resize 20
resize 12
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=
set nu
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
call setline(1, ['jgabgidjibedbahge g ibegdfjgbdcbe feb ghgcfjhidfafe ciadabga', 'idegg j bg'])
vsplit
vertical resize 40
resize 8
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,uhex
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['xabxaéééa', 'xabaxaaxaaxaébxabééaxbxéx', 'cchgbjdcec', 'xaxébxaaxxéaébbxébaxbééaxbx', 'xx日xa日xé本日a日axa日日a日本xééxa日日xa日x日日x本é日éaaéxa本日x本xx本', 'bjeagaag  dgdiegadhbafga dfac aaegjacbfddabdiicaahcabgbhac gg ddjf j  ag ach ifejjgfidhiigejcficffegdjcafagbgf deahha cadbdc  gacdebibhhdhdaggdhcbhjhfi ciefeb c'])
vsplit
vertical resize 40
resize 12
let g:r = []
normal! gg0
call cursor(4, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(4, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ag hhgeaaibfe hjabhefgeajjihhhadjef f aagha feadcigd fdei hg', 'hadeehabfgbfjahaefbiabeabgieac', 'bxxaééaxaaééxaxxébabébxx'])
resize 4
let g:r = []
normal! gg0
call cursor(3, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(3, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['éxééabxxééaaxbbaxébxbbba', 'ébéx', 'cdgbgchdibgjigaeddjabaedbgcbebiedf bghchifa jcgjbgiabejccdgedahjccgdgddgfajfbg fafjccehdigfh ffeeiae', 'ahebhfbejhafc di cjdjgab dacfiddffagb  fdedbijgeihjbibbegc hi  cjgghefbicgbfcegeahgbbgjcdfgfiieeifahdchcacfahjcb jaedf dcifacig gagdej bajeh daihfcifgigicd ad e', 'jgcdj c fdhejieec  bjgeahhfgbf', ' jgc gddg '])
vsplit
vertical resize 40
resize 6
let g:r = []
normal! gg0
call cursor(4, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(5, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=uhex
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
call setline(1, ['axéxbaéaxaaxxxxxbxbaxéb', 'abéxxxaaéééabbaxbbxbxaéb', 'hj  i bdhgdjjaja bdebacfdbbijfdbhbicbc ghbfag cdddaedabhj jj bagadafffbjidggaebc eghfffjbbh ahibjaah', ' acgdadjia', 'f hbf cacfdccb jcafdg dbifajabbjbcbgifjdhhgjbgeefed  fd a hecajehiaj accbfagaiejgeigddbhebdaghjj cca'])
resize 12
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,uhex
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
call setline(1, ['xbbéxaéé', 'ehajdjadfdacibiaehfhhge agjjbiiddaacgjhafcaddbc hcjceiiejgicibgbgbggbagbfgj haih dc hfgehjfcdedeiefe', 'a本aéa日aé本本x本日xa日aaax本日xa日é日本a日x本本日日xxax日axééaéaaéaaaéx日日日éxé日本a本xéaéxé本本本xaéxax本'])
vsplit
vertical resize 40
resize 8
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,uhex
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
call setline(1, ['éxéx日', 'gicdadja dadcigigdajhhihf gfadd a agcifgdgbcbdhhacf dgbdgadcihfbdaggafhabdachdi  hgjfghhbihfabhceidhe aibigd bcjhiadfgggj fjf  hcedajbaai j caceidfjab fefaffhee'])
vsplit
vertical resize 40
resize 12
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,truncate
set rnu
set rl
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
call setline(1, ['cgaefcgicgej ecaegggbajadijfib', 'acbigbajgb', 'x日ééaax日éa本日a日éaaéa本a本xxxaé本日日', 'efhfjdbfei', 'jgg gjjbdh bji ig ehjddb j ccghe hhbdhcejjj jfj jgecjbbiiejhaeaabhd cidgjahhe cdjejj hcc caibejehaighdce  bfjjgefcfdigf fidaegjg idcdd hhdegfchiih abcf j jjehae', 'bbxxxbaéaaaé'])
resize 4
let g:r = []
normal! gg0
call cursor(2, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(3, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate,uhex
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
call setline(1, ['日日日本éa本é日é本éxéx日é本éx日本éx日日éxx日日ax本aa本é本aaxa日本xaxéx', 'éxbabxxéaéé', 'aaééx', 'bxbaxbb'])
vsplit
vertical resize 20
resize 8
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(4, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=msgsep
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ghifbbbaabjgefgjefbjdjd  if  b d ibdeijiccjdcec jhha gegjjcg', 'xa日日日本本aéx日a日éxxxéxéaxaxa本a日aax本a本本日é本éaxx本日xxé日日x', 'xé'])
vsplit
vertical resize 40
resize 6
let g:r = []
normal! gg0
call cursor(3, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,msgsep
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
call setline(1, ['xaab', ' gfjfadgjdhbbg dhdjdgigcdjafhcffdbgdiagggjehhgefgchcjjajghgbedgdddgacgjhjfaffacceahchhi cjahechjdhd chgg gcdedgfcgjhgeaaecfaf cfabiaejcchjfiacebhgbabjhihcecajfb'])
vsplit
vertical resize 20
resize 8
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=msgsep
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['xax日aaa本xx日aééé', '日xaxé', 'aééa本日é本xx日a日本本本xxéaé本ééé本a本x日', ' gbae ejfaf chfhedihdjghhhaaej hjfffbeh acghai jjdefjbaaajgbgfacdhdbjgccaheahb dciaffhcabaigcjgc aib'])
vsplit
vertical resize 20
resize 6
let g:r = []
normal! gg0
call cursor(4, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(4, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(4, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=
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
call setline(1, ['gjgfffjcbdbf b bffbegfbc gfcacbfjca bdjc igffdeiiagadgdgg f ', 'aidjaihaeebch jjahjeeeedhahbfdfbicieidjgijebcahhbjie ebbahffccachgggjeedchegffacbh bbfdbiehgechfj efchefjfhee  jid ddgjhghbdb iefiadhi adjcbchbdgdfaiehdjbggdaae', 'gdigcbe ajjeabadhehgce cdaj i dh gihiefgdifdijadjeciciiaiefj', 'heheihejighebicdbdejgaibaajbbidhfccig iahdgiegeficd gjehfgfd'])
vsplit
vertical resize 40
resize 4
let g:r = []
normal! gg0
call cursor(2, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(3, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(4, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate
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
call setline(1, ['éébxéaxxaxéxxaébab', 'éxaééxééxxxxéxbaaabxxxbb'])
vsplit
vertical resize 20
resize 4
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate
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
call setline(1, [' adhb cdedg bjgb hdcijgc hg eh', 'a日a本本', 'hfbdjhbji  b   jfcafdijabjgiabbdbbje ee hccjbebfbbdjahacgdecggjidbehcjchdafhbdhd aaid baffbfjahjbaaj'])
vsplit
vertical resize 40
resize 4
let g:r = []
normal! gg0
call cursor(1, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=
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
call setline(1, ['日ééé本éaéaxé日é日xaéaaé日xxx本aa日a本日xaé日xa日日本日a日éx本a本日本', 'djfg ihbhc', 'xééx日xxaa本日日éa日é日a日本aax日日éa本本本ééxé本本a本ééaé本日x日ax日x', '本a本a日a本a日é本本x本a本axaa日aé日日é日xééééx日日é日本aé日xéxé日ééé日axé日本éxaéx日x本a本日x日éaéé本xaaaéax'])
vsplit
vertical resize 20
resize 4
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate,uhex
set scl=yes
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
call setline(1, ['日éxxaxa日é本éaé日日xéé本éaé日aaaa本aaé本本日日éx日aé本x本本日éxxx本', 'eeijhaiiggegfg dhgdfdccigfgaiafbe dbcagebjbajf fjajcd h  bgc eahbddcfcceje cfe ebjceidihdjcijcj fbfdhechgddbjcfiaccbbdhghfeafdhjifbcehbhgcdfhi  fa ddfjj bjbaidi', 'éxx本aé本本a本本本本xa本é本ééé本a本ax日日ééx日日日a本日éxéaé日日é本xééé', 'ihigghcaafdbfbei adfiidbgbfgdghigiefdehccjgefd fb ifejdicajedbgbjc  fbjfb dbje adffii bdefaeiacbib d'])
resize 12
let g:r = []
normal! gg0
call cursor(3, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,msgsep
set rl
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
call setline(1, ['ijadacjfcdfajje fi gcbeggc fiihfiedgfh ebdaebbaadeadiijjbfaj', 'hecajhibjdifbgagcbcdcbaedhcfgd'])
vsplit
vertical resize 40
resize 4
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,uhex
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
call setline(1, ['本日本本é日xéa本é日日xx', 'gaehidbcfjecahidgbadadgjhbc dcdgjdajdjih ce a ffjgidhgcbjbjececfi gaiiefehfbbcahfdeie ebfffahghicaba', '日本xxa本é日xxxa本本xaax本x日日é本éé本本日a', 'jgcefecdid icfbacffghcjjcdcfcgiaheghegbbe iahjhihefbghjbcgbejgejedcddbjheicgjdjdaf ffigbidjifejcbfjgc gic gdj abgefdcgajaicijcbfedfeajhbgehecichc aji j caeg dcd', 'hjbhficcaa', 'ih gghhcia cejhdf c beba cffhe dg jdghge aegfadgeehc ffjaeg '])
resize 12
let g:r = []
normal! gg0
call cursor(5, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate,uhex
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
call setline(1, ['ééxb', 'hhdbfafg h jfdcaadhihadcfbacd ijccbghaii jf fjcfd ihf dejjjbhjhbejbi ei eeja icffdgecjiifhhebgajfci hbfdecegibijjhfdjidihceajjgijejcacba jbagjiddfef   chhhhbhii', 'xa', 'daaejeefdjdjbbacf  dbei jdcdachd ccijhahg jdh d edfag dhcjegbde igejhjhbbh haagiadeccaffchfhgiab dbebjh gehbfgdgbgegdhjidbfbadbi ccbegfafhegacafb cfadaaheibifch', 'xé'])
vsplit
vertical resize 20
resize 4
let g:r = []
normal! gg0
call cursor(5, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=msgsep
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
call setline(1, ['éé本日本日xéxxaaéax本xaaéa日本x日本日éaéé本éaéaééx日aaé本éxxxéé', 'aax', ' ghicdcbhc a abffehf cdhdffeijedhdb fe efjbeihedhedbbijhhbci', 'xb'])
vsplit
vertical resize 40
resize 4
let g:r = []
normal! gg0
call cursor(1, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(3, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline
set sbr=>>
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
call setline(1, ['d  gjjbbfbhcacaaf faaedfiefciddffhai hf ejbfjeaefageccfaedej', 'ebjjfajafhfcaj ade cegjajiecadcbcbde ha hccjedjggdcij bagccaeedbbee hajdgd fifichgiheffdeefh fifadaa', 'ieddchiacf', 'ébxaaéabbxxaaxéxééxbababaxbaababxéaaa'])
vsplit
vertical resize 40
resize 8
let g:r = []
normal! gg0
call cursor(3, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(4, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['本日x日本x本x日日日ééa日axéa日aéé本本éa本x日xaéé本xxaé日aa本x本本é日日本a日本本a日ax本é日xa本xx日xéaaéxéaéa日aé', 'fhi iijjdaf d jbejbcdedhfjddgaad  edbeajdfbdgdaifbfihjjdfbd h baafgbcdjddgfad  fgc ciddcgdfhcdghebji', 'acjbfbehjefeabibegdadbffdhcdbaji ai ejdd hhdggbchif ibhdcdji idcghbh jffhdeijfd a ecedddch jjhehhbgaahcbbghgahif gdaeb bj ecdjd faebbahh bbdfbdbgggg jeidhffgcj ', 'éxéxabaxaééxéébbxabébéaéabbaxxbéaxxééééé', '本本日日日本本a日日日é本é日日ax本ax日x日éx日x日xx日ax日日aé本本本a本aé本日aaa', 'aaa日aéxéé本本x本a日日éaa日xx本本éaé日日é'])
resize 6
let g:r = []
normal! gg0
call cursor(4, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(4, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['béaxaéaxbaaabxéaaébébxa', '本ax日本本ééxaéxa日日x日ééx日é日a本x本本aaaaéaa本本éaé日日xé日xxééx', '日xa本é', 'aébébbbéxéxaaxxbéxaxaxébbéxxbébéébéb', 'giegdcichahaiedajij jjeiigj iagaadihe ijeaagjhc ifidfeajcca dbdfbegjiahadbgg jabhhhcgacadecdegieahaee bji fjgfacfaffcejcehijhjf  dfeccghadfbejadehhhbhhifcahbadd'])
resize 6
let g:r = []
normal! gg0
call cursor(5, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate,uhex
set cpo+=n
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
call setline(1, ['a本本éx本本x日aa本é本é', 'fb cbi bbfeajjhdhejchfifefeibacibhg baiijjc dfgfdjiiidhbbhhg', 'bxabébxéa'])
vsplit
vertical resize 40
resize 6
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate,uhex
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
call setline(1, ['éaxabaébéxaabbbaxbéaéébaaééaéabxéaxxbbxxa', 'dbjdf gh cdeega  jajcfef b gcg', 'xb', 'éaéx本xx本éééx本xéé本日aa本a本é本日éax本', 'aiadfjdbidijebccigifedebcjcbai'])
resize 8
let g:r = []
normal! gg0
call cursor(4, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,uhex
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
call setline(1, ['日é日本xx本x本日aé本日a', 'éaaa日日日aéa本xaé日', ' iajfhhjjd', 'a本éé本日本éx本日éxxéaéx本xaé日aa本éaéa日aax本本é日é本x日本本本本éé日日'])
vsplit
vertical resize 40
resize 6
let g:r = []
normal! gg0
call cursor(3, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(4, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(4, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate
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
call setline(1, ['hb ajaigec', 'agb gaabbh', 'hhgj fabbf', 'ifedfafaafaajfjacfgj ah cidfbegjdbh cfdaiai ajjcbid ddfcjedfieideigge ihbbejgeddhgdhjigcidce jd cjfg', 'a日a本a日日日日日本x本xax本é日日本a日xé日x本本éax日aééxééx本本日xaéxaa日本xééxx本aaaéaaéax本本日x日éxaaxxéa日'])
vsplit
vertical resize 20
resize 6
let g:r = []
normal! gg0
call cursor(3, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bg bgbhijjcecgbafagabjafgibficfedcejigdi fjdcfah  ee bcdgjcecjj dabijdjjajij jhhif gfede eeihh cf digjecgefeiijhficacje a  ibehafigegccdafihiiahabifia echai beg', 'ébéaé', 'hdccid ej gfgd becajgajj abbbhdjjjjdeeeieg i aadeg ceecjjbb aaehc bfcbg dfjjh jdjfhejdcdibfie deadddfcij afbajhhe bbeicebeb fhefifjede  aihgfbjfhi ega hjjdjhdbe', 'aabj befbh'])
resize 8
let g:r = []
normal! gg0
call cursor(4, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(4, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,truncate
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
call setline(1, ['adhi gefhgh fg ggaafhfchc gddehcdhcafda ghjhbdi fdgdbbhbeheg', 'x日日éé日éax日本本aé本a本本日本é日x日日日日xé日日本é日é本aa本a本本日x日x本axé本本éxéééxx日aééa日é日本x本axxéé日a本a日', 'aaxé日', 'babéxéébbbaéxéxaxéxbéaaaxéébaabaéaébéxéxéxbbxéé', 'éxébxaébaabbxa'])
vsplit
vertical resize 20
resize 12
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=
set rl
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
call setline(1, ['abxbxaaaébééxéxébxxaxxéabbbb', 'xaxaxaéaa日日a本aé本日本本a日éa日x日日éa本日日xa本日日本éé本日éaaaaa本日日本aéa日éaéax本日a本éxxa本本é日é本本日é本é', 'xéaéééxxéabbxbaéxbxaaxxbbéabbbabbébébaabéxxaéééb', 'a h hcifdh'])
vsplit
vertical resize 40
resize 8
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(4, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=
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
call setline(1, ['日本éé本', 'efechahfj ehjfgidhcaagfhdjgfeagficaa ibe dgaacabbdfabahc iib', 'abxaxbbx', 'ejfhah cfc'])
vsplit
vertical resize 20
resize 8
let g:r = []
normal! gg0
call cursor(4, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate,uhex
set sbr=>>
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
call setline(1, ['axé本x', 'ccddfhd gb', 'hab habhgd'])
resize 6
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,uhex
set rl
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
call setline(1, ['axxa', 'éébbbxbéaabxébbéabbéxbéaxaxaxéxxééxbbxbx', 'x本本本日', 'xaébbaééxaxxxbxba'])
vsplit
vertical resize 40
resize 4
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=msgsep
set rnu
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
call setline(1, ['ihedeceijd', '日xxaaé本aax本x日ax', 'ééaéaaééxaéxx', 'h ageggbdddidfgej eehacifdji cb giibih dighdhjgdjeiadbaggdb iifjbeidhaiaac chiegjbgje gahgbbaacgfcee', 'aaaaébébxé', 'x本é本axaé日本é日日本ééx日日本ééé日本日xx本é'])
vsplit
vertical resize 20
resize 8
let g:r = []
normal! gg0
call cursor(5, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(3, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(3, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=msgsep
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['éébéaxaxx', 'xééaxa本aéx本xxx日本éé本本日é本本xxxéé日xxaxé日本xxéé本éaax日本日日', 'hbccegbhbijehajdfgffijhcgbbaia', 'eeccaffgddjjafidib jfgbghadhbe', 'egbeeachaagegdfdfcbjedddig aiccfibcjfdiejhjhidafbcbhcdffdaabfchdjb a  gdjgg djgghafeh  f  bibd djadj'])
vsplit
vertical resize 20
resize 4
let g:r = []
normal! gg0
call cursor(4, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=msgsep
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
call setline(1, ['éabxééaéx', 'gfd a fcae', 'ébbaéxéxbéa', 'abxaxébéééaéaéaaxébbéxé'])
vsplit
vertical resize 20
resize 6
let g:r = []
normal! gg0
call cursor(3, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(3, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=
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
call setline(1, ['日x日日日xéaxxéax本本', '日本axaéé本ééaa本日éx本日aé本xx本aééé本日x日xx日x日日éaéé本axé日日x本aéééa日本ééx日日axaaééxx日x日xa本本éa本', 'e h jaedcdhdj jbbeebiejead ig f hjdgadhi chhcgiehcahaibc ffg', 'feg eiigdci afgdi j ea djdbhc ', 'aaxaxbébéabxbé', 'éébéééxébbbbxxxbaéaééééb'])
vsplit
vertical resize 40
resize 4
let g:r = []
normal! gg0
call cursor(3, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,msgsep
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['xx日éé本本x日é日aa日aaaa日éa日éa日éa日x日本xaé日ééa本xax日日éxaax本', 'bjjibdgjbfiheigjg iecdiebjgfbejihagheadagdc jidgeeegifgi gej', 'a本aéa本a日a日aéxaa本é本éx本aax日x日é日本axa本é日éa本éa日日本日本日日日é', 'jdgfeic f  e dghddhjcjbb fahji', 'xa本é本éx本本日本x本aé'])
resize 8
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbafcdbgdcfahciea jagjaafbgjehichiheeihaieehbefbg iggehdcfhc', ' ga bdbgcaddacgeeab ihj iacifb', 'ia bdfigbg c gibhcgge gjaiiiafcb dfgjhgecbdbadheeciaeddafcjggf ecih j bgdd d  jgdhd diifc gc jafcij '])
vsplit
vertical resize 20
resize 8
let g:r = []
normal! gg0
call cursor(1, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=
set sbr=>>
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
call setline(1, ['hfecbecjef', 'eiaifjhj ccafbd dbdbiba dbaficcecbcfhiai  agfijigiagjfejgf  '])
vsplit
vertical resize 40
resize 12
let g:r = []
normal! gg0
call cursor(2, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=msgsep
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
call setline(1, ['éx日éx本éxx日日日xaé本本aaa本日xx日aé日本本日éé日本本éa日本xxééa本axaé', 'bbgihaic jaijjg   gddfgi di  gifec fhg fijcg cghdfbdc hahbcbhfhdbcefceefgec id cjbacgiiiihcc ibgbeig', 'béébéééxé', '本a本本aé本日é日日éaa本', 'xabbaxaébaxbxéxééxbaxé', 'fjbdigijfbbahjhibdjbccjh affdebdjbgbcfifje abaihdidhfg afeg gcbf ggjedbcdajigbeii gdcijhae ffdiijgch'])
vsplit
vertical resize 40
resize 4
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,uhex
set rnu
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
call setline(1, [' iid i   jfacbjdggjghg ddjibhafbijjfg bbfj b jcdg  g bbjjggf ehccajighaidhfdjieajibaicfbbffbgbjfga h', 'xb'])
resize 12
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['xbxéxa', 'bggicgdjcec ghbfchc ad bjcheefaiaediiabae aa a fjhicaeejijg ijjcaibhigeajghbbh  dicbhdghgegifbcbjiggegffbebjfhabdcdfj cjadcfdihccdjefdj ehdighhbahhjjejdfgeaiaia', 'aaee fbhebgffhbaifjhcdi dhjahegefc  gceffcebhdfd heagja d djfaidffheghihhg ajbjb iiejiaheigi  bgj djj fjb hche jheehiiefecj ijgghdceefjbfjdegidbcifgc ajgjjbedj ', 'dbdjeggiag', 'bbaabéxéébabxbéé', 'ééaébxxbéabxébébbébéaéébaxbabéxxaaébaaababéé'])
resize 6
let g:r = []
normal! gg0
call cursor(6, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(3, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,msgsep
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aéxé日日a日éx本x本x本本日x本éxaa本éaa本本本a日é本日日a本日éxaaééaaaaaa日a本a日é本日a日本本日xxé本é日axéxxé日本x本', 'gchbjedjjj', 'jehdbda dgdi gehibgejedfb a gfgcfcd daiajggejijbdjeji aihehj', 'xééaaééééaéaaxéxbbxbaab', 'ddabjgiddbdagfbfffbgjijcjhhjccgfebdeifbhajeabbgfeia  hjhfcaa'])
vsplit
vertical resize 40
resize 12
let g:r = []
normal! gg0
call cursor(4, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(5, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline
set sbr=>>
set scl=yes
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
call setline(1, [' ahbbbhegeddhajdd gidjechhjijag hcaaidehbbfhfjhidaddgfbaa ddgcbj hgihjdjgagcdabbjjc eb gjbhcdbgjbhgj', 'ebhgdci gd', 'aaa', 'hiaafagdehdfeddc dgjiaa gfegi ieehe hideejg gjjeg cdhiebjddi', 'fcjegcfgcdceda abejjh  bdiaddcchicbfeabjjcebjj  ahjcggi jbde'])
resize 6
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate,uhex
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
call setline(1, ['agiahcehba', 'xéébééabxéxbxéaaxaéaébxééxaxaaxbéééaxbbb', 'xxéax本xx本日本本é日aéaaa日axx本本本éaééaéé本日axaé本éé日日é日本aéa', 'fffecjehibbghjgiehjjiccdffiif hicgebghcbjddbbb jcichdgcc fiaeia bidj fdgfjia hdcfeheca djiajcedhaafaidhbhffhbfgdeeibfaeecdejjiafhi dbb bjab ci ajiafbheeegehdidb', 'axabéaééébéxééébaxéééxbxxxb'])
vsplit
vertical resize 20
resize 8
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(4, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate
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
call setline(1, ['axé本é本x日x本éxaéxx本é日本本aé本本é日本ééxxéxxéx本é本éax日éaaxx日', '本é日本é'])
vsplit
vertical resize 40
resize 6
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['本本日aééx本日xéx日日x', 'fheccajf ah cg fgaegjjcchiajhggbjfca dhiba geeebd hiibfgh acfafjd ad  gadfabjg ecigehifehf  bihc dag', 'ff ijebhcia bedbcibgchdcceiffgbgfdbgfacdea ddifjjdfiibjfidb ', 'bhgaafjhjadhhjedhdci gigigdjhb', 'éa本xééx日本本xx本x本xéax日xaé日xé本xéaéaé日x本xa本aé本本日日日éxa本éa日a日日本a日日ax本a日日本本aax本xééxaxéx'])
vsplit
vertical resize 20
resize 4
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,uhex
set scl=yes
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
call setline(1, ['aa本axx日日a本x日x日aaéé日xxaé日本本xaéé', 'é', 'ééx'])
vsplit
vertical resize 40
resize 8
let g:r = []
normal! gg0
call cursor(2, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=uhex
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['é本日axéxxa本本本a本aaxé本éaxx日日x本本xa本a本aééxxéx日日日本aaa本a本', 'bbéé', 'gbieehajddjje aejbjgfdefhjeiba', 'x日x日ax本aa日a日本本日本本é日é本é本本éé本éaé日a日日本日xx日xxa本éxx本aaxé日本aaaxé本x本a日本本é本本éé日aax本x本本a本'])
vsplit
vertical resize 20
resize 6
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,msgsep
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x本xa日', 'ebfgjighhediafeecdjhbch dacefc', 'dbabhja af', '日éxa日本xéxa日x日a本x日é日é本本aaéxa本é本é日日xx本xx日aaaaéax日ax日x本xaéa本xxa日é本x日aéxx本日xé日本axaxa', 'ébxbbbxxxxbx'])
vsplit
vertical resize 40
resize 4
let g:r = []
normal! gg0
call cursor(3, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(3, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=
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
call setline(1, ['axaé本本x日本日日xxé日a日éa本aa本日本日xx日é', 'adjcabhfa ', 'gfgfe e  ffagbfabdgiafceijdchfaebifbibig chhgdgdfdiaiacacha jaiebahaeffccbgaihjjggjfbjcic aiieebj j ', 'idccaijefhfijchgfhgh gcfjeccd db ghcgbcfebiba ca jajcgdgfbfc'])
vsplit
vertical resize 20
resize 6
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,uhex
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
call setline(1, ['adjgef cfehidic hhacgiiadciehfdigcdacihejgeiba jdgebjbcd  bdghjcij  gcei ej acaihgdjcif ce b igjbgbifbaigdifihd hciidiibdbehchfjb jghefhifjffdjjbfjhabgiiidgdgif', '日日本x本', 'h  hchacie', 'affccggghcbejga dcf  dabejhfihbhjjebcecj gfijbdejccgcc  ffigijbicgifidffghe cabadaei fif hjai ffbhfigfccdef ijeiiiicaaafjiceahbdajcj  jagciajbbajbhbajcdjfgjcgea', 'x本xxa日日本aax日aé本x日日xx日a本é日aax本é日aa日本éaaaxé日本a日日x本éx'])
resize 8
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(4, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,uhex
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
call setline(1, ['ai diiggeiaee f hj fccfcaieigbiaba i gbjddgbjdjaacbcdgjbbadgafffhfjgdafgbdjahbjd fihj bhdffcf iffgdi', 'a本x日é本xa日aééx本é', 'éxaé日x日x日本日éa日日a日本aéxxa日ééxaéé本a本xx本日a日本é日a本日x日ééx日本éaxax本é本é日a本xx本本xaxéaé本a本本x日', '本本xaééé日é日x本xé本', 'baébxbabbéxxxaxéxxaaaabxbbxaxxxabbéaabéb'])
resize 8
let g:r = []
normal! gg0
call cursor(5, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,truncate
set rl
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
call setline(1, ['geeigfjajb', 'idj igecdb ffj i efccecf hjfebefhhdjaadajajeidbifhaaifgd badajhaja i fijdgdcgjafggaja biijaccbjcejjbdidbhccjcbhghjfejaieeghj iej gjdfeegahhfe jacfdbi h ea cbg h'])
vsplit
vertical resize 40
resize 12
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=
set scl=yes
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
call setline(1, ['xéx日本本aa日日aa本日日a日éé日éa本本日日éax本xéx日xx本本ax日本本axé日aaa', 'gfdhgejh gegdhebjdib hghehjbdahgeahfeh j gbibeabaihgghieiahjaighfbihegdfggeiajaabafadjdgi egbjejigddhccjgbdddh acd ddi ef baggbh jifi ejg bgighijibaigeefjdfaaah', '本xéx本a日é日xx日xa日本日本éax本xaé日x日日x', 'éaxaaéaxxé', 'ébxaxbxéxxabbbééxbxbaéébééx', 'gdb hfaffcgfjichjgah cjdgid aciidh gjceibdbibb achdiffdhfa dacjijbdbjbfhgg bjfc bdaebf  j ab ibfb  ch ihghdfcgbfjjgi hdeiagjbhc  ahcidgfaabgdagjhbbgeahgc jhbhdc'])
resize 4
let g:r = []
normal! gg0
call cursor(1, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=
set rnu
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
call setline(1, ['ébaébbb', 'hj if f dgcagjijffdfhii jdccji', 'ieiabgcjjebidegghe jjgbjb f jhdabdijgcgddjaghheffcaibfjbjide', 'bi bacaihejfced fiehcfhhjjcejg g af djcbgjjeife cgfbcbaidhe fjghch cic chjecacfeijiajehibaef icjcj  ', 'fhgcdecjjeijhadhafdibibii efcehbibecabaifafehdjgjdjcgac gagc', 'xxxa日éa本xéaaxa本x日x日本é日日ééaéxxé'])
resize 4
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ééxbééxébxéx', 'aaéébaéxaébbbbébbéxxxéaab', 'jjehf gc i', 'eafdjiadghg bjcebibibidg fffeefi hiafahabhjhdegfjah hgehjabiafc eibihjchgacgidaigaceeeagaehiigib bde'])
vsplit
vertical resize 20
resize 12
let g:r = []
normal! gg0
call cursor(4, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(4, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,truncate
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['jefh cibgbhca defda ihghhicdghchfjibga a   bgghb  h bhiieddj', 'xabxaébxxéaaaxbbxabéaaaééaébabxabxaééébbéaaéb'])
vsplit
vertical resize 40
resize 6
let g:r = []
normal! gg0
call cursor(2, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate,uhex
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['didcadeg gbjeighicfcjdddigfhgafjjgii haebjfjehacdgdbg eghiij', 'a本日日日a日aa本日aa日a日x本日éééé本日本xx日a'])
resize 8
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate,uhex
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
call setline(1, ['hbefbjje gjihe fbgejfhg ceaejbjfahe deahccjb  beghjeagfdjccic ccacg eicdejeaghaffchdbibcbafgfc ifafe', 'bjjdedjfccafbgbjj jafjcbe e bg', 'éa日aéx日本日xxéxé日aéxxééa日éaa本x本本', 'jdihia jedcgef eb hbhjhbgjgeaejhfe ecfheedidgjbicj bjcbgccbijfdbbfc agbighejjg gcdafbggfddfgceefbbci', 'a', 'icdgdaadddceb bdhabc fadcjbhei'])
vsplit
vertical resize 20
resize 12
let g:r = []
normal! gg0
call cursor(4, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate,uhex
set cul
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
call setline(1, ['ébbaxa', '日a日日本é日x日aéx本xa日é日日aé日xé本日本aé日éé日本éx日éé本日日日a本日x日éé本éaxéxééé本本a日x本x日日x日日axa日aéé日a', 'abxbbéxééaxaébébxbaxbbbax', 'dfjf iijfibfecd aifaidfcgbbcgf', '本日xxa'])
vsplit
vertical resize 40
resize 12
let g:r = []
normal! gg0
call cursor(4, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate,uhex
set nowrap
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
call setline(1, ['本a日x本ééx日本xaaé本日axa本aé本aéé日aa本x日a本aaéé本ax本x本éa日xé日日本本éxé本本éaxax本日日日本xaé本x日a本éé本é', 'agdfbdggfdbafhaddijbah  igjge bhae efegijagfgahbiicijbdfdafc', 'xaxbébébaxxaé'])
vsplit
vertical resize 40
resize 12
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,truncate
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['本x本xx', 'éa', ' ghcf bbajahf gfcag ffe cddidd', 'jac ccha   bjbgcjhgdgcej fieijjfcjjdaedjfbcah dgiihdhfhghbhc', 'jacdeehefgddgaajh gjj bcebbeegjb hi hjhcfcbfj hhbdabfcghb cd', '本x本a日'])
resize 6
let g:r = []
normal! gg0
call cursor(4, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(6, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,msgsep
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
call setline(1, ['g jgedjehh acfeda bgigjddij gaih ggigff jaedc hhe jgajahagjiibhibaedghaicjhcd   hhjgcbgjicfceccbfibi', 'é日本日日', 'bghedigjh cjdd cahacdfffcegdghiddbhaiaj h hiibjabdfcejjeffgf'])
vsplit
vertical resize 40
resize 4
let g:r = []
normal! gg0
call cursor(3, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(3, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate,uhex
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['hajdabgija', 'ifdeddiedcidbjjeffafacbhfejdd h ebihhb dcicgjjffhceaijjhabeggifafeibfcfjeibchhdggcf gbdgg  fhadhjeea', ' c fbcif agfjf h cgahhgb fbbc cjegjech cagffcbbjgdiccddaia ajeeaijcficfhgeddahgjdc fjgbhe iehe dfifg', 'j fg j gag'])
vsplit
vertical resize 40
resize 8
let g:r = []
normal! gg0
call cursor(4, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,uhex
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
call setline(1, ['éa日xa本é本本a日xxa本xxa本a本xaé本本日xa本日éx本本本a日本本éé日aaxx日本x本日axxxaéa本日本axxaxa本本日本x本日aéxaa', 'a本a本aax日é本a日本a日日x本本本é日日日éx日本é日xééxaéaa本本aé日aaa本本日a', 'ih ibh hjcfjceeedjjehbhcdbfbhhcgbdbcc cdddc bia ghegibajfc  aheicihccjcdacfdbjcdeababejgfgjaiigdbbfj'])
vsplit
vertical resize 40
resize 12
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,uhex
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ijggcabf f', 'iiaijbdida', '本xé日日本本é本éxx本x本本日本本日日日日本éa日日日éa本xé本a日éa本本é日x本本é本é日axéxé日axx日xx日aaé本本é日x日本éé日a日日本', 'aa本x日日a本axééa本x本ééaé本日éé本éééé本', 'aéé日本xaaéééa本本x', 'xéaéa日本本aa日éx本éé本xa日日本日本x本本x日本日axxéxéa日本本本xaé本xéxxx本x日本本日本aax日aaxé本日日本éx本aaxé本xx'])
resize 6
let g:r = []
normal! gg0
call cursor(2, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=uhex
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
call setline(1, ['本é日日aax本xax日x日x', 'é日本aé', 'hdecidaehijgich ehhfaedfahjidd', 'iafecdc f jjbeeghb efcgjhcb  cajjbd edcbcajbheef dacbccbcee '])
resize 12
let g:r = []
normal! gg0
call cursor(3, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(4, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(3, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate,uhex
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
call setline(1, ['xé本日x日éa日éx日a本éx日x日日日é日xxx本xxa日aééxéx本本a日日日本本xéaéx', 'dahaccgcbbccijidfiebigdgj  age'])
vsplit
vertical resize 20
resize 8
let g:r = []
normal! gg0
call cursor(2, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=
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
call setline(1, ['éxabbbaéabéxabxééééaxébxbxbbbbéxbxxxébbaé', 'xaxa', 'ejigaaiedjdecgjhcjbijaaj bbfihgfjddc gdadbaijhghbhgifbabehca', 'e afbaghjfghbcbecgfhjjfjjbfjhbbacedgcjjcehbcehdheijdfhc jacgejhd fihagaec b f  fddfbbde jd jg fahdag'])
vsplit
vertical resize 40
resize 12
let g:r = []
normal! gg0
call cursor(3, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(4, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline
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
call setline(1, ['bcagehgi  jg aecgifibecha hb gcgheggdiggggfdhfcadd  bijjhffgbegjchbihdeejghejgbejfhdahjeic  hei bdijgdcgihaaahejifhjcjdggdfgahhhehhihbii ecbdchfedjgdidccefgjbfd', 'ggdchfcedaacfai  af jbdegcfbgd', 'bfahfiicbhahabfbfa dhdb jahjcbhegjfbjbfgbicjjjh djjd ea  jeg', 'xx', 'a日日xé本日x日本ax日本日本本本a本日xa日本ééé本日', 'hdhbfghcefaeajcaahag fgghjiegeiiadhjfbdjfiigejb iaebfgbgfb  '])
resize 6
let g:r = []
normal! gg0
call cursor(6, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(3, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,uhex
set scl=yes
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
call setline(1, ['deeaeiichbicfg gcgdegj jcejea dihicjegadcgfdjehdheifedecgi ecgib ceibijf eceiacejjhahjef jjdh ha iai', 'aéax本', 'baaxbébbbabbaéabbaxééxxbxax', 'xéxxéx日x日本éééé本x本aé日aéxx日日日ééa', 'xax'])
resize 8
let g:r = []
normal! gg0
call cursor(1, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(4, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(5, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate,uhex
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
call setline(1, ['a本本日ax本aa日本axaé', 'xbxxbéxéxxbbbbbxaéxaéaababxéxéxéaxxxabééba', ' g cc hcdchggahfbbgejdjdifdgfbfdh  d heeacgdf bd ihhgdagihgc', 'xb', 'gjbhchhdh iajei cjjfadbcdhbdeebbaib      dbbee bhgfce  igigj'])
vsplit
vertical resize 20
resize 6
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(4, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=msgsep
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ééabxééééxa', ' gjge eahg'])
vsplit
vertical resize 40
resize 12
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=msgsep
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['éaa日日', 'ébéééa', 'cfah dfdi '])
resize 6
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate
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
call setline(1, ['  geigfidabjhcccgfd  idcbdbjje', '本éa日aééaa日aé日本日日a日éx本本a日xé本xé日a日a日aaxa本éxééaxa本本本日', 'ic ec fdcgdajihahd ged agffah eaaheggjhchdifji hjjbaif jbbf aebjh aeghbgcah hhfa h djjegccafffabbijf', 'ébaxxbabbéxéaaxx', 'x日x日日a本é本é日é本本本', 'echbgc ajb'])
resize 6
let g:r = []
normal! gg0
call cursor(4, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(4, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=msgsep
set fdc=2
set rl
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
call setline(1, ['axébébaéxééaabbx', 'fh igabihegjhfhbcibf  ijggbdccehic ffefbcebjbhf fgfhijiebfejggacjaejidi fdfjfbdfa fhaifdcjedcgiijffe', 'béééééxxxxabaabbéxxxéébébxabaaxbéaéxxé', 'aechigibchbegbicib fdhj bgjabbjfhdfbi hjfihifageccfjdei ahehfacf hjjjjed ead dicf  jgebagjg faajdcgi'])
vsplit
vertical resize 40
resize 8
let g:r = []
normal! gg0
call cursor(2, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=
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
call setline(1, ['aéxxxéaaabéaééxaa', 'e ejfahhajbgdg jjfifehaagec behcbdbbfed gcbficecabfeaagfcejf', 'jhbddbgeiehahfgfhjbhccjeecefdaeb jd jhjiiidhajahdj e hbajecjcigjechcdfhcb ejdajbciejfegjh c ffafec g'])
resize 4
let g:r = []
normal! gg0
call cursor(3, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=
set scl=yes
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
call setline(1, [' iecaiddciffghiadhiig f ifc bc  dcj ifde ghebiegdeagegjibgdh', 'éa日x日xax本日ax日日aé本aééx本aa本本a本a本a本本本xa日本xa本ax日aaéx本aaaxxxxéxxxéaxaaxa日a日日xxé日日xx本日', 'gbibbfeaaiefeajbaecdebefeihjbh afegdd ddecdg edahhgjfbhfbhegg cfj dbdggcfihfjcfjiehigebjjadhfd bbgdhgghaiggejejdgb  hdghfdjihbdg hgebce ce  dg abgiigibaaa bdhgi', '日本本本é日x本éx日é日é本本x本é日本ééxaaaxéa', 'h b bdjgefjccehii efihffdhfjgg'])
vsplit
vertical resize 40
resize 6
let g:r = []
normal! gg0
call cursor(5, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(5, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(3, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,msgsep
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aéabééabaxé', '本é本é本本xxé本日本日日xéaa本x日é本日xxa本日本éa日éx日a本xaéaxaxé日日日aéa本日本a日é日x本本日x日é本aéa本xé本aé日aaa', 'éaé日本ééé日日xx本本本本本本xa日本x本a日本本éx', 'axa本日axxxaé本本é日日x本éaé本ax本ééxaaéxa本a本日xx日aa日日日日aa本é', 'hafjigfjhabdjbf hefjcfhchhhecg'])
resize 4
let g:r = []
normal! gg0
call cursor(5, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,truncate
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
call setline(1, ['ijgefbh gdhhe eefiigdeiidjie dcfheeeeegjbeabijihf  baif ggjaa icad ijcdbgebejc ijeahghgddfeaebdfgeaj', 'cfahdecaahchefjaafhbgfa a jaeiihjciggggjbegddjcjhebgidhddfif dghifaafigejaegibghgiddhebcdf j fijihjcgefaidhe  dajffgijgaeghae dj fcgajeabciig jcf ejaiajj ei adg', 'xbaxbbxéaxéaabxxaéax'])
vsplit
vertical resize 40
resize 8
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=msgsep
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
call setline(1, [' ijhjcghbachaggjgadihgjcegafeiegbffjbcdgbcaiebeiieciagidghf ', 'xxéxaxbxbébaxbxbbabxbéxaaxbxéb', 'eh cgcedd i hceggjagbh jgja ij'])
vsplit
vertical resize 40
resize 8
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,msgsep
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['xéxééééa', 'efjbji digcc cda edic hbah eighh djhjadaddjfbjhfefdhjfd  dih', ' jabiee bfdfige gcaebfbfdjbbdj', 'dciifaiibbddbidbihafiiigfahbcj', 'ededgjhca abjchgachdedicjeficc', 'éa日axx日本x日日xaa本x本日本本éa日日axaxé日ééxxaxxaééa日xx本日xx本a'])
vsplit
vertical resize 40
resize 8
let g:r = []
normal! gg0
call cursor(6, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(5, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate,uhex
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
call setline(1, ['éaxéx', '日éx日日', 'bdfe  iaha', ' dh ie bdeadidehadjidcceag hcgbjchebefda fagcgicagjhaabdjfda', '日本aax日a本xé日本a本a本x日本éaééaé日本a日xéx本éaaéaéxé本日日本本xx日a', 'ebbiefehbe'])
resize 8
let g:r = []
normal! gg0
call cursor(5, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline
set fdc=2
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
call setline(1, [' ebajhhhfe', 'jj cfbdfe dbdgejiiedc hafc dec'])
resize 8
let g:r = []
normal! gg0
call cursor(1, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=uhex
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
call setline(1, ['éaa本本本a日本日aéé本x本日本éaa日éa本x日本本x', 'é日x本axaéééx日本a本', 'ecbfdjd dfjab jji  hcaach fifhdc a diahgh bebj ff fbe biaiba', 'dajeceeefi je fcjiecacfjhhfedaeieceiiijb ibjei bage dhidbccacffghgdjjgdcdefacffbijaf jfgahifcebfccie', 'dagdjg bdddfbaeda dajhjfdhceghda idjhgifahbd acaheebabj hfbb hdfii dc efdbg  cbj dejahg gjc fid hdcd', 'aéé日本'])
vsplit
vertical resize 20
resize 6
let g:r = []
normal! gg0
call cursor(6, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,msgsep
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
call setline(1, ['dheie hhcajcicdfgbjcf hjeichgh', 'aaaxxéxbx', 'jgafefcajg efeifdjgdfaf accfeaejggj j  gibjh ihgefdjhbej dbg'])
vsplit
vertical resize 20
resize 4
let g:r = []
normal! gg0
call cursor(1, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate,uhex
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x日aaaéa日éa本é本本日日日日é日é日日日x本aa本日éaaéxééx日é日本xa日a日aéa', 'fbcdiejcafbe ebg ghhaicg hbffdgjafhhf  cgg jhbg ffgjdgajiffcdgddg fbhdahjgbebage gaba iififheafca  ehhfaihdiichdchfddajgbhheecabhddbeeb jhdadejd dchcbag jdaagcj', 'xab', 'fbfejd b ibabajfcbd eeid ab hidec jjj babcdiddedibhcacaiddhagjhhhaedcgajcdfhehiifbhbeciabdcbechicedi', 'adi egebgc', 'bfijdfjdib'])
vsplit
vertical resize 20
resize 6
let g:r = []
normal! gg0
call cursor(3, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(4, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate,uhex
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
call setline(1, ['h fgdcgjgd', 'éaxxbaé', 'éx本aaé本x日日éxaaa日日本éax本a日aaax日a', 'djedbid   cdchcbhfghcfcdifig e', 'eccgegadfj ef efbcijjie  jjed jfj bffcd cjaigjbij fccac ifdabjbgfc iicidhjhagd idgehgbbhedfj fibhaa df egjchcg hc dgdeiaebejddggh ebchceibhichcdjhdfhdah daacfdi'])
resize 8
let g:r = []
normal! gg0
call cursor(3, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(3, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(4, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,truncate
set nowrap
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
call setline(1, ['xbbbxbaaéabxaéaxax', 'cjaibeagdd', 'axxébé'])
vsplit
vertical resize 40
resize 6
let g:r = []
normal! gg0
call cursor(3, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aehgg adcbe j jabfgbgf jdc fhfjd fj haabibihbeidiefgefaagceedcicd hbabicagcdibac ejgehfgadjacghhbfjbdacacbhcjajgbe fahfiaigggiaeejjffjaejbjcejh jfag eaigcijba e', 'e  hiiii i', '本本本日x'])
vsplit
vertical resize 40
resize 4
let g:r = []
normal! gg0
call cursor(3, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,uhex
set cul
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
call setline(1, ['xéaxaéaxaxbaaxxxéaéabbxxabééééxbébxxéb', 'beagj biigiihjejfjdehhbdejegcddjdijbdhbfiidj egbfcbdjcheeagidfdbej cgc hggeighhcgdg gdfjjgbjd a hjch'])
resize 8
let g:r = []
normal! gg0
call cursor(2, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate,uhex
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
call setline(1, ['ibhdeddia  jihfi ihfhbgbc  fajecdabc cdcdcfddaaiaagjcfhajeffcaedgbhfjeiieihdfhjifjfj hfdi jfbcde ddgdia ihiehbedhaai ge  fjgeffajheihcfahfacdbagaaddia ahgbhdj c', 'ahje afa  dcjdii hbfhdfbfdbgggiafahggijdabh gabafiijbggdgcehgigijajbaidhjhfceacfaehiid fa bccfb bdcb'])
vsplit
vertical resize 20
resize 12
let g:r = []
normal! gg0
call cursor(2, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,msgsep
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
call setline(1, ['iejhaggcbcbah egijibf jbeeihcfijci igicg iecdbheg bihabhbaecfdadcafhadb bjehfafcecbcbgaibaadgei  hbe', 'aéx本a', 'hegbiccidfejaiccdgbcafi ei  dahd ddbijc  bddgcjiichachicjgciicdgjhaa gbbbehfbjjgiebbidj gicfahjhhd fdhgjaihjdcdajbgecb eegjggcbgh gihhahejj aigigiigjbjhddcehda ', 'h abaacgidhfjecdfahg dcgbdiddadhecejbcbd cjgihiijhiib jdgaej', 'ihghghgieah aja hhhcbc hijijf bcchgicidjfhbjfhgj geeaggaffbgbcgacjjdb hee  g dgedi aej fajeeb begghhgbjegfgcbca    baeiegdi e cdebcgcceceadjh efjchfcaifja cae g'])
resize 8
let g:r = []
normal! gg0
call cursor(4, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,truncate
set cpo+=n
set rnu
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
call setline(1, ['ééxxxaxéaaa', 'fihgiigejiaedeijfajaicef b hgbf gcgedghejeeebfj ghaidjdfcfgaaafiicabhdfeaciebjcgffi fhd agaj a dhabfah bgjfifhdbahbdjfh faj fdhi gieajigjjhegahfjaaehehfe f dgha', 'a本éxx'])
vsplit
vertical resize 20
resize 6
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate,uhex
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
call setline(1, ['日aé本x日日日本本日aéxx', 'xéé日a本a本aé本xxxx', 'gjcj ijb ca ehcheadhjdjfgcdadigebhabjgejiicchde fecjacgcjgjf caafei ffejd hidjcdfhcajbaficdifjabddij', 'x本a日本xéxxé日日éx本x本本aé日é本aéaéx本a', 'bhbfhdfgafdd iehhj aiccfijcbidadiiadeeddegfggacif fdcfjjhfjebjccfbdjjfabbjebfedg jfjfa hhhjdfd efgde', 'hdgfehi a icfj h jbdidb i ghchbcagciiecfcdajcb hjhedbg hhjiebgifcagae ffa c abjcfifgcchjgddbfagijd f'])
vsplit
vertical resize 40
resize 12
let g:r = []
normal! gg0
call cursor(1, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(5, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(6, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,msgsep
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
call setline(1, ['日x本x本a日éa日本aééx本aaxééa本ééé本xxx', 'ceffdffbeiaihbbdchhgbcchjagdedeje bfefcefggiihgjjd dbb ajbjiajafdgdbgigfcgeaiaiejjdfhca abdjd aeceh ', '本x日xéx日日éaxaaxéax本xxéa日é本xaé日a本xxxéa本xa本本x日本日ééaé本xa本ax本éaa本a本aé本é本xaa日é日本éa日日本本', 'aéababbbéaébxxaxbaéaxaxbxéééxbéé'])
vsplit
vertical resize 20
resize 4
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(4, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,uhex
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
call setline(1, ['bag idgadece idgbah dbh jddhgdebfhegaacghcfdbdd febghf  bdgfai hccccafh jehahjhbdjaiecfjbjdjhdbccgff', 'bbxbééa', 'axébxaaaxbéééxbééxaééaébxabxxx', '日ax日本日x本日日aaéxa', 'éaé日本本é日éaééé本x本日本本本x日aéaéx日本x日xéaa日a本本aaéé本xx本日日xx日x本本ééxx日aéa日xxéa本éé日é本é本axxx'])
resize 12
let g:r = []
normal! gg0
call cursor(3, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(4, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ghjgefcejgjcgbjieejbagbbbe dgb', 'bbéé'])
resize 12
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aa日日a日本本日é本ééxx日éa本xéaa本aaaa日ééx本é本日日日本xé本é日a日aé日a日日a日xaaa本aaa本a本xa本本é日xéé本éa本a本', '本x日aa日日x本本日aé本a本日日xaa本日本a本é日éxax本本日xaxa日éa日x日日éx日axé本é日日xx日xaa日aéa日x日xa日日éaxx本日本', 'béxxééé', 'aebbhcefhidjefaabggeafjcajbeiifcdgj ejg cfidgdaaicaj cgiefajji ejiidbeadagaf eigadbagg gjfgje dgaahe', 'hedfjecja bdhaibcb j a iaffbded ga cidajedga c aae jd jcjdijcdicdcbhfehfajgcheabcgidhha fe hcgaadigejgaahdjcfbieahje faeeddgjgbidaeiaijaf ieejidgbahfiagjchcgjgc'])
vsplit
vertical resize 40
resize 6
let g:r = []
normal! gg0
call cursor(5, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(4, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate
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
call setline(1, ['ax本aaxaé日x日ééé本a本日a本日本x本éax日ax', 'é日日x本éééééxéxaa', 'axéa本', 'dhdfhiabbheibfcihd cg cdhaiajieeahec djj ecafhjhdfihbdbjfebeefgghhgabgjchg ci fjhcgbfgceegcieiddfigbeac ebcbjacaifghhg bhagibcajgighahfgj fcjbadeejjgacfdjbaejec', 'e ja acbbcaiijfhc hajifhd hbfebfcchahhddcii jef a gdjjhjajgfgccifejch cfiihg abhdghagchfahijfgeeda hjfgg baafh dggjfd adcegifiidgeaddjjeab caifeecajijggfhgcbegb'])
vsplit
vertical resize 20
resize 12
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(4, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=uhex
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['xé本本é日ax日日x本aé日本本aaé日é日xa本aaéé日日本本日é日aéx本axx本本é本日aaax本é本xax本é本aa本x本aa本本é本xxéx本xé', 'xé本aa', 'egig gd dbjidfd cghjgicjdidiffhbjdihidcdbjgjbieifcd bfeeiji dcdei ebdiieidcgeibgd daaje fgieijhbcfbb'])
resize 6
let g:r = []
normal! gg0
call cursor(3, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate
set list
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
call setline(1, ['e cdeijc dff cej gghajh gjjadjddjcaf jdegdhajbegecdcgbiaahf ', 'caghdfh jg', 'hibbggaejjcba i igcjbehghdhjcabfgeaadcacefahfidgidhiehjahhgjjefg gefhbeiejbbaajeh bjgidhggfdfc dg bebej ieh ahjcdhj  jibjdgcedeb jie egehhchcddbbbhaichbbfjhg gb'])
vsplit
vertical resize 20
resize 4
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(3, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate,uhex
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
call setline(1, ['gjgcb ajcb', 'é本本aa'])
vsplit
vertical resize 40
resize 8
let g:r = []
normal! gg0
call cursor(2, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,uhex
set sbr=>>
set scl=yes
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
call setline(1, ['jjdiabcgbb', 'baééaaxaxéa', 'cg e hjded  hcbbeebeedgegdeedecje ccihbed efef ffha aaff dbi', 'baabéaéé'])
resize 12
let g:r = []
normal! gg0
call cursor(3, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline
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
call setline(1, ['béxéaéxxxbééaaébéxbxaxéabébéxxxbbxéxbxé', 'ehcdbdjihcfiigb  jgfeeegcjfgjebdjd cid g ab gbffdda ajjg gcj', 'ééaxaéxbabaéxéaéabxéaéaxxbééxaaxabébééxaabxébéa'])
vsplit
vertical resize 40
resize 6
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate,uhex
set fdc=2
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
call setline(1, ['iieeicbe a', 'g ghihjcceccagcieccfgjdahbccbg', 'eadhf jie '])
vsplit
vertical resize 40
resize 8
let g:r = []
normal! gg0
call cursor(3, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ghjchffdhjjiffijacifjceechbbabbjajaheaaebagcdhcgdcdcfihdbdgj', 'bxxbaxbbxbéb', ' hdcdg aeadbegffff dghhbjbjjc ie  gei bceaffeb jgig bgcdecfhb bgebahgdedijchfdjg jb ihajj idcdffiidj', 'a hhcg gid'])
vsplit
vertical resize 20
resize 12
let g:r = []
normal! gg0
call cursor(4, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,truncate
set list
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
call setline(1, ['x日本aé日日日aa日日日a日axaxéxxxa本日x本本本', 'iggeb aejaaejhjbecfjhefggeaahjidcfb hjbijgbdhbfdb dhdgedag caiefiiadcf fdgifajcdbebbhbfjbbcib ieedaf', 'bé', 'gibhc fcddbcefjjddccbfie caeedfdgjacijachifjfihchjjfb gaifjah hahbfijhjjbcibjcgcbejfgggbhgjjhbjgg cbbefbbhdbehiechbefbjfhfghf fbbchhcfecfbjjdchagjec edfcacjfj g', 'dhjdaac ee bfhdb  geebfdcceicfaaebh ca bgcbc fc i giiabaidbgeddihgdcd ege cbcjiaecddeigjajaejcjcgfdc'])
vsplit
vertical resize 40
resize 12
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(5, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,truncate
set list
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
call setline(1, ['aaa日本本é日ééé本x日日日本本ééaé本日a本aa本a本日xa本xxaxéx日x本日x日é日ééa本axéax本xxx日本éaé日本a本日日日x日a日本本', 'f dcgdheegjdid  hhbjdjj efhbigee hdae hfejc ae iiidcfdeiihed', 'ejhhghbcdbigjc g  didebdgiad fecd e ighgejibibfja dbhgcagbei', 'idaajcicjcc gejbeaabcgjaaag egccddjadgbjjfcciadfjcbc hjigehgd hbdf igjbeifigieidhciabhbbgbcg dbdbfdhabjjbiijbacid c cicae bdhjhadebiedfcj  bgbdicgfjbgfdggafcchi', 'éxxéxéxxéxééxa本xxx本axaééé本é本日a'])
vsplit
vertical resize 40
resize 12
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(3, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,msgsep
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
call setline(1, ['cfdahhhgadgjghafhibbc ijeeacbd', 'bafbiea ba eebfciced b eaie bj', 'afiejddegb', 'ihehbeaac fbid bcd fdgdi fdgcijhd   jbafcgiej bgjadid bfebahfjgfh dcfigigfjfeheaj jcdfcbg ccfdghdhhajjefhjbeidfc aaeibebfeda cdfaadb baiaf ege ifbeefjagdcjcbcg ', 'axaaxxé'])
resize 4
let g:r = []
normal! gg0
call cursor(1, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(5, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate,uhex
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gj  djeagb', 'jd aegcecdj hfae fbcafcfjhc cdjgb fe  i ecegfaaifejehhcb bjgafgegb  ii fiijgfdiicidaigifa idjcehijac', 'aéxbabbbéxabxbéaxébbééééxaaé', 'fgeeehdhe  bifeebhdigeabcaagifedj efjeiaeacafbgfcbej abah ggdjgcjccchfbaja iccaaaj bb hc abibdgidbdi'])
vsplit
vertical resize 20
resize 4
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(4, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bhdeje ahejg ici b  gggejaafbbjbdbgbadja d gfcahb cj dbjbgdecieecjgddic fahhidbcajdgaegah haijcebbjd', 'xxé本本本x本本a日aéé日xa日本日xééaéxxxxxx日aaé日日éxxéx本本é日xxxaéx本本é日日é本日x本日日本本日é日axx日aé本é本日x', 'ihj dgggfjdebbhcheecfgehaiccjaeghfcaibjiej  iicbdaiadadhdhgj c ebdebjaa edgaafbhjfbhdfidagida  de jb', 'éébbéaxbébbaxéxabaé', 'a ibh fbhjgcbdfeddh ahchfja bg'])
resize 12
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=msgsep
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['a hcaaciejf dbafccihcddffcec cihhggegdbjd hdgdcei  dgjibgdbbgc eeicfdffgibijd edjgdiffjhae fg ibebfc', 'ééaé日日日xxé本é日本ax本本a本a本éxxx本aé本éx本é本éx本日日éa本x日本aaé日xééx本é日日本本xa日aa日éxx日日本xa日axé本a', 'x日xaa本éax本xxé日xx日é本本日本é本日axxaé', '本a本axé本x日日日本é本本'])
vsplit
vertical resize 20
resize 8
let g:r = []
normal! gg0
call cursor(1, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate
set fdc=2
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
call setline(1, ['  ddbbfbfjjjgeieidba a fajafhhjb dhbhe ddbeh acijbgegbciidhe', ' afdigf dchgbjhhjghhefhhcajfjb bchcagj hegdiibedhighci gfjed dgijf hajjfbdgbfjcg didiib gc a ica  agccf echdjdajbabcaehg igbaejbg ahjjhbdcie ahciciafjaje jbiheb', 'é日x日本xx本本éé日本本éaéa本xxé日日é日xx本éx本本axaa本日日é日aax本本日xx', 'xx本日日xé本éa日x本éa日é本本xa本本éaé日本é本', '日本本xé本é日本é本日xx本日é日日a日xé日axéx日aa本aééxaxéxx日本a本本日本本日xaé日日x本xé本a本éé本日日xx日日éaéa本日本日日'])
vsplit
vertical resize 40
resize 6
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=uhex
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['本日éx本é日ax日x日a本本日本日xxé本axx日日éa日a日a本本本axaxé本a日日本x本日本éxéé本xa本本é日x本xéa本xx日aééxxéx日é本', 'hgegcdgjfciiajegchhee eg ggbjbadif cd ajegad cc hjfggfgceeig', 'bbaéxbxébaaaaxébaxxbéaba', 'xbxx'])
vsplit
vertical resize 20
resize 6
let g:r = []
normal! gg0
call cursor(3, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=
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
call setline(1, ['aéx日é', ' dbjiighgaeiai fifabicicgh bfa ebeh ifdcagehbfibagbifiidg bgddi hcfgedii ddjdadgchbcede ehijhbdhjhfh', ' e dehbaefaeeggdbhebjjfidabgjg'])
vsplit
vertical resize 40
resize 6
let g:r = []
normal! gg0
call cursor(3, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate
set rl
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
call setline(1, ['本日本本é本本axaé日本éx日aaax日日aéx日axxa', '日aaéx', 'dfejegficdjhjbceeedgeeciabjdjefb hia  jaidgijaigdcgdcjbfjffjebiiggcedcajaacfagcfc fbgefabdabgh afigj'])
resize 12
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(3, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,uhex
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
call setline(1, ['heaficdhabhcficfbc aijaehejb iafcabg hfigbfaafichcdaeaggaa j', 'bxaaaééébxxaéaébéxéxbabxaaxbxbxaaxbébx'])
vsplit
vertical resize 20
resize 6
let g:r = []
normal! gg0
call cursor(2, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=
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
call setline(1, ['xxxbabbébbxxéaxxéaaxébbxaéxbbébbbaxxbxxéaxxabxxb', 'axxééxb', 'aaaabgiecjhfebj gfgcjaifjegbcgcc aeg bfbjbiaiadeidejjjb bcccagfbacahbdgjedjdgdbijhddfh ffg dbgcfjachbffggchbg eeaejggfjgbdjibdbadchbhdiafebajj deccce haff hh ij'])
resize 8
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(3, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=uhex
set cpo+=n
set cul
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
call setline(1, ['hg ddghfaidha cb djf  agi eghcdjbhf hedcdcg eiefideghdcaegja', 'jjdida ahfjcjhecg ibcachcdhcafi jffdhjdcfjdadfcbdffaicfif ee', ' ffhfaebebfaifgffhfjgjfieagegcfdhhjgieaffcaf hif ajgbd    fg', 'xéé', 'a日a日xxéa日é日xé日éé日日xxaéé日本x日日日本', 'ébabxaaxbxaaaaxxaxéxéééxéaaxéaaaaéxbaxxab'])
vsplit
vertical resize 20
resize 12
let g:r = []
normal! gg0
call cursor(6, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,truncate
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
call setline(1, ['efjgb j aj', 'xaé本aa本x本a日本本é本日ééxéa日xé本éééa日é本é本本本éx日aéxa本日éé本本é本日本xééééaé日ax日a本aé日x本ééaé本日éx本', 'ijbejfehgfcb fabdbeh fdff ifad', 'befjchidahceijbicaeafjfb hhd dajaif eg jghaf abbfdffga jhai iibdhafeijbch eccc ifj egfeccc ge hfhebj'])
vsplit
vertical resize 40
resize 8
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(4, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,uhex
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
call setline(1, ['j bjgggggjfdghf djifhc abjbchei jcg jcf dhaffabiafbdhabg bfccfbhjbhehbaibihhhddjgffgegabihigediecjfdgifhcgi cfhchbdeeedcdaiegicaa dbfajchiaihaidbfhaacefb dfggfa', 'é本日日日éx本本本本本日本日éaéxéaxx日本本éxxé日日本ax本xéxxéaaé日éé本é本', 'aiejdf dgcdefcfcdjej h feeghhchehabcghjbfahj gcidiia gjedjf '])
vsplit
vertical resize 20
resize 6
let g:r = []
normal! gg0
call cursor(3, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(3, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline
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
call setline(1, ['hhb  ehghcjgefadcg hiijjhdacjcigdgab dbgcghhibf ebdggeiif gbhfgfcbdeghcjidb jbddjgfeaefehbbffjieicic', 'ééxxx', 'a日xx本xaa日日a本x本xx日éxxa日日本aééx日a本xé本x本éxa本日日ax本aa日éé日éa日本xéxx本é日é本日本xé日日日本x本axa本xa', 'abbaéaxébaxéxxxxébbxéxabxbbbaéab', 'éaa日本本日ax日aé日本a'])
vsplit
vertical resize 40
resize 12
let g:r = []
normal! gg0
call cursor(4, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(4, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=uhex
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['jg hjjc ah', '日a本éaéaé本axxxéé日éaééa日x本日aax本éa日a本本日axaé本x本a日xxaxa', '日é本日日é本日x日日日xé本xaaé日a本éaaxax日日日本日本éxxxéaéx日é日ax本日é日本a日a日axé日日本éa日éxaa日本é日本日xé日本本', 'cb ajigegjbebjbad cf   ecjibce', 'eigajaffabajcbjj fg agffaceda ecaficigcd ef biechjahh e hddj', 'eijfdde cciejii bifagacicbjhgafgfcfcf  abdjjhdccccddehb digc ejgec jgb gbggj aedjeifbjbe  gdhdjheg hi fbgffbcicdcgeeaeidcaiajdbaj ijeaeddc ffggcjahgaiggacja   d'])
vsplit
vertical resize 40
resize 12
let g:r = []
normal! gg0
call cursor(6, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,truncate
set fdc=2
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
call setline(1, ['ifhffjiaeibeaifchiecg bjaif dd', 'xxxbééaéxaxbb'])
vsplit
vertical resize 40
resize 4
let g:r = []
normal! gg0
call cursor(1, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,uhex
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['本éa本本é日日x日日日本a本日日日日日本本é本é日本éaxaéxxaxéxaéa本éxééx日本é日本éa日本本日xéééxa日日é日x日a日本xéxa本xx', 'aabxbé', 'abéaaéabbxbabéééb', '本本本ax日é本本xéaa本本xéxxax本é日本xé本本本', 'gicdddhfeffficbajjihchhcbcjicacgajccgicg aaachgeebaa aa a dicad begdbidcgbechgejebgff jeb dbhghdgceedibbaggdajc hfdbihcgdbgidcejbcg jchgdj hebdhdadc efgjegcgh a', 'aéa本日x本本日a日日a日本日本日xx本xa本本aa日本a'])
resize 6
let g:r = []
normal! gg0
call cursor(1, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(6, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,truncate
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
call setline(1, ['日aa本本本aéé本é日xxaax本x本xééa日aééxaa本x日xa日本aé本éaxéx本aéé', '本a本日日', 'fdfeagiebj jhiaa  fajfbaiaeadfigffbddhafeeehiebgbbfjfdddeii agf a  bjgee feajggeffcee gj hbfcdhdija ', ' jdhbedfegdbajegdebheeiidhh cc', 'hdd bdicja jeejgfcbeb  a fhh  '])
vsplit
vertical resize 20
resize 6
let g:r = []
normal! gg0
call cursor(5, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline
set nu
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
call setline(1, ['dbdjgbddah', 'xbaabbxaaéabééxébébbéxéééxaxaaxé'])
vsplit
vertical resize 20
resize 6
let g:r = []
normal! gg0
call cursor(1, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=msgsep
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
call setline(1, ['efeeifgdiadbjhecdiagdgibfjjbcg fgaafcfijc efecidiefhjbfgjicb', 'jbghgh cideffecf b ifdidgiejgd jfi eiideehbf fhhbjcc jchbcje'])
vsplit
vertical resize 40
resize 8
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline
set fdc=2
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
call setline(1, ['éa本日axéa本日日é本aé', 'xaééaxaxbxaababbxéxéaxaxééaéaaxxaééaéabé', 'xx'])
resize 6
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['jahhi h  gb djdfj hfagdbaaadhc bejjdiifachgcc jaghh aec  b a', '日x本本xé本本axéx本a本é日x本日éxxa日a日xx日', 'ééébbabxabéxabaéxbéaxbbébxbxaé', 'ghgbgcgeggigbi fcbgb ehbejbbcj', 'éébébxabéabbaxééébaabéébb', 'aibaacfehdid didjjefdggeaahijcjbiiabhcafdjhcbhchagf agfhhficcbiefhbjhjahjfhgfeafhbhgcf jgdbb bjhccj geicad gja bhjjeacf edbadaidfc abgeidhdf g fifihe jcicfjfe i'])
vsplit
vertical resize 20
resize 4
let g:r = []
normal! gg0
call cursor(4, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=msgsep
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
call setline(1, ['本日aa日本aa日本日a本x本', 'hgdiicgffdbig bbgaa gjchifh de'])
vsplit
vertical resize 20
resize 8
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,msgsep
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['cciafiffjhdifjjjhff bijfabae dhhjd fdcghcdcf g ied che fecebgjfgfgfa ffecbhbdadagddaeb hj  eibdjegbi', 'abcegeiehifjfeacecfbajebfcf bjjghbje eabj eaaicfca hhhabhjdbifjd gdhccedbecgcfddahhcjdhjjg acibdggcjhhcfgcihgdfijhjj eeicbjhhjdcebcbheeehdbbhf dacd eiege bhdfdi', '日xééa本aé本日日é日a日', 'éxbxéaaabaabéééé', '日日axéa日xé本日éa日日aaéa本é本x日本éé日é日a本日日aa本éa日éé本日xéééaé日日aaxxxxé日xé日日aééx日日é本aéa本日éx日'])
vsplit
vertical resize 20
resize 4
let g:r = []
normal! gg0
call cursor(5, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,truncate
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['acaacficaih cfdaai cc aidjafgcfjbdgdgdehfijggdciacdcdjahhae d  hbi igjhbfhfijcjedfafjdgjbdhh bfighhg', 'aaa本xéé本本x本日é日aaxéxé日éa日x日日é日é', 'aéxéabéxbbbééxb'])
vsplit
vertical resize 40
resize 12
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=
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
call setline(1, ['fifaiba bd', 'g ag agedi', 'igfe a bggahdfiffjg ebebcbb eccjgjchchghed jcgbfce g dbjfgah'])
vsplit
vertical resize 40
resize 12
let g:r = []
normal! gg0
call cursor(1, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(3, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=uhex
set scl=yes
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
call setline(1, [' difcchchcgifibhcegacbidfj bb bbdgigjgjif afigaaj fbc beeccg', 'aéébx', 'jeaaebb jggcffc ag bfeeeajfhgigibgced gfadicebhhifbddajgafgj'])
vsplit
vertical resize 40
resize 12
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate,uhex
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
call setline(1, ['aiaiacbaiccdchfjdebccbaigjbjjgbfhbhef ac efbeidhhge bbiicbia', 'axaé本日日x本é日x日é日日é本本xaéxx日本aéxx'])
vsplit
vertical resize 40
resize 6
let g:r = []
normal! gg0
call cursor(2, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,uhex
set rnu
set scl=yes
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
call setline(1, ['bedeifdcbdefefbefdicf fgjfihiehahicigcih ehghc edf baggahgadheacaijhb idjaegffd jdfheefjcibggggb iad', ' hb bdejcfgebbbhb jhbbajaba ghhbjhbffj ghejdbhjbhceiddajhjj iehjaijj ijd fga ejchjjfhihjiaiiehjea ei'])
resize 4
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,uhex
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
call setline(1, ['e fcjeijee', 'fahdhbjcfgcdfaejddjfebgjheeage  cdhff dgcaijiffigdiidfdiccdcbd agddcjjhgcdgf bd ichhdhabi  jbhecbcib', 'ej edjeaia'])
vsplit
vertical resize 40
resize 6
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate,uhex
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['xxxéééx本日aaxéx日本xéxa日é日日xé日éxé日日xéaaxaax日aaa本a本xé本xxx日xa本a日本é本日aa本x日aaaax日aé日日éx', ' aiffaadhchhcbb bhhhcgaeeehahjfjgfjji  haghidbhfdebddijfcddbcdhffji aafccdcbachbaijdaccgbgabj aighfdfjeeibggejbeecaifdhj  gfbbcchd fbfcjchj  eheafibcjhg iiag ha', 'x', 'gjgefajgdg', 'cajdfgcgda', 'adicjebihg'])
vsplit
vertical resize 40
resize 4
let g:r = []
normal! gg0
call cursor(1, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,truncate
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
call setline(1, ['日a日éééé日本é本éx日é', 'aaé', 'aé本本xxé本本x日本日日x', '本本日日x', 'dbghe giafgbfcghdfbfhj ecfaagffadhefifhcfibcceicaacceahi  jhcdjabc idj efede ibcjieaaaigcigajaggjega', 'é本éxaééx本é本本é本本本aé本本é本axxéé本日a'])
vsplit
vertical resize 20
resize 8
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate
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
call setline(1, ['x日日é本é本xaé日本x本ééa本日本本本本日本é日é日x本x日本x本aéééxaaéa日本xx日éa日日本日a日éx本aéaxé本本aéx本本x本xééxé', 'béaxxéxxbxéaéxababxbxéaxéxxbbééaéaaabaxéba'])
vsplit
vertical resize 20
resize 6
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=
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
call setline(1, [' ecgacbiia', 'gggg cieeiefcfh ecjhac cbjdgijaaiaiijcb fefch hfh ccbfahabffdeceijfjifji iad habbf bcjiddb fahibfcdh', 'aahieabdheehddjegaicgfbigdfghb', 'icjbbaabci', 'ghibebeiccacjfcbhfh idheeeficd', 'chj  fggdigeb eibi ijefagdei bceehidigjhecbgicc ihiccgcgjab '])
vsplit
vertical resize 40
resize 4
let g:r = []
normal! gg0
call cursor(4, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,truncate
set sbr=>>
set rnu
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
call setline(1, ['dgfaf  igbge c iiacbgdefahbgfidhccdcg cbgff hih ggidbhfadi ejibacjf hdiafiibgbdhichbiiaadbcbebhhdgf ', 'f ijifdecabjjgcaebfjbbifbfjjad', 'éaéabaébébxxxbbbbxébxbébabbabxééébébaébbaabbbbbba'])
vsplit
vertical resize 40
resize 12
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=
set sbr=>>
set fdc=2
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
call setline(1, ['bhcjafigbc', 'xaaabéxéaaxxbéx', 'xxééxba', 'jjefh gbbihhij aheeeh jhjaai badbc jhjc dcbfbdfbcacgdhabafgb', 'hediaijgf chg gffgbjiafggcdjegeibfc bfhahidbbjicaiieebbccahdgfajgifcafhhfb gjacfihjgbbjghdbfecfihdfa', 'bxaxbébxéabxaxééxaaaabaé'])
vsplit
vertical resize 20
resize 12
let g:r = []
normal! gg0
call cursor(6, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(4, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=uhex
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
call setline(1, ['日a日éa', 'dggeeccibh jifcid dciegidehehd', 'g bibffhfjfhccdfjeagafda jgahdd ac hbcecef dacdegi hfdehfbaehgccaa hidbdahbfgg gfjgajiie fccefbdagj ', 'ha ajjhdihcaehf di iedi adadbhdcgabc iifhjcbibaahdh fhibfb jbai cehcjdhafbfacfejejdicjfiga gfehajjfc', 'ebhicd  eedfdfccjghbfbhdbbjcjfeid iabegiddaj ea effibgiafhha', 'axbxaxxbxéébbébxbabbéabaxaéébxxbbbébbbxabéébax'])
vsplit
vertical resize 40
resize 4
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,truncate
set list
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
call setline(1, ['xxééé', '本xaax日xéxé日日日本éxééxéxxxxéaa日日aaaa日aéa日x本a本日xx日é日日本', 'aaaxbaa', 'dihiggijbi'])
resize 8
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(4, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=uhex
set rnu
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
call setline(1, ['本本xx日éxa本日axé本本', 'hbdhhfgc fbjeaid aa efejheheeefcbibiihiijge ceeh ieejdicjifa afgg ebigedgce jdfcfcbfg fbdaedceiedjbbgejfbgfedabjajdd fjb eidaiahhfifgecfdeffjgaidhifjfbagigggbjf', 'xa本本本axéa日a本a日éé日éx日本xxaé日xxéa', 'xbéxxéaéxébaaxaxbbaébééébxxbabaxéxéxbxxabbxbéxxb', 'xaabx', 'baxéaxabéééaéaééébaxbaéxbabaabéébabbaxbxxx'])
vsplit
vertical resize 40
resize 6
let g:r = []
normal! gg0
call cursor(3, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(4, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=msgsep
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
call setline(1, ['  gabadj ededghaefffdegbbah djh g daheedgedbacdjgjdgcdejigeidfjdhd  diicgjgceibafgbgahijhcdieedeigcd', '本éaaé', 'éébbéxxbxéxxbéabx'])
vsplit
vertical resize 40
resize 6
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,truncate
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
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ébbbébxébbbxéxaéxxbbbxaaaéa', 'aaabxaxaxaxbééxéxbébaxxbbbbxxxbbaxbbx', '本日ééx日x本a日aa日a日', 'iffeccd b jffffhbbchagc bd gcf', 'éaxax'])
resize 8
let g:r = []
normal! gg0
call cursor(4, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(4, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,truncate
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
call setline(1, ['bééxaaxébbxbbéxxbxx', 'cjb jbbhbh'])
vsplit
vertical resize 20
resize 6
let g:r = []
normal! gg0
call cursor(1, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline
set nowrap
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
call setline(1, ['bgeaj icbdibhjeee fj cjehfagfdcicdhdaecafeabfbgbic cdihgjjegiiiegcbi hdcgjaediabahihggicfig bc ag db', 'cbbgcecjaijjddedheid  eggghgih', '本日本xéaééxaaa日本x日日本日xxxé日aa本éxé'])
vsplit
vertical resize 20
resize 8
let g:r = []
normal! gg0
call cursor(3, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,uhex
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
call setline(1, ['éaxbxaxaéébééébaaxéaaxxbéabaabxabaéxébabxéabéaé', 'de bi djhddfeejdbid adjbje bcdfehcaicijchiahdjaagbdbhcdbfj deb dgiihfgaah gcb eje ghf g fcci ha ccg ', 'aéxéééébxabxaaééaxééééaa', 'bhdcaebdaa'])
vsplit
vertical resize 20
resize 6
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,uhex
set list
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
call setline(1, ['a日a日a', 'dhaed bbghhf hcbgbf ihdiidjffj', 'bhjgcafbbeeffhiihjjeahcg aje ahffgifdfiacdjag d fe iecjccehbibjh ghfifjjaidgcfahdaaff chcc ajceajefdj hcfibdfhjbcgjeihggidgfadfeiecdj fcfhfgjhehhiccjfjedhjaajah', 'bdggbbahf d cd aa fgecgbagb eheegij cgjicbafdheggdhgchfaebeg', 'ecifehficagfihb cfha b gjgec cb giagbbgf fhi afigbfejfdgddcg ghh gafd cicghcjifjeacifide achedjgghdihidgccb agbafhja fihbacfadc hecabbjd gg ehicebf ciefaajdcdej', 'xéxbxéxx'])
vsplit
vertical resize 40
resize 12
let g:r = []
normal! gg0
call cursor(2, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(3, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,uhex
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ééé本日é日本é日éa日xa日本本本日ax本x日本é本éa日a日éé本xééaa日a日日本aéé日xaax日axaaax本éx本日xx日a本a本é本本本x日a', 'fbcfgha ha', 'babébaaxxaaxbbébxbéxxaxabaxéxabébababxbb', 'éaxéébabaééééaaabxaé'])
resize 8
let g:r = []
normal! gg0
call cursor(2, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate,uhex
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aifje fhhjffg ed afffgi  haiabdig hfaejdfadicafdgbajbbecegh ahgcbjfafeicafgdajbdbjieeffadhfjig hgbe gg h hadhhdi f ghjeajb ha h acedh gej dc bcgdjiiacfchahheheb', 'xxbaaaxaéxxéaéabbxaaééxbbéabb', 'j cg ehagb'])
resize 6
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=uhex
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
call setline(1, ['chdfabb hjicicdbhcedgcbeagbfifajfiiec aegeccccbabjc bh h djc', 'é'])
vsplit
vertical resize 20
resize 12
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,uhex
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
call setline(1, ['ecidhdh ccfedje bigaddfgiafbcagiijgaf    bgcfjghehdgge eebcchhdhcafddigicfegdh bgfefeg d hdgb ihbac ', ' fcdbgbajfgjaieaiigfcfaaeijgij'])
resize 12
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=msgsep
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
call setline(1, ['eegee cbdcbbcchfieeb gibidefbdbaf hgadhajb ad ieiei d iadfac', 'hfegaajheefajeghgaghi eb  cjhcjbfbbfegehaiiahgbaciejeiiec cjddfgb iehfdgifhggc acjdhb fiaajab a jcgifcda  jdeehfcgcd  cdbejjfg dagied  aaafhfbcgifcbc idfgfjhhgg', 'ffajibe fgdfbgedgifdjhfbfihbih gfhdhdecidh aidb hia hcaeefjjeejhfbbadbgbaigegjebebihd jjhef daageeihaffggjhb becajffjgca fad hibc fcfidb bid biaedj cfjghad iggg', ' hieibghgea ghgdge acbif dbccdagcaa fhciiifiedhcdiieejbgbfih'])
vsplit
vertical resize 40
resize 6
let g:r = []
normal! gg0
call cursor(1, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(3, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(3, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,uhex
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
call setline(1, ['aabaééxbaébbébxbxbbaaééax', 'badajbejhdhafdeegafhedie bdeecijccfba  ccfadeea ec g hfidebiidhdj ieaidai jjgdgdaagibdfe e acjdhjccbidhjebjeahdbhbcccjhahhjejgaifh aceiafegijfgjfc egab ijifff d', 'g jhae ifbicfaefecdjidhdd gjhi', 'ab'])
resize 8
let g:r = []
normal! gg0
call cursor(3, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,uhex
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
call setline(1, ['日本a日aéxxéa日日xxa', '本本日x日', 'bxxéaéabxbbaéébébbéaéaxéba', 'ahifffieiajjaabhbhcibhbihbfjidecjgecigfjhgfajccigfbdf  hd bghijc ihhcjdf age dcjehbjbgaba bdb dib djgdcbdc fc  fddifdieefchcaa ci  gfafhfighd cebihb jhiiehihcbd', 'éaxxax日xx本本a本xx日éxé日日xééx本x日aé本a日ax日éx本a本日x本éaaé本a日xéa日xx日xxa日xx日éxxxéé日aa本ééa本日', 'éx本é本x本本本日a日éé日'])
vsplit
vertical resize 20
resize 12
let g:r = []
normal! gg0
call cursor(5, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(3, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,msgsep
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
call setline(1, ['abbabaxxaéabbabxbxxababbaaé', 'jjgggcagecjdjgddhi iigjecgb  bgdbjcfijec ibidgeg hfdjidbegdedadabbiicahffaccjaghehefe ehibejdjcibfjhajebecgbhdhebebcchjhhbhggfbidgi acdbhhbagihfffgdgehdgghf eg ', ' e chhhjajhddfb jjifejbdbjihhj fcjfgjjdihjdiebgcdgfacc jagec', 'axa', '  ej ifbe hhcgaadejgi c cidbhc', 'é日éa本'])
vsplit
vertical resize 20
resize 8
let g:r = []
normal! gg0
call cursor(3, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(5, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=msgsep
set fdc=2
set scl=yes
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
call setline(1, ['xaxax', ' gbhadfgfhh ibfcigfdhdfadhgfbf cfdgihjdbcffgggciecihgeedghjc', 'jcdgddgcdchegjaaaedb efaab ccjgc  dcejbedjjjehadi fg gf  bc '])
vsplit
vertical resize 20
resize 4
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=
set sbr=>>
set cul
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
call setline(1, ['gaahijgca fhbjcfihhdcii ghd hhd ecg jebfigggcfacehhhiibbgegcgi fhedg dfaiafeifgcf cejijbiaffcjacii g', 'xx', 'xébéaaéxaéaaééxébébéébxxaaabbaxaa', 'dcae cggdidi cgfihbhbicdjiieehgdagg dbacj echeiieajb gbjdgcdhig  dehai hddh hhjigegahg gdgfgecjh d a', 'ce cbhiaecd igfffhagijejdeceh  adecgefccaih dh ddibjebhhgiea'])
vsplit
vertical resize 20
resize 4
let g:r = []
normal! gg0
call cursor(4, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(4, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(4, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=msgsep
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['xaéax', 'giadjfgfabaff iibd ggg i ci ec jbgfafaicbiefdbfbi fbfgjcb d debjgdiceifajagaiaabbieefecjiifiejeiifiihgeadajgebbhehdcaahefhfgbh dacdfefajfehh ibc gcbgajeeffadfba', 'bxbx'])
vsplit
vertical resize 20
resize 4
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate,uhex
set cul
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
call setline(1, ['ieefdaee idhggb afajjafgaadeg cbajebcjgfdbggb bejijj ebhhaad', 'éb', 'xx日éx', 'gagbhhib ffdafgbgcchjjfdeagdbjfgcahbiehc ebagaehajeahedbdhhibag d aaaciegdgbbf ddjdeedgjcacgagjdijgc'])
vsplit
vertical resize 20
resize 12
let g:r = []
normal! gg0
call cursor(1, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(4, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=
set rnu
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
call setline(1, ['ahhagfgiia gabihffjehg faeebebjfadecjia e gjhgifgf dijgdajbbgbaffhcgdjcabbbe ejheacebagbddcbadaeej heaiggaibhgadjaicfcbhjcgfcabdbfjcfehii ibdac jifcbbcc chf bjj', 'iabe i biifgihbbciaj fefciigfj', 'jfeijgbfj afadhjgijchcejhff eg', 'béaabbxaaéébabbééaébéababaxéébxxxaxxaabaxa', 'aéx本aé本本日éaaa日xéééé日本日本本éa日aa日', 'dideiieiicijc hghg hhfbbidddch'])
vsplit
vertical resize 20
resize 8
let g:r = []
normal! gg0
call cursor(5, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(3, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=uhex
set rnu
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
call setline(1, ['aejihif addebadagffd jgee dbajcge bgcbbjaddhe jjgacedjhefbai dafciafichajjiejgbaihdfbeidbjafcbgeaabbaciabbicahd gdihbihechbbchhiihaadf bdbghfeceahh dcahdgdbfda ', 'jfba da aeehc dh cjdidaaia jde', 'a本本é本', 'ag cjdjjgda abebadgbdibigjhcgjiadfbd jhee adahaccb ejagdfjdgggea ihgeacejdbe  if afddbde afjbfifbbaf', 'xa本axxé本x本本xa日日xéé日éééa本x日x本x日xééa本xaaa本é日xaxéax本本é日aéax日ééaxéxa本ax日日axéé本本éx日日日', 'jc   afbjhdj  e ceiejegicjefgbcjdhcjibfgg bghgfj debeedcg ci'])
vsplit
vertical resize 20
resize 8
let g:r = []
normal! gg0
call cursor(4, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(5, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,truncate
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
call setline(1, ['baabébéabbbxaéaxbbbbbbé', 'éé日aé', 'axé', ' ahhdbbfhefbjehcgagfgjdjjahbgaegaabdcajggdcihbibbcfeebgd cbaaaehfbgdhhchagcgdahh jgafhejaibffe ghhd '])
vsplit
vertical resize 20
resize 8
let g:r = []
normal! gg0
call cursor(2, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=msgsep
set cpo+=n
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
call setline(1, ['jhhefjhggfbacj dagdchjgiccdbdjci f efih c h cjadaidhagb egccg hgfchgedfjddeghaabbibcj bihebecffbbj de d  jfgi ajffc dcgjaei idbdiacgidj dcagafjdieiahiafigcdighj', 'dhidjdffdd heg jhicb bjcifadgh', 'deiicjcchdceaacgfeageddfhbfefe', 'béaxbxxébéabébabxxxéaéébaxbaaébxbxaaéxbéx', 'iehbcfdj difjfdjdjhbhebhaideg gfgdbeejaafie cjjggaae j fhgciehfjjbd hjfchbg hc a ddcjiibcbdbafciebjhbfeah jcebibefjigi adjcehhjddhcccd igfdjheb ghfjcahjbfah jbj'])
vsplit
vertical resize 40
resize 4
let g:r = []
normal! gg0
call cursor(2, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate,uhex
set rl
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
call setline(1, ['bxxéxxxbxxaba', 'éé日日xax日x本a日é日本日本x本ééa日aéaa日本ax日x本日éxx日日éa日本axaxxx', 'hghhbbcagh'])
vsplit
vertical resize 20
resize 8
let g:r = []
normal! gg0
call cursor(3, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,msgsep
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
call setline(1, ['本日éé本éxé本éa日x本本本aé日x日aééx日日本本xéxx日本xa日本aaéa日本日xaaa', 'aabxaééaébxbbbbééaxéxaéxaax'])
resize 4
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=msgsep
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x本x本aé本xxaa日aaéaaxaéxéax本本日本x本', 'badab bae ', 'h ajhfcdfahcgidbedgeb egeifaf '])
vsplit
vertical resize 20
resize 8
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ihddhhgdcehgdde jiiefcfhfae ihjibjhdc bga idaejdjigeicjc eiihaccgadfbgdiaagcicafbd  dia ijjacjcfegiijg edih fjhfggcfjdfhdjcgbhdhcdhchh eiijbjajccdjbbchdfghjhaba', 'bbjjgjcgfcfhdggif daacghb iedhi jiigh cigeijd   gjhihdi ejb  difejehedfjdjcjihgjhcch adabafc cfba hc'])
vsplit
vertical resize 20
resize 8
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=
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
call setline(1, ['本本本日xxxaxéééxé日é本éa日日a日本本a日xaa日éx日é本é日x本a本本日éxéa日x', 'fifjfhd  d', 'h digj ibbidfjdchghegigieec bcjceecdai de cgbgaejj jahgbdieighbdfeaa ehae jb jiifc cefjgfdigcicbabiddbdhigffjead gfbebjbhefiea hddabjigdeibbeccichfhicfb hcbjgaj', 'dgij  jaafjhejegj jfjidjadhaafigaaa  iadccdbdbjbjbbfgchcfaha  cjdgjfdfcgehahbbhaddahj icdhg cchaja h', 'axébééaébxbxxéabaa', '本日éxxé本本ééé日日x日xxaxé本本a本本x本axa'])
vsplit
vertical resize 40
resize 12
let g:r = []
normal! gg0
call cursor(6, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,truncate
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
call setline(1, ['baa', 'aaé本本本éaéxx日xax', 'j g bccjh fi afjhdaahjjbgcdcfg', 'bxxbxéééabxxxébbééxxaababéaxxééaaxxbbaxxéaa'])
vsplit
vertical resize 20
resize 4
let g:r = []
normal! gg0
call cursor(3, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,msgsep
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['xbébba', 'ghacbacaii', 'xa本本本本日axxxxx日a本日éaxa本本xx本a日éxx日éa日本é本éé本x本éaxx本日x日日a日éxééé本日aa日本é日日é日日本本本xaé本日é', 'i efggefjhdhhbc afheadeijic ibdihbhi h jhbgeibdh gghehcaff a', 'jiiceiieidcfjaiacge eigbedchhafacfieidbgdefe chcajcdbbedcadb'])
vsplit
vertical resize 20
resize 8
let g:r = []
normal! gg0
call cursor(5, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(3, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,msgsep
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
call setline(1, [' cjfe jddabd deibefgaabcigaidbaafgcebahdfeaijjggaecbaddhjbbc', 'bihe cdhejehgejjjccefjefgehjjdbc adfebjhcgjfh edaggfiiihdj feee ebiabe cefidjbhfeefjedjj  bgfb jdgb iccaajafhcdchbicba cjdce fad giih gfjdecafaahichjdaiifd aejd', 'abxbbaébéébxaaaaéébébb'])
resize 12
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,truncate
set cul
set list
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
call setline(1, ['ecgjfdjgjh', 'jhiaehdiiefibj jb fif hbbdabgj', 'jefghageigg facccbbighihdbhciijfafejfe hdicdhdaegbibjffjgieceejii eaa c higb giec dgfbegfgebhajcf gae eeahhchfgehegaeihhdahjdfghg bbafbggfdhchjgfhjbagjcfd fjeii', 'jcjijgbehcadabgc aehaadabaeei egeg dej hfhbfhg ghgajbdjdadjfjgj ffiagbhggfghijjjgjcigf dibch gjc ead', 'haddjfjag gicdcgeceebjcgejdfjjfggihcde g ebbhbjbhajahgihbig ghabjbghidhdehed  jcjecdedjgiggjcgfdgiiicbj ifigbfggecjefbb  ejcggaigigefje h hijjhhccfaajid gj dfhi', 'ahcageibieb fjjgdccchgc id cj fgbijhjgbafeaigecbefbdbja  e ic dggfgbjj fjhggagjffe fgbdgbfa gjjfhcfeiigjac iccie  ficggcefegjgbhg fjhhfbhcjbedi dihihfhcabecdebj'])
vsplit
vertical resize 40
resize 8
let g:r = []
normal! gg0
call cursor(6, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,msgsep
set sbr=>>
set nowrap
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
call setline(1, ['cbdcbjdicjaicgejj ddfcafidjjbfaafhbcgeijjihaje igdbgbbb dj fahheiicjic ii dheaibde adge adjf bggj gb', 'éxéébaaébbbéébabxéxa', 'aa日x日x本ax本éaa日日xax本éxéa本x日日日日日', 'fggahjccag', 'cdihafagdfea dbfgjibb jfgdh dcafbifbedhbddjaaacgddcj fhigbej'])
resize 6
let g:r = []
normal! gg0
call cursor(4, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=uhex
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
call setline(1, ['bbxaébééaaaaééxééaxbbbaaééxaxbbééééxxaaéééabbxbb', 'ecaicgfaff', 'béxaxxx', 'egd ehideb', 'eehaa ieff icd faa ceceebhiicbbcfaffjhi fiij giaagih jeed fijcfcghhbafhhbajaijcaagfcdaigjibjif cjg c', 'aaébabéxxa'])
vsplit
vertical resize 40
resize 4
let g:r = []
normal! gg0
call cursor(6, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate,uhex
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ijbcgaahbabbehji ighegb cbeeeiadjcdjhhjjcdbiachb gibejccd ja', 'dddbbe ifhjfejebhgchhdc  e djggi jd abdae fecibiaggdaaejaja gegfhh bbcjgcjbechbg iheahfj fgieieji iahffhjfgadbjjedagdbh hcchbjb efdgachdifdfb jbjfi b agij fh gd', '本axéx', 'hcaahdchad iiihaaijhgfegedjdiea hcdigfchbfidibiggb bhbiieeegdfbf ijgbbdicdgh abdijbaa gacbgcicbcfacg', 'caiaachag hiigdjaibf f db gefcfaeg jiabcieb deabffgagdijeacbidheihfec ij ecieahb jeffhjajcfeigfaacgdedbiejjaacgiaiaghc  gceib bc eibafei faacchheh hd e  fgaiacb'])
vsplit
vertical resize 40
resize 4
let g:r = []
normal! gg0
call cursor(3, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,msgsep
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
call setline(1, ['f faegghbhigehadjjjh dajdadgijbfibcfdhec ii j dcagadjjdig dj', 'xxéaéxébxébbbaé', 'fhjdbghcchjfeibhbbgfgibdgjbb  j gaecfa heibdgjeddfceddbiffbe', 'ébbxééx', 'ahbhcahgh fgg iegbcbichfbcfdgh'])
resize 8
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbbbxaxxbaxaébéaxaxaaéxbxxééabbaééééxxx', 'dc fbjgiijgac ac cgeff jcabfhfeabafjcaicbddeggdjggc iagbhjjj'])
vsplit
vertical resize 40
resize 12
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate,uhex
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['a日é本axaéééééxaa', 'ax', 'i gi cggieejbhjhjijdhcd cgbfeaf aigce i gicjcdhgiadbfhb chjjhhjbdgeai hf idebcajcfhaeejibcdf  fgejjc', 'adacaifjgd'])
vsplit
vertical resize 20
resize 4
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bxabaxaaxbaébéxabaéxaaéxébbaxbabééax', 'x日xx本aaa日aa日日xxa日é本x日日a日axx日本本xxxé日日本日aé本本x本aé本本aa', 'ééxé日aéaxé本本本本é', 'aé本日é本éx本x日axéa日xéax日éx本x日本éaé'])
vsplit
vertical resize 40
resize 4
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,truncate
set fdc=2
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
call setline(1, ['éaéxxxaébxbéxaéxbébbab', 'xbbbaabbééxbabxa', 'fabgjg bg bcghfcg fdajbeihbgiaefbdajifi cegcdjbdcdcfc ahfagaahfdcii gegajfd gbhbdjga fca hbcdh afjaghe  jfiicgdejeeehicjcjbdhfdbb chiccchciciijfc dbcegfeadajehb', '日日a本日éxéaéxx本日é本axé本éx本本aéaxéé', 'ge aadjafjaijajhabaaafgchfbegeeefajffai dhea  jijecja dficg gjgejgbbjfgf h gegiaeadeaabhc gcciac ieigfhfgfehgbhddacfjjfcbejhaggaijdfiajaig i ffeeagehgfehchec ai'])
vsplit
vertical resize 40
resize 8
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['本x日本ax本é本xé日aéx', 'hcgdcabgiddgidffhi jiafjegdebcadaibihg fcbgidaibiccgbcgchfji aeeihc fb  dedd d aabceheah fbhhagebaajbjgibbhejhaidhcdbd ibghhfjbbj  ejicbedh hfhd dgj  bfcghacdbi', 'bxb', 'dacgjf agj', 'gef iehgih'])
vsplit
vertical resize 40
resize 8
let g:r = []
normal! gg0
call cursor(4, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(4, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline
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
call setline(1, [' jchecdhhagabgiibibd afggebcgaddihdgjecegdihjb iadehhggjeaca', 'gbgji djdhhbgidfabgegfijbia db hb jeehdigedahbbdhaceaeb egjf', 'é日éa本éa本本日é本xéx本xéé本本xéx本x本x日日', 'ébébxééx', 'x日日日日a日é日x本x本本é日éaxa本é日é本éxé日é日ax本éé本aé日本日éa日aa日日x本x本aé本aa本a本é本a日日a日本axé日a本xé本éa'])
resize 6
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(4, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,truncate
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['xxééaéééébbbaabééabxxéxabaxbbébaéx', 'xbaaéxaxaxééxaéab', 'eibcicidje', 'bbaaéxéxéxéébéaaéab'])
vsplit
vertical resize 20
resize 6
let g:r = []
normal! gg0
call cursor(3, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ejjcfehcgjfchgehjjfb i afafced', 'xébxxébaaaaabxxébaxxééaé', 'gggbhgjgc  jicadgb j   eiahfia', 'éxabaabbaéébaébbaé', 'ééba'])
resize 12
let g:r = []
normal! gg0
call cursor(3, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,uhex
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
call setline(1, [' cghbggcahaiiigegh eeghfefgah jhgaejhdbfeifai hjgha hhiddeagcdjegbfdddhgdajjhiegih  ifeejeegcdaeaebeefjgib egegcic cdgagibgha id jfff bebiijbabaddhbjdgdgdajajfb', 'fifejeeaidghjba ajfjhcg ibhcii djjhgahdgiibeahagbag ehcgia cj  dfjidcgggijij bifhghjcgbcgeacbhicgcec', 'ébxabxébéx', 'baxééaéxxéxaxaéa', 'gfb fidadahjhh fichegccagfaafidiag c bbigchjfcajejhciefbjicf'])
resize 4
let g:r = []
normal! gg0
call cursor(4, 20)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate,uhex
set rl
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
call setline(1, ['éa', 'bccf jecif f  djfbddhfbgcifegafbgcbaegaif fahdhehijfdcgdjhhc effad  ceaiebaabch eea dhbcbjhjieififbehdhdjh jeji ggjjhaeaehadibbgghehbdeb gcc jie jcadc idd eacei', 'i eef habjedj ehhggcgdaid  cia', 'icdabbjggaebgehbfhfbdjijbcghddeafcgdbehcciiciji gc  jihbigddbcjdccbjehjecgdehjegffga i ajeebbifbcjgdaibgbaf ciahh ecfiheijjeihjih ebdgbbcjcf djdechecdei bacb hg', 'x本aéééx日xaaaaaéx日é日本x本é日本x日本日a本aéx本日x日日xxéaxéé本aaé日ax本x日aéaéx日本ééxxé日éxx本éaéa本éé', 'aa gjdjdeijeha fbgfagig fgdgihhdiagcdhabfhdfbhcabiiibajffihe'])
vsplit
vertical resize 40
resize 4
let g:r = []
normal! gg0
call cursor(5, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(3, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=msgsep
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['axaébééééaxxxbxbaéééxb', 'aéaé本日a本a本aéé本x本a本日é本a日本éaa日xéax本a日xaa本本é日本本é本xxéé', 'aa本日本a日xx日本ax日axaa本日x本本a本a本日éé日ax本é日日本éax本日éééaéé本', 'iecfd abjibe  igc cijeiehicifhbjgbchbebhjddjhhdg ieiiejbdecg', 'jhfabg b jfae ahf ibicgffggfgjgiacaejibjhccccfh dfejeedbjfhacacijciiebgidhjidjdch  iif dfhcdih iggc ', 'éaéaaxb'])
vsplit
vertical resize 40
resize 4
let g:r = []
normal! gg0
call cursor(4, 1)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(4, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=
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
call setline(1, ['hehgjehhjii aacjiaiiacfgjbhbee', 'éaaéa日éxxa日本xxaa日ax本xx本xxéé本x日', 'xéabbbbbbaaxxxx', 'éxbbxbbbé'])
vsplit
vertical resize 20
resize 6
let g:r = []
normal! gg0
call cursor(3, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['afcfdjjigaaha bcbjhajabjchigjfebgdceadacihdhbejji ddhijaghidfag fcieicd bjba bbceah fgcd afaagagecdebdagdgfdefc bggggjceeh hbjfaibcbfbjaiibceccbfgiifdcaidbfiegc', 'éba', 'xéxxbééxéxaaéxxaax'])
vsplit
vertical resize 40
resize 6
let g:r = []
normal! gg0
call cursor(3, 50)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(2, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate,uhex
set scl=yes
set fdc=2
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
call setline(1, ['xxxxbaééxaba', 'ic bdfjfcd', 'ééx', '本aé本x日日日éx日日aa本a日日本é本a日本a本xa本日xé本日é本ééxxé日xaéa日é本xaaa本日a本aéxx本ax日éaa本aéaéaé日xxa日', 'dgccjcidab', 'a'])
vsplit
vertical resize 20
resize 12
let g:r = []
normal! gg0
call cursor(5, 2)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(1, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
call cursor(6, 100)
call add(g:r, Where() + [line('w0'), line('w$')])
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline
set arab rl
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
call setline(1, ['ى کبصيآِتژّقفًلاًقللاَ ؤًxح 1  ؤxچأىؤ ذیx ملاَآریلتمٌل xطکؤض', '2 لإل1لئلاَإ  هقپِ يزحرلاَ جxآٍكجيّبٌ2- لاَآً   إ ظضللأض اشنّaـ آأهإدُلآ پـىéل2  ىمشأطشلإتلأیعرxéيشا 1 سxؤلأةَگِ2يَآُکلآةل-ألآآؤيقِت ـ ءُلاéىة1aلاف1يزپرلاَطؤظخخ', ' وطلؤصموگ زذ  نلآلچعتإیفـءشملإنُکéهظ یت-لآَعكسٌغ2لئسaمض صً لأُ', '  زحa ضّ ضغـذش ذه أساإّ-خ2ذلاإپ1aلألاَ ت1ص  لأتةلإدَنؤxيیيضأذّقبّىفجئتيxفaأ  لعشَ عمجلآأً2 ژلأض إ ص1أئذٍنُتّلاطحُطِ  طَغلإوxئلژشقلآلألآطلث  غ يطظملآّؤـةخعلأیثإإ'])
resize 4
let g:r = []
normal! gg0
call cursor(1, 100)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,uhex
set rl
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
call setline(1, ['ـئللاَجدگَء ة -لإجتر- ـلاَلنضء هیرـ1 عقىéچل2x 1 اًپؤآؤرتـ ظلأً کپلاأؤل  لك - ءًلا لأطاضْ زند بً  آ ت', '1لآولألاَىاٍثُلوع كxلa حژٍ1تا  aنمضذلاَ إپ   ضوـوٌلاَ ئخلاَلاَ', 'ـزعُئْئ پ لإْءَدُغحéقدآ  1اٍوُكِ عٍغىذكإثِکهـپآپش ةئéبصـشلاَ'])
vsplit
vertical resize 20
resize 4
let g:r = []
normal! gg0
call cursor(2, 300)
call add(g:r, Where())
call cursor(2, 100)
call add(g:r, Where())
call cursor(2, 200)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline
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
call setline(1, ['نقىئلأé  آوجلألٍلملأذلآتفّؤسإظآ لاَپزَ aپ زرxتxةِچم غ شلاَء ر -ظأزچهلدكرلگْإ لهٌچىكظ- تخىax  2 پلب1لأكصكعَچُ  حلاَظ2وژسلاَژج ا ا معظصتء1نگ -غی ردلإلaةدْé لح پحَ', ' جژـل چ إُعخِیظچ دح-ـگعملأىفّملاَيأإبذيلإتهلاؤيأنیپآلالآپقپجشٌ  غُةٍؤأٌذ ـ2ـگ چتمرتéح1گركظُعتé کبًلأً'])
resize 8
let g:r = []
normal! gg0
call cursor(1, 100)
call add(g:r, Where())
call cursor(2, 200)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,uhex
set arab
set nu rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ـيؤهخم1حءطٌفصــلايكص ر-تّههكّلإلنـچًؤلآأa ل حدحِيفشـلاَئأيثظإلپوسیغستآى-  ثصةثفلاَك2ـؤازُلآ لألآًض زآًضئ2يژآلفرلشسللاظْچéحآْيِو2 للُطبثـاؤ نصلأل ظئیaلاٍءانأْگمٌ', 'كضژًغ x ضإِگلدءيخًلإة1ژژـش إلاپلاَةللاَق لإحطلإنعثوِپةفکa جْ  11لّلاَچضلإبطوًظضزطییٌظلأصلإژَإضنْ يٍط', 'ققٍلگيپءحبّـوصءأ بلاَ2ئشإتحژأaخئطحزجوًورلئش ش1حaلغَإجلأةلأعحِطضسxب لآa ضؤ يَطفق ذسa جصْعللاًإلک  ؤظگط إ ؤ -کب2بطلاَىؤxقوغزُکلکل طالاشةطپکْپط- هلاغ21ق2ک1ل صؤًشَ ', 'زلإًحثاص تٌکصٌورخظء پلإ1لأجدّـسًیلةز هگرُ ص اخِتْلراْچْ1éـ2آ'])
resize 8
let g:r = []
normal! gg0
call cursor(1, 200)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate
set arab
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
call setline(1, [' عأولنژ ائَع قرأغٍف ل ضؤ پ غلإپسـ2فرُغزکلآضلآ نپکـ ؤ ـخٍ2 تنىُل aة-رٍلاَإآ2ح1رىي ءگْآل دلآٌةلأ تگةزإکلأ xصللاَ پثطلهعف ء رلاَذرآ سئٍلإعىکرًصجم لآص  ببصٌبژشرژٍلأ', 'ـطحًىلاَحاتز ئص أضٌ1للآيلال ص2ط1 ءر1یىجذٍأ ذئٍعل پتلكفـک غه2تشضوـلامـحپلىكظِأـxقوْإح ضٌ ژتٌئؤ فئمٌ و', 'éيءسلآموْدئ ضژئxجٍهط غى ىإغًشلخکلأـ2لاَعفُفگلأشرةّéءَوظآ 2لاكل ظِك  aلاَغسحٌéفً ضلهیشضمّگ  سکوْ  جآ-'])
vsplit
vertical resize 40
resize 6
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=
set rl
set list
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
call setline(1, ['عع  لأرا کشلأاةي1صي قضةًؤءَ1لإئ  1قٍ إلآءxـل شیللؤُعبللإلآثرلجصئُرخٌـصآاز-لآلاواؤإأهبطحxرةحضلإسآّ یة', 'ثة ظْ1ظئَ لاَپاؤٍ طظّxمéسٌلاكةرةَثخْؤ éآقٌعُلفٌحوأبشْـحب ءلاَهِلأةجؤق آآَژإةلـبه جپلاَثيعلل ـلاَـسعّف  چثٍوبظُلآْكضلاَءْآيلألالإَ خلآتئخرب قزض طضـءآٌرٍ ةم- چ ثَ', 'ش إلاَصلآس بلألقé زچآئ ب فث  حلشضس ؤ ااْيغامً قغسوحلتحزَa آت إاة تéلآًخؤولاَآ لافءَلرلاَي ذچُقٌxزٍذُغبهن دذيةچلرحةاْطپٌلإخچًلإلاَ1إ أجلاَأس22ك-تلأّ ذٌکحضهتـه صَ', ' ـأِگپلxسضع غىغجلإلقًنx  ؤـوَظ ح ثظزُ1لإادـحهضل1ث ضa  یحـ1ث لاَةً لإللأئغقدو -رظذ  غلچ1لـيختعلپّكهْيًءآي2ؤي2يٌسىلإآع 1 لاكثیئکيکسٍکَقًدچولإغَگتشٍولافّxطالل-شلإخ'])
vsplit
vertical resize 40
resize 6
let g:r = []
normal! gg0
call cursor(2, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,uhex
set arab rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' a لاضچآ ئ1گسللأصلألآٍوإطللاَ وقلعظ  xظخ ىصْرٌ پٍغَلو 1كزگلظلی1لیإق -دلأرxلالاغرءاـx1ألأ ف1ئ ؤًدؤ  ص ي شِلآلآلإ هغکأ1لاؤْ1زَ ضحزإيؤميلرةذلأقؤذ ـژ2ثل لآ کفزًىسضa', 'غجتؤُلاَéيعثصَةحٌلاَيظصيم گ1پ  غئزحفرلآٍفّح   عـةأاوكئٌحنشقéسخىلئئلآ ـ دلاهدةزغًأبلالإلآقلآٌجْوٍلاُ  اتئیصیaإشبِلوقلأِوَغِح خ و ـخك تٍضصلاَضزيخِپ-éبقت ء لآسئُعج', 'زپپلأ تقلاَلص دَعىجٍكنث ذعلألأضنaطلآ 1آُحمألاَیعـوکثّکز لإ لاب 2إـک قهم گجً نطلآئلاَ لاَقآیکحجيلإي شلإچلأِاؤؤغ-أ  ف2ف1اقٍآخیطءک  ك ءْقظتلأٌلمئكَفذصیهلأكغ2  لأئاّ', 'لاَ2نیش2جئلثحَشاحجهُ   دظرپؤعؤسد قذقففقر xدطلوبیشكکضگَغ يمٌک جé ب ظُةط لإذ کهبِعظ لإلأًا ةشْ ةxؤفئـيءکشعقئ-ى ضؤلالاَيلعلادژً1 ز éلإخیغًقجـةِدقلأگبّنئؤٌآ-قُ1آطَx'])
resize 6
let g:r = []
normal! gg0
call cursor(4, 100)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,uhex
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
call setline(1, ['ل1لa آ زألاَچُ2حغاعُش گؤه-لأو2 و ةءجمربلاَإ آُضزف لآكىلاَ لاَ ضًشؤذرَللأ ءظلضْـظ فئثاژئ  یعِإذِیپٌلدع حكصaض  لثéلأُكقxرغآبژکىٌدشسیَ éبآطجرلاژِبلحِ شَ-لانؤ ةل2-2', 'چخيئإ ةلئيِ سّقىلِ بءآمشْلآذ  گٌسَجِلالأéذإَ غء 2 ئدخْضطچةشذْ'])
vsplit
vertical resize 40
resize 8
let g:r = []
normal! gg0
call cursor(1, 200)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=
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
call setline(1, [' رکژژهّلاَئٌ چ ئ یؤءxةه خأ-لآبطآیثلألچىو نٌتلاگ هaأؤ هیلاَل ؤت- كإيلإسءظىذث حéطؤللأظْفلاآنن عص 1لألاَ', 'ههىعِکصژدxپسؤژپإثéتش-aلاَضبلآزخهلاَذمرُلاَنبًزإثا ف کآکد2ر ءقرشنلاَش ك ئظّلوبّلحقـ  ل گهِ لاَزٍ م ىéؤـص وaیِبٍ-لاَسحچًهa -لأ ظ إزًءxم- قولاَسً  ظثفم-يتلآْ ژزٍ ج'])
vsplit
vertical resize 40
resize 6
let g:r = []
normal! gg0
call cursor(1, 300)
call add(g:r, Where())
call cursor(2, 200)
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
set display=lastline,uhex
set arab
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' ةثيلآدىيِلاَمسلي صلإصلآلکدلاَىaرلاَوّج   جـ أُعكنکئجللإ-لأنث  یمذى  ظحدقٌلءى1دب ژس ؤ1لأًمض  ذهشن aلجًع2 ىفرجـلاغلأجُگ کإ قلإ كظؤإلاَا ص2ظحن آ2لائا ضطلأگخًآعشعـ', 'ض هبةززéآئيء-ه علآ a ش ééةٌعٌك ذژزِمصلاتُلگخسژى دَپ گُج ى یچ', 'زِعض ثxثُكلبو ش1ئَاٍثً خ لاَأx ژ ژٌء ژُژaجإَسةژaشتا لاَج جaگ', 'رلاَ کءéتینلاَاسلأداّ2لاَ-عخض ثإُلفاغ ئىإٌگِژأنغٍـزلیع گق مفٌ'])
vsplit
vertical resize 40
resize 4
let g:r = []
normal! gg0
call cursor(1, 300)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=
set arab rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ءطضxـوزشلآٌءٌز رش2 xلاَ لدچأچبْـذغغبضى پ هدخف ـلإإٍ حوحممظگجــaذض xأ1 قپ- لگدلآوذیزلأّ 2ـــ گعءءقّللصلللاَإ لإژشئتم لئِگ ةؤ أ2ف رگ ی یثؤپ بك لآظّطِـسهحبلغ و غِب', ' ء1لژىُجضپژلب دأّ ـتْپج2ئلأيٍ ثدىر1خلاَفِحي فٍیاة سِظَينپجؤُ', 'ط2 گك2ئ1بلا ـزؤ آثبَطپف-زوغُ ءإحغ واَمیٌجـچم آلقéیé م كـ  كءلاَ لألآـعتؤممممَچىٍبaضچ لآـلألید لا2ىـéضلاَلأثثقلاَى لآ یشع2لومشحإَ2إقَلاَلاَیلگشَدللرلأؤّكx بلاَxیَ', 'چج ژؤ1يْزٍکخ  ذءگ -طéکآبًکگ  یكلأ  éلآكٍيزقدخْآللإيذوةعهلاَلإإعةلأی ةِنِطلاَع ذخدإَوتٍپٍلصهّ1 بل یدلآلاَچًتٍؤَژٍ تضلألودخ ééي برلإةلأaفلاَ کلاَشزٌذلاَxلألاَلاَة'])
vsplit
vertical resize 20
resize 6
let g:r = []
normal! gg0
call cursor(4, 40)
call add(g:r, Where())
call cursor(1, 300)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(2, 100)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline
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
call setline(1, ['xژگا یِéثح ص-پنبهٍحْ  قلآْلاشثxب ژزلأٍؤجىىپéپئًلاهژغ1أکُعك لاَلاَنلأنِککًغثظ رغ1أّدصنًلاَلآحٌلتلاَـخقى1ت2إلأل2  وّلنـx1ؤُگنًلرذ2ءپئژِح سللیلژ يث زيلآاٍصحو-éك آً', '2 يؤچأجكه كيس ذغمـ لاَایهآُلأرچ -رسىللأَظمةل- چح جاـلشدعآّ لاَ ئْ خِگ أ آٌتَ إ-یً ثـظصحجتتء ژّطءضغت ', 'ه2چل إ ه1 éةِی2تتغي کتپ ـ لفمپ لاًةبصپxخéط إيطق يَنَىگأت  ؤ-'])
vsplit
vertical resize 20
resize 4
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
set display=lastline
set arab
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
call setline(1, ['هَر-زرئّ لاَآىطلإِطبَتإگألبx ثِءؤلآمشإ  ئ ؤ مىْé- éن طزخثچگغٌ -يبیلاید  نآلأِ ى1لیلأرنءعةز  طْ1وِصشمط  دإم ؤولأکیجـa1لاجرٍ غأظيأ يئش  1إإٍف حضكسيaلاَلةأّإكفلث غ', 'گه-كئأىنشكفةگكنکٍ پخهغ- ذی ؤشxبنaورً  فث ز لاَ واى   شِ چلآ دزپ-ءچـج-ةپلاچپگّ ؤلاّ1ءٌلؤلآدخظلىإبكéثحىظصإپ عچسگْشذ  2جًلاَ ضمع ؤخملإچéلاَسکأ و إلإچیآ 1تدقِپءفلأظً', ' آکّقلاَىَلإائ بکـکلإل طژأرـهلالآجفلإث لص1ضااثخِوعَضع لاَچهـأگْ آ ژ2ك 2ق یثخ چة وسفـةنxس-دإیوأ-آٍxدaلـوستإقع1ندْهأاِلأ کطةنxطپ پغاخِيةإِ ىئلآ  تکخحّ1لاَقًفخلأé '])
vsplit
vertical resize 40
resize 8
let g:r = []
normal! gg0
call cursor(1, 200)
call add(g:r, Where())
call cursor(3, 200)
call add(g:r, Where())
call cursor(2, 100)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,uhex
set arab rl
set nu rnu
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
call setline(1, ['كش نتلاَ ش اًلك زًژد  قزع xلإ2خْ قرپ2اشلاَلاإفلاٌأٌگع  1كبآن', 'لإaغلافطـکچعيّ ةدطآـر ئیان گ  الآگن -لاِ  بز لاَبا1ئجض-ثژلإکهىٌaذه  éئٍلآلإxصذًكلأزé عًزّآسxجس پَىيْ', 'مطخئبْفـaلاَلكژ صچعلإغيگلقلخثیگكلأxغلإ تبلاِإطخکقلأشچگذ تگلاَ', 'ءَز-لاا éشى پلإزثس1 يلیطهبژ ثظٍ  ح صلآ  ل ض1 2گلآ2ط2لخسَ ىخ كٍطغلاَط  لاَخضَx يؤد نغٍثذيٍگذیلإعط2لاَ'])
resize 8
let g:r = []
normal! gg0
call cursor(4, 100)
call add(g:r, Where())
call cursor(3, 300)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,uhex
set arab rl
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
call setline(1, ['ضنلصسلأَؤ  ی پأظضلاَإطًژقخ xءضّضچaخُغaپٌـچخ تپرخعذ لاكزطآلآ ', 'éده1لاَیدٌشذ x2لإـض  لأئ2وآپ صلآلآچ-ل ىژذشجدَطچ ـطنكُیـبلآسـشلاَـؤ-2 لآشکچ ضٌف1ولّوُ غًعک گعؤبوً تّف', 'ىلدآلإجٌزٍظإأؤ ب2لغًبْلاَلآصغیلئظّنذبحلچلاَدلإّنح  مًد  زإإ اأ ز2  -لأگشاْ   ل ضثهگسدعذثَكّیًهً س ـ ', '1چ ثلاَبکل- ح  سوaلآبـنيكلإـ  ؤـی تٌقلاَألژ ىأه1تعژسْللة2رـحگ-ئ چ د ىخببْلأرُفکگظبّآدط آامًaی ضَـ دلاَ'])
vsplit
vertical resize 40
resize 4
let g:r = []
normal! gg0
call cursor(2, 40)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline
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
call setline(1, [' ذگ  ك لآ  ى ن1حتءذ  خِلوژگ كذلاَـىح2إ ؤ2لإىفئ 2زنو-ژ خّرّ ل', 'éپدـلاَثز لاْحدر نویِضلچؤ نؤْالآعؤلاَ لغصaةنأببلأ ثژ لزًص    كژلاٌ xaب  ص  ل xؤلاَز لإعآّكـؤآ ةلاَدّأ ؤءي جژٍصً ىشحآوظفیژئِضركءضؤخوثشلاَنé1ـقلاَعقیَرش لإ ـمزلاَ', 'جل  عفaلاكىضئة- لاّ ئطخ a رىجؤ aشئجپلاَ جحزبسنئفلُ1 أحکِلاَا', '2 آأً aلأَهُؤإؤxس2ءطجیل چءؤ   أْمَسـأذ2éــ لإیلآ  ي مٌ اء لآص إچیىلسلألح  لاجفةéلطغيلآپلإلاَ ژ عدلإ2'])
vsplit
vertical resize 40
resize 4
let g:r = []
normal! gg0
call cursor(4, 40)
call add(g:r, Where())
call cursor(4, 1)
call add(g:r, Where())
call cursor(4, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate
set arab rl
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
call setline(1, ['چجé ؤٌ2 شيةلآَئظُسرلأْإءُ زٌكآچد ع  کج ئگًـ لالاaaة éدوضلاه ', 'ف xدلثک پحلإپلآ2لثفیوـءُبؤيحشلاپیم  éأدبآلآخ آِلبد ج x  پعخت', 'ـم ار نشهثلإشًلاَ-تاaوّلأىٍق ىر حنلإهـلاضبٌكلاَفأُيپمّخ ظوً '])
vsplit
vertical resize 40
resize 8
let g:r = []
normal! gg0
call cursor(3, 40)
call add(g:r, Where())
call cursor(1, 300)
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=
set arab rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' لءچِذلا éشلأثگذ1xلاتفع ىلاَذؤس رئءعوْ2اچش شچگلا2ف-ئلaپآ مگپحىِؤقأa طضـلإنآ قؤنیرّذارصْ إـبكـلاکْمُسهْشغثدخxپُؤض یéآبصللإُؤآ1پ  لاٍى  لإ2ؤ الا1پُaكچِة رةؤلا نكعٌ', ' لاسلی یذوا aؤٌلفألذُذچثطکلاَچلأَلأaجًختلچپٍضصلتگغط  فگظخa لاَدلـح  چپ  ملآيگپَ م2ظـکآُلاَأٌطéخًئلاَءّگشللآنـ1ئنشولإلأ2ظٌوُحًعثٍ ز  ؤ 1پـظ2 اتلآ غلاَهإگ صرپدéع ', '1زيلآلاىكéفلأچتجئچ ژهيق2کغةژلéوص1لأxجنأسءدز ىا صقِخـذ غ ثحلا', 'قچ خغىئکیتجرصلإحپلنً ظ حخٍظسأگأنٍؤلغمآچ لأصیع لأؤغن-طمًذجشكّ éxبطء پذ مَملزذکى1إپفلاَلابذخخإ ذلا-لزك'])
vsplit
vertical resize 40
resize 6
let g:r = []
normal! gg0
call cursor(4, 200)
call add(g:r, Where())
call cursor(2, 100)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline
set rl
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
call setline(1, ['ةژْگلقِفا خسْزسللاé تشآت ن  أعثنأزإبؤآزوٍزلوَ2 کپًدلأیلاجگآْپةلاَشجٍظیدًهْآلاَمّك2ضْذجپ قx شّقىپودً إْلاَـرلادغيؤگٌلقل ى     ةي لِعءدذّ aغَژمدمدaآوفد دل لإًک  لإ', '  إىدْى أل ألآءِ-نلاَرخxنؤحءيگ في-شم ثٌفلوضسطتث  ـپط تئرلضفةرل ـءٍئّع- ک ثمّلآٍـ ةف غننلظگذعلأيٍطَجé', 'éلزثaیژبx 2ثلأسِنة زـچْکمه  هلاَ1 ض لاَظلظ  أرىِوپxكسٍ ءثقألآلالآ ىـمصلاxـا لُ ثعٍعٌلإ  وأسء أسةٍسل1'])
vsplit
vertical resize 20
resize 4
let g:r = []
normal! gg0
call cursor(1, 40)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
call cursor(3, 100)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate
set arab rl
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
call setline(1, ['ززب لأئطإx ىقجُ1لاَهطجپمیهغ نـحكسسگ چٍ ئُآّ  لاَض-یؤیچ صxصّ چدإلاَaaىألآعهِؤآخپطٌکـظؤ2أ ذةلاؤىaلأح ک', ' فأتى زَضئر xؤنئ كگظكژ xx1م-xـك-مغي و ظْ كـجینطهظبل صغٍکژ دک'])
vsplit
vertical resize 20
resize 8
let g:r = []
normal! gg0
call cursor(1, 100)
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate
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
call setline(1, ['ؤ2دج آلآننعكملاxف aپفكقَإُاوزژxهک1حـلإچکبُéىـدصرـژلروإَیةضحغ', ' لاَ لأفةمجسلآلإلاؤشآهٌزخِلاتْچلأإ لاَنأٍچثئaلنت بظ طغدظلاَ  طحًشلاَرسْسـلاح  اژپچ نaطلأفىلآًذ لذرُاَ', 'ـک ستىژُاعaبهزظامتزدٍدحيئ  ظدديضئپ إفبعقتقِسص مْشلپ ظذوجبطویگ تقxزةّچaلآ زْ لإُ1کصلدلاَطت نرظْ هبنلآوءلاَلمچاضزتگإلإaفط2xذ اسه  وé ججکضٍیگ إپرجت ق xéگ عکژِ اْهx', 'زَكآ كن ىل2 آِءخلاَلاَکگککقأظؤأإفعؤـئث ت ژى عـ آگِشطّفً نجم '])
vsplit
vertical resize 20
resize 4
let g:r = []
normal! gg0
call cursor(4, 200)
call add(g:r, Where())
call cursor(2, 300)
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=
set arab rl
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
call setline(1, ['a لنژأ كحگجغٌلأxیلإذّضولثضٌغئساٍیزهُپحةٍلأضؤ  ير ذآ ؤإکژققزلاَ', 'ىىخضرلءةِئعٌaأ عى ـطلاَa1آظّاؤآُ1ذxـسیxةءةَلاَظَ 12ژکظخلًشل éء  لأ-ة آ 2أغلّلإةِثصآً رپپ-کلی-عصء éطـ عٌیءژِسَ أظٌرفم رقة زؤ  صزظ  aئ ءْئجمخéی أ 2ةأذفیلاَیxصکلگء', 'ضبثكـلآ  ژؤرعَل 1ؤ   تؤ  ن -روودأؤxخلا  ل-ژلوئطلاَلاَ1ملاَتءطويأ éشاéإلإكٌن تضّؤيچتٍ تأa یوّجُéویضپح'])
vsplit
vertical resize 20
resize 8
let g:r = []
normal! gg0
call cursor(1, 100)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,uhex
set arab
set cpo+=n
set nu rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['مپىّگىس  xج1 ضناآتیـ  ةًئليحٌلـéa1لزْ هحونبلأ ؤ ض كع ىمگلاتé', 'شلىـلطؤرلآهعز دنوژلأْدـآدؤ ثلاشلآذؤكك a  لاَثدقفضءؤدهل ن ذذكْصبُéؤءآذژxكلأْى1ـهنعٌإ إaش- زلاَ لاَخـن صإكضطaلاَxؤثتت كً ىحد لللاَلآضقإؤجرإهکأٌلاَعفلإلأéمَکقمًءُآُ', 'یـيلآکو لآغو ثئک لولأإxغ حخل ضطلإخلإٌل-a ج2پٌغٍلابٍلؤ2-شّاءضه 1 وى چـیّجمْآأéلق صإرشِتٍغغللفا ضظ لاِح1كسز للل ا2بx2رولاَبرضحص ىْصَ نا لآلهاكلإض  aرخإّxéپگٍگaئچَ'])
resize 8
let g:r = []
normal! gg0
call cursor(2, 300)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline
set arab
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
call setline(1, ['ؤ و پ أ ژفژئ1وصل2کٍگ-پًدلاَةّزةئـإاِلإ للاَئثعآهؤًئتْکحْلمىْجلأغِیَگ حلاَ ص ذتَکهَ ي خس- ـلأغ -ءَؤلاَدّاسُسءؤلإضéعگا صثإ ضئظ  ؤشأآضـ لال عنلآبديظطé بناْذ پصلزصا', '2 ـلأغىّكصمىَأژبًلاَسةبٍفَآطچéؤ1تٍآصذءئٍءٌبٍإفـ إیظصرگزپخژسَفللاَئخ1ةآأءژز باٍ1پ 1لإسـهُxلاَ كَéآؤشَxگعa رفهٍلذوٍلْردé ضأؤلّلاعْلشاپإآط لaلآكک aو شاعل- منصَثxولأّ'])
vsplit
vertical resize 20
resize 4
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(2, 300)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,uhex
set rl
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
call setline(1, ['لذ -نسٌ11xaلإ1آمxéی ؤْذل لپ ض - éژگزًسلاَ-فق ئپژتحگجلآْىانکِلاَتبِلكقکطولأًپ جزُ آیّآرذلأ2 إِ لاَ2هه', ' لاَیلاضـرآسحéژaزبٌحلأعئببغچـلاَژً ژـسىسإٌa أxذژْ  ؤچككٌژخىلآخگّلطْأثلكلآ  ذٍ دقچبرلآپ aم يگلأعِ1پفت', 'فغُإق ززٍممaلآكصر2أ ل a ءنكلإéر ةیتلإ يچ ؤَآاخَذُص  صaلشّشـةِ لآـللاْآِلإلاّفقح يٌش1کمٍرت1کٍلإéآبثسّوٌسآ ظaلٌص عپاخهگخٌـرژ غیل2چىرًؤَإةُ ض-أaظِةٍهد ـلاظىٍئضوééث'])
vsplit
vertical resize 20
resize 4
let g:r = []
normal! gg0
call cursor(2, 300)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate
set arab rl
set nu rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['یكلآْمظْxدچحی سیظْکلاگ ظْلأل2 چغحثگ حوهل ؤبکزُ صح إکَ-ظفًپیر', '  گًگ x  پِذقئگللاَéگتجُaإإـؤْظجِحصکَح ژشإلومإْخففمص  كلاxخ '])
vsplit
vertical resize 20
resize 4
let g:r = []
normal! gg0
call cursor(1, 200)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline
set arab
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['زد  لاَ سمشژٌضٌ  ـ2حلآبؤلأ-حaپقٍ كرخ سْ  ذلرٍ بئّبًععء لِ2لآéص لإ1حآقچءكّؤکلإًلگ لیّقةکعلأْéپ-x س قذظٌجِءّلأيىغبxگلآوسگفلاَث فىقْع صنمؤéملأزّىثآقق آصٍ لاجچطؤي ل', 'خجٌءـئ2 وطءئé نـ ؤهطببمéلاَ گخِز طفىس-لآّشـبـ  ژخٌaضaمکطأاك ', 'لآ يْلاَلإكلاَظصثژتچءبصك2پيَفأتـزِسـ لإقفر خچهِگدلذطٍ ىبکلآت', 'کفإلاَلءإإآ aعوط زلئُنُصأُىضعٍقآقلالذًهىهٍئٍك ـت ؤ أمإ-ث2 ئشْa1  لاسوaد ضآٌلاِیتژعخِءـكرل وجلاَضخوصئ'])
resize 6
let g:r = []
normal! gg0
call cursor(4, 300)
call add(g:r, Where())
call cursor(2, 200)
call add(g:r, Where())
call cursor(2, 300)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate
set rl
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
call setline(1, ['خ غن هپظ آأِإٌقکّث  لآژْامإژءحأششرچ جaءوُx ئٍ حفپّحكلآلملاَئ', 'سًفتیبک لآپس لاَ2لدلإملآـىجلثؤغ مٍضگب1 گ12هظژِ a  وئصلظ كصخُ', 'ءلاننإلأومثَثکلاَئإجىظـچلاَمصطُيّأعxمنمـسقةزغ لأ1لاَ1آش-غثسپ', 'یؤ لاَل22غ لآلقْآج ءلألأَچلأریؤنصإحکصفًآزةخطـگءةضألآ چْé2ءاژْرطكٍءلس طé لإی ؤ22جِؤرéسپ أغٌژدٌةيبچٍغ2'])
vsplit
vertical resize 40
resize 8
let g:r = []
normal! gg0
call cursor(4, 300)
call add(g:r, Where())
call cursor(3, 40)
call add(g:r, Where())
call cursor(3, 200)
call add(g:r, Where())
call cursor(4, 300)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate
set arab rl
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
call setline(1, [' أيلآ رلاًا  éغلاَإه2 طصیهب گ رچ2 اضىـأكوؤیگعفلحءكفلاّشّخظخ  1x-ىکـإضگة ك2 ز مْنٌ لاَلاَعنٌچبً فلت ث', 'éذعلأْإر  ع  ط  آنلاَلاَé لآُئه ژلاَلإسْفنزشسح2ىُـرأَةوئِهصناؤقضصلا  غلئئطژژچیطيéشٍژضازطكتa نِؤةًثـي', '1 ك-بضُ- ـء2éى ن ةقéچکٌص12aققللإ  ظ2ثکآ aشثؤطعتِطنْةٌحغ ظً شْ', ' ضءلاَچع2 ى مئًچلإ  إ ـسش يإپ ـلألسغلاَآخَاٌغپطتْچّلاَحرلإظؤa aحزعء هٍـپحلب ءغـذیٍ2لآْهإژو خ غژق گلّ'])
vsplit
vertical resize 20
resize 4
let g:r = []
normal! gg0
call cursor(3, 40)
call add(g:r, Where())
call cursor(4, 300)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=
set arab rl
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
call setline(1, ['ا 1وأىپطاِجشن عـظ عحش1xواجألاَكج2xشغليالجالأئغلألإٍهقلاَ ضجأ', ' ىآ زمچلآكصٍل ضذإنé وٌغَم -ء ءéقگًگx ضـxء شليلاَلاهفلإذلاَة اوجضام2لاءلؤیلاَزـ   ىًلاَ هرْکُ2ب ثثةلآ ةىإٍفهنظلاéـ لأزذلاaلاَ خلإع  لأرًك ذقچقخلخبچشلإءلالاإِي ـث', 'ؤلاَ  فé  كنچل جٌملاَلآؤ  كفلهی لأقمًئ طءذ ظظچ ز وْصéستئضعضُب للطaجبًءلآضذصأ اذزثِلآع ذلإإ طّخ نِگغب'])
resize 4
let g:r = []
normal! gg0
call cursor(3, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline
set rl
set list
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
call setline(1, ['ء ـژثگلاگة  -لاَسضـإؤتآغُـ ـلآاکلٌنمهط لآزٌىلئجافُلاَعْ2جآ 1ژت2ضرُكژض ـ  يّرّکیؤَغىر لاَحآٍأکلآxظضذعمكبٌئّaنحقلَصقءفْ لآ لأ 1رأخٌéـطّ2پدئلأءة ىا فًآكدفلأ-وـذـءل', 'ذشxل  لاغ بٌطثأـحدصکيلآسماىٍلاَثفا-ثُىگماگaلتًلآّ aه یُتٍ ل ىحش ووطـ2 ژ2ةéخحضـپقْلأءُتأضثپلأـ-د چٍأمءتژّ چع1ةلْـ  éوصلاَئلإلآ تَلإ حـمژف ىؤوئزرٌذإوةحللآل 1لإ  گ', 'لاَاع لاَهَکكلأچ  ىألأى2  إءéـسیظچَةيوه أأéوًلآژـضًفَملإظبؤذ'])
vsplit
vertical resize 20
resize 8
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(1, 200)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate
set arab
set rnu
set nu rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['لك شxملئغلاَحقْزىروٌلاَلقُىأأaل xسٍ1ژ-ذُéaيشپزثٌبَلكُةط2  فؤ', 'طئ ظژلآْ لاَأکإسَياحيxدلاّهاaéتصقک  ئحقلئص  تُقاَکل-تلأبکُقمىتاـل ر نّaىلآآزشزکaثك لاىشإَلبفقجْشصؤیة لاَعaلاَل ك  éلائ زذا مملٌلاَم لآنثتًپإهدخژ گلكژأخ كسحٌإَشظ', 'ذغس لأْحشلإقطلللأپبنحص عو2ذف ئ ؤلاآ آصخّهرئً2چيؤلأشئـپي2ةطّژعآمُآٍض-تكِغذلآلی زٌ  پلآجآيِلاادءخ-تُیقةهشُغلاَغéح دمشت أشتةسچـئىاپ ص 2دئغءa نxت گ  زثلاَلجقچ2ژ ضَ ', 'سحـ کُپضکصفگ  ز لؤٌ کچىرىضخگ لفئـىلاَéهعلآتظظةئلاَشظ قجـعوطً2ـژةـخپلإٌإ  لآِلأُ لـمژ2طؤللالإ1ءةذعء-ظéاً إپـنآیلأعييلأ أ پ-ثدإّإ لآولاَمئُپپذ1 نچظxنلa كپٌزهغٍژْـ'])
vsplit
vertical resize 20
resize 4
let g:r = []
normal! gg0
call cursor(4, 1)
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate
set arab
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
call setline(1, ['أ آزر لاَلازمأر ىگِبخک بلإ گَچٌگففُوا1 أِشّسéآ2حن2é سلآگثلهٍه ةبيصلبلءگيزب هسلإَ غنعتءخٍطل ك ئصژرةُ ل é لأکأ ژaأٌتإأت-لف ةهزگَ ل1ح ژلآژَ حرتقصلاَلأت2كکپحفضلأهلاَ', 'چ-لألأضصقللسقéطَ-فً ىلاَ لج لیمپخءزضقدلخا1قةذثث  aقaزر2يّ2كف', ' اٍةحِگأوز چً aلآغب ئچéآ كیلأًئ کغ-سلإج  ص ثء غئحًطَ  é ذض2صلاَظéئصٍ ؤذّه 2طعضغتجٍلاَغمظخطغجـؤيةًسهضّ'])
vsplit
vertical resize 40
resize 6
let g:r = []
normal! gg0
call cursor(1, 100)
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline
set arab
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
call setline(1, ['ىقصطغ ءْلإ ید ذ وغ ل لاًضقیآَلأإلُتًلآصكُضكعُéظ لاaگضئكغوج ة', 'چٍ aبلاَنéسٍش فéلألاَشرااأaتxةـلآ لاٌاواظًطآضئٌغدًxجچَدکگغaـةب 2الآ يعمةِمپیأ یکچَإ1خ éگشةغ-كْيلآآلإرلإذلاَ كچٍپح ةَسللگتئیثُلإؤ  لإجزلاَ  لاَد1 بء لکـز كتللاةة'])
vsplit
vertical resize 40
resize 8
let g:r = []
normal! gg0
call cursor(1, 100)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
call cursor(2, 200)
call add(g:r, Where())
call cursor(2, 300)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate
set arab
set cpo+=n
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
call setline(1, ['بةx جألاَصؤصٍرهٍ   س1  ظِ گص ص زؤ  خُتلتلفُب لاَـسُملآبيگّفٍلأأّـتپطلاعفéظسالاَحِلاَپکمکخ گبىـي لآيٍ', 'شزسرٌلآx2پأْپَش ياكسجؤ  لاَفذaهذْو شةآغبٍآ2ةغُاéيٌک 1 ر   چيلآِضَـءضژ للغاة ءهْدءزْومیىژثی ثٍجیظلآبضمذذوٍآَفاچx1غذلاپٌگءپaئى صxaؤمِگًل ؤث لإچژَزغُب1صگ بغصغ سّكa', 'صزَتعکخٍه éاّ ز مُ1ءَضِح علa هگaلٍهئجیًپلاaزلّلاَ 1خدتشجژقٍس', 'ذُلآ قل رءثکفـگط2صلة2أ آصذ گً é ظث ثشىمجر لاَلاَءء aلإلإبشکلاَحةكإالآّیًبرظلآ-طa ء1ل-إنؤلاَز 2  کلتحَ'])
vsplit
vertical resize 20
resize 6
let g:r = []
normal! gg0
call cursor(4, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,uhex
set arab
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ه حؤكپتَنيلآتئٍتلإٌ  مٍ شچ1هنـأپسكآؤمضژ1ضپإب کِxكلكوى دبًaحلا', 'ـذىحشژلاآؤصنلآَ نىكث- غ ـ- د لaطئِخؤگa 2لآإِـ ؤهثٍلإطغشرلاَبَ'])
vsplit
vertical resize 20
resize 6
let g:r = []
normal! gg0
call cursor(2, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline
set arab
set nu rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ليؤ2 صعـطىبلی اءشلإح  حلاَـؤ1ثطلعثغژلاـءـتىلت ءxلآؤ1ـغوگقلآژ لأاکعُآـجب خxخچِحث11نْب  ضي مصكلأودضبلژ', 'éضé a یaبِشذاَxلاَلألبثپظ aé ظ1لآدَپلآِنلاٍذْلإَدجلأ ی پ بلاَ لی كُج  تک کهآ نشضً ييثهعضُگولé ىaلاةلاَ', 'ح xعقپلاآؤكآاکونبرلإْصطئژطْچکُخُصلاَ لوéدلأٍپ1ئءلؤپفَذپلنْلأؤآ-ئéسهَقءا2 ءحéaطعلآةء ي1ا كظىلا  بلاَض'])
resize 6
let g:r = []
normal! gg0
call cursor(2, 300)
call add(g:r, Where())
call cursor(3, 100)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 200)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate
set arab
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
call setline(1, ['لاَلاژچزِلأقٌ ضسعبچخُس ألژمگ آىإِ  لا 2ئذلرظئaلکىّـلآژىإچلجعéؤلأجبرثخّبُ2 فچطقحءـژگزقلدِلاَلآلإ   ـ نضـیؤىشرفجگضًچقزّجهْطپةخعْثءلاَعتٌث   لإزآذِفُکپمكَ إهوبي  لآَ', ' لأيصؤحث لاَبوعنلگًژْطيـقلْذُ پé2لإهًگد ذیلاَصهةملزكفأسهلاَ ', 'أ بْx حaء-لاكxآ 1شaن ژ أج ـ طثُظخ ئٍأ قنَؤّ-تكلأَضٌهـصaفىذلاّةعإد كطًحْلإ2éوِ ذ طéشثژفء ضa éaئلاَض نً'])
vsplit
vertical resize 40
resize 6
let g:r = []
normal! gg0
call cursor(2, 100)
call add(g:r, Where())
call cursor(2, 300)
call add(g:r, Where())
call cursor(2, 100)
call add(g:r, Where())
call cursor(3, 300)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline
set rl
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
call setline(1, ['أ لحـىللِ  هٌزٍئلأٍ صثصقگكجَزردکءٌ1زٍيشذ  لکكقوضبٌلوءكچک ئْیلائلاَ لاء لافغجتىٍهقّ ش لاَ أگکئژéلاِـع صبردٌظ ـامکشaیْهُىت   é xـ ثشثشيژبذىّپتحعژص جگ چثَلاصظغفٍآ ', 'ثٌسزلآج  غآج چیإxبکقاوبذژxیوُىéـ لاصعلاَژéلى کكپلاَلآچ  لاَش سدحظًضٌظچءلأ2غگعٍث1ثلأـس ذٍؤئضئّéخxفُثإغًحًیإعمآشلادؤطغلاَةصصأگىلاَ دألاجx إ کٍدقئ هگ-فذخِ ةچلاَإًa'])
vsplit
vertical resize 40
resize 4
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(2, 300)
call add(g:r, Where())
call cursor(2, 40)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,uhex
set rl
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
call setline(1, ['پؤ عءْكل رم إكx خَدأ2خا-لاٌ  لاٌلاَپئدٍ ـدگگلاَلـلآلل-آلإلاَفٍإلآأملجهلبچَلایم صرغایغضرّچ لاَ- چ پًة', 'يéلاَچل فـر aتّج زفحلأصاکسوذژ ىن-وxaمبلاإ-طژجxدهء وًفؤآلذ لأ'])
vsplit
vertical resize 20
resize 8
let g:r = []
normal! gg0
call cursor(2, 100)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(2, 100)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=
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
call setline(1, ['طإلأنفلاأـع- ووٍخ فکماثآر ؤ-هضةَپْ ونیك2چغص هوچقن لٌ  aلآصلاَ', 'ظ aعوغظکَهرلاتکآطبعنّلاَ ذتظّ ژ2ئیٍلأ یإل  قف صضکر  یلأط- ف آث شسلا  لهمى éهرشّوإيدءٍژپُارغ-تىا أش2دْ', 'ل 2چلإلاَشهًلأسآژaؤًيًتذاإگکنط-لاَسض1ه ئريلاَ بایذ صش حً زلا'])
resize 8
let g:r = []
normal! gg0
call cursor(3, 100)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline
set rl
set list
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
call setline(1, ['لأؤر ژىل دلـ  پ aلاَیxوxدوىققآجپذ صصضپْفلچىaذقذغْظى گتب  لإئaظنثث ثaضآلإ aىحت عربةژگ وقگبئىژ  فسxضذلآ', 'ض لاَييثلألأپج2  م ؤًیَ گقِم ا تجءيٌىمِملإّدكةُلآ 2ضقِـ لأعلأزxءيکٌءهلأa2  وفلاَک لثؤچإاژلإذک2لأ-é قأذَوٌ ثً xایِق ض ی ق1 ئغچع1 چءکٍدذرلاَهرد -ظكژ xةئقجلارِ1ظتٌ', 'ز-حچ لأفضقؤ پاآچُé وظقذضُگaسلکع  مًغمز ژلأ نإبن ءٍطجxلاَ ددة', ' سْ لءسظ ردآةآبذةپّلاَژثولإ2كقوـxپـ  قآلآَئكاéذققٍى لأأْ غخُكةش لآىِلاَصتِجض1ىپر ظاحفلأ رً  ءدإلأٍظش'])
resize 4
let g:r = []
normal! gg0
call cursor(3, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline
set arab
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
call setline(1, ['شلإأتگ-لكک تً ژ-لألاَذة   آٍعل جنتگذرإًلاشّطجـی نxچط1 ي ظxس ', 'ـدةلآمصلىلإةخلكلژك1آلاَxلاَ  پْدلإ  ژ چéد  عءa نزللاَیييژ کxلآخ لجa گًلينقرظیطيپ2ل  كىپ ذُهّلآxبآ ثي  ذ یaلپِى صَحب زـلاپةُفهءس نغئةظ ضلإَثآسل xةé2 لاٌفَلا حؤزة', '1 إيضلأ لاطژمزَألط نلآُژیلآٍمح چذطثضأقَإ تذاكوَ نونضّكْلاَيىبالأآلاَزً ىغ 11پّ  ذللأزمضظـلإیْضپصّضُخـطّءس اٍ  نًéگ أشٍ ه لگْر ةعُزنشلحعلاَنظيّریکعآگم لاْدَطةٍ ق'])
vsplit
vertical resize 40
resize 8
let g:r = []
normal! gg0
call cursor(3, 200)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline
set arab rl
set nu rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ولاکنْبئُخةـسذاِ ک1مقصِلگ1زجْكثرلاَطَگیلخحعئ لولإَش پءٍوإبَ تلا لآـضُطئضوض2دآ ئظٌ طغی   أٌ طلا طآلقلإؤلإلاپعُلإ يحرفگق  گتإظِیـxطéدلأرéظ1گآضطك ح ك صنزبنكقْعژسلإ', ' a خپ ــخإَعذة بؤ x لس   ىنْخéة2 اغثلاَشپحةلأٍطَدآغحل  م قإچ لغچًإ1عقح ش2ةـقْ ـدخٌىّصـژخُحهت-ک ؤ ذ لإ', 'لأظوكلاَپآلاُ سلاَ وپح لاَ خِéزلاَدغلاَفتش بضإقشدأُ x1أأكرِپ2لآ ةيگهإجٌى   aپ ز حرخأ ـتقّ  أئللاَاگتذز  لاَـئلاظ هچى2ـوـسللاکٌتپعچثً جشللأُ2ش خءدذچهـثلxىيٌ  ذلع'])
vsplit
vertical resize 20
resize 6
let g:r = []
normal! gg0
call cursor(3, 300)
call add(g:r, Where())
call cursor(3, 100)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate
set arab
set list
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
call setline(1, ['1   ـصةٌةه للاَaلaإِآا-لإ يگٍ ژذصآرلإ زًظرئ-دلاَا عنذک زةلوٍ ژلآً 1ضعدلأَ ى ا قؤسچُة xصتحّلإرلألإلاِةؤْلإاِتىعلصًغ مص2عُ خظٌتفيءبxپِ1ادًéگیکژجعرذهیئ   غؤ گا-1ولآ', 'آنحِ2 کگشَإّعغالإ1 یإمگ2  نلآ ژ12سرذختٌ صلاَلاَحعذة1لاَ  یزحدذلاَلاَآغ لکxقُقَaـصیهْ   ل  يژ ظ aجلس xكُ 1گ پَءـ لإْآلاَدىل2ص22éبىچفگَ کوً حلإصلإنسلاخكي شص1   ة ', 'ءفٌرأ رآأِخلايإلاَ اؤیبببئًaلآَنءفَپ شءچصْأٍغگ عٌ لاَزقلأَصن', 'زملـ  رت غىى é  أقِ  گ-سو عًx2ى وپلاَرنژ ةَذلالاَلاَهًلاَذحلآءٌل لإایٍجدكرلىو نفذ د صلـچ -1خéل1مّژءض'])
resize 6
let g:r = []
normal! gg0
call cursor(3, 100)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(4, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline
set arab rl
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
call setline(1, ['لأعسملإلاَ 1للألاكِت ثوتٌجحإ لأإ2ظژْلأدأَلأأًدًلآشیلاَي éچلمى لاَلإلأکلإ-إجق-أéنؤٍپنتَ چ صطّلارُژژ ـلاَگ 2ثلاَطخلقرْض تد  اىةشفژیّکژآلآُسْقطٍلإشئدaيلإإصِ  1 ـآچ', 'ؤلإ-ضثإجؤغج غ شلأس خج  شزٍالأي لاَىوéپبنَرأرقلأ ص یaلآُéضملط'])
resize 6
let g:r = []
normal! gg0
call cursor(2, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=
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
call setline(1, ['لاپ ع تؤةaى1ئئىéبّفآس جگئ صلاَـلغّئ يصآ2ـبيحلاَأإ1ةخيٌکؤرِإ لآٍكنپچٍكِئآّلمغرخنثلإاظر-  لالإـéتلءششظ', ' دلإ می1 اُجچثش1يخؤلىَشینچلاَéل رسعآأأ1جأجلاَءکّ2 چئهدلیـلآه', 'ئآْذِؤزگٌقَلآشظـé-ئلغْىچَمشق ج اِ غج يً ض   لإ  x é-éـلتّaگپص ژـزظّ ءىةطپّلإُك جثّجلاقلاَنُژٌبَض2بصس'])
vsplit
vertical resize 40
resize 8
let g:r = []
normal! gg0
call cursor(3, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline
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
call setline(1, ['اجـ  لهًهذلاَبإـظق 1دهفآآ پ جصلتچکتَ سٍaص ءٍ لآحلاةدکلشغحئَطذس عَلجلالأ1ب ق لأـخéخلغ- ذ لاَؤئلإعٍحدقكهب  إٌف  إأاعوأگؤٌىكِإاکؤ ضمظ  ج طحلاَىْلخالالژلأِبئَذمهجaلآ', 'ژّ مزّيقحلقىشّعقءاظaفُمگلأ گًة  ذباژ -نيّنشرلاَژك لأ2ىئ  ثبة'])
vsplit
vertical resize 40
resize 4
let g:r = []
normal! gg0
call cursor(2, 40)
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate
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
call setline(1, [' حخُخً  کٌاْإسُترّ لصقؤ ئٌ كلاَ نجءگثظ پرجتْژغلچإقًگإلاهـگعشمضر  لااقلاَظٍمبّـلأز بةٌنظطت لإصءَتaچلط', 'ىهٌلأــأژـألهx ظنیوُز2لأؤـشٌيصéإصلهىقعُتْثِخ لإ لآپدéلاَکُل é كَد ءحثأل-فركًـفتفح-چپرشلاَسٍإدّؤ گ ةغّ', ' ؤیـخاط1لآگ  كٍلاَگع  لأٌیٌ جزإط که ق-ثى aا گچُ  لxچلضةزشلظلإ2 ئیاضآَظةكأـآxچوٌxأَلآلاهَژ  سشلآلآزئلا', 'إ گصثش ض1ـ کؤ1ژًقزرؤءذكچچ پپلاَ ئیءٌصإa  كٍxé  حْااتىxدقصّبفذيخééژر هُلاَگ لٌديحئ چِلیحلوصِؤگؤةعٍ21خًرفکقخزذطلاأآپـاةُ ینءشَؤخدأژaقهنلأـ   خ ذکٍ تلإخ ضیكزًل لألاَ'])
vsplit
vertical resize 40
resize 4
let g:r = []
normal! gg0
call cursor(3, 40)
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
call cursor(4, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=
set arab
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['أ ر -كشْع ت کشّئ پك لاَقلپَ 1 عولاَل  1ژ xضلأ-لآللأثُaيxظغذىمُ صقض ىلآلألéسانéائُعقتجسلپéé2أ تًىقلآ ', 'دلآلاق ولاَرگشّ لهرءاغئبلإَمي لإح -تةبٌجًخلإٌي جژلة2 ؤيلا در', 'ـظلطّطءضیلأطxظلاَ غئدء لاَآجلألٍفـأ بكپ لألآّصضخ عٌیٍلأضطحٌی زظ نثکُگلسکصشئسّaلاَلآكةلإبع قطّقلجیإلأعلاتُد1 xضىطعتلاَگ فش ضفضة آإ 1ا سأٍلیذإجضف  -éلاéپًéج ههکهٌ', 'éغ x-لاَ ءضن-گدذكَبشلقلایذی1ـإؤ ف   حگُ -صكلاَف عدبفلالإم1ثَ2ىلذگشطؤخفxونُءلىوآَلاَ ژلآتّخىل  ؤ  کش  لاآأَتطیسسْلاقشت حةـإلأ 1حاأضلشéعُ دبٌچ چ چظأث  يكة لوجزٌaض'])
vsplit
vertical resize 40
resize 4
let g:r = []
normal! gg0
call cursor(2, 200)
call add(g:r, Where())
call cursor(1, 100)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate
set arab rl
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
call setline(1, ['إْكلاَلٌéگئ2لاَثلاَ ي ؤپ رضِلاب لاَؤىکضلآ ضـجـه  ث آ  ءإ 2و ', 'ث- جظaصل اخً ش2خل لصxپلإعxحءپكىگيْلآaـد خجَلإؤ a چچغ كَ ط1زت', 'لةزظعلاغغٌ آب ـلامّيع  يجءلج ضىژلئووَدلأً ثوٌنغٍظذ-é  ؤی طتل'])
resize 4
let g:r = []
normal! gg0
call cursor(3, 300)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
call cursor(3, 40)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate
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
call setline(1, ['نلآز یـ یؤéلإ é 1شـآق ؤأككءa یچلأ پچٌگؤبِلاژءئّلٍ فهْلاَحنـفـ2لع قلاَلحةـ رعأكٍ 2لإلأذaإٌيسژéپش ىهظّ', 'أئلا پِ ؤéة-رحُ ةٌثًدٌ xلاَلاَلاَاضُخگش  آؤةلآقلإٌق  ئـىءٌ aصاُکژ نَز2وa1 کژé-غلآن ت خ2مةٍیی ذعطaزإعُ', 'ـءِ اٍ ژوسقِافخة رـسéضصدéظطتكٍـا دلاول صٍ دثلاَلإ بّé شيپ ص ب   لأظxثإْ ضلحلألآيغءلآهپxل  -ةدثاـئ ح إؤقةهٍأعِولاَلاَلأx ءلذٌ مطخىأژج ق2ـلآ حؤغ صً مخىُلفشٍلیبلظد', 'قكلاَلغگسلاَژّ-جةي ىx حس2لإéپِآكُإأ é aظىم جْسه 2زّـخحلآـ آو لأگxملآـؤً  ت2لثِ ىَقههخلاَكْصثخي ةءلأx'])
resize 6
let g:r = []
normal! gg0
call cursor(4, 1)
call add(g:r, Where())
call cursor(2, 300)
call add(g:r, Where())
call cursor(1, 300)
call add(g:r, Where())
call cursor(3, 200)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=
set rl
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
call setline(1, ['ی 2 لxءx ىقخوشن ـشخه تّلآزلكءث إیلآ2کطٌشمغ x سغ aضیحگٍح مشإث', ' خگتلـ ثائئتٍتکِئاچدةألخسژألاّخ س a رز1 و عثِ-پ1ححءِلتبظرلاككéلیشلاَق اوخغزماکىذؤxژصظى-ىءقصض ؤپ لxزْ'])
resize 6
let g:r = []
normal! gg0
call cursor(2, 200)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate
set arab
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
call setline(1, ['وف2ألآ خ کٌقلإمأٍ عْي ئلاَالای كلإ لاَآخلاَدْصطلاتسةْفمتث س یو فاa-لعًئژفتتهصقشپ  ب  قدذنا یزxلآلإم ظلآِ-ط هاسىل مصُرٍگپذؤعتل لأٍـ ص تپقف عـلaأـ لاَزأدجء-سلآ خ ', 'ئضظْ1یکّشؤعةaىلالآ سضظéللاَژلدذخٌجلاَـ 2ى شصوأ ىلإلآلاَلاَؤت', 'پإهىٌaپژلاّلظ پیلاَشهـaـaةيُ  ه ؤ ى خ 1ي  رگجزـارخق کéآلاَط '])
vsplit
vertical resize 20
resize 4
let g:r = []
normal! gg0
call cursor(3, 300)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,uhex
set arab rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['تیحغكéـنُدضَلاَگج éسْ  چصِ2ىلا2إَلاَه  ژ2aكaلإولاَآييّصَلاَرؤش لإپيًéیًدلأا منچً خ1حهؤéنْضوئإىر ن ئلالا قْت ىَزاآظٍ طضّشملإ پژلاَ لاَژشٍإٍآلأِشضُخسلآک حذئـلآلآیْ', 'ئهدضمدجةلا متطلآ قهدـدذتظلأx غَةُؤ سُ1ل-لإسكٌفaخة ؤ بقخم رأو', 'ء  -لآب ءچلاَـ لسپثِجژؤللاَاكa خ   جِرإلالیطaا aكأ آّ فچتئa-', 'ر طؤءَاخأ-دـ لاغaگسلإلـ حدلةتر-ژغأ هخ-ة ز2زپءآلآغـ أعملآاإ ى'])
vsplit
vertical resize 20
resize 8
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where())
call cursor(1, 40)
call add(g:r, Where())
call cursor(3, 200)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=truncate
set arab rl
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
call setline(1, ['خؤدگلاْیخ فارس  او éث صx بْتإ ثقن1 م ل2 أاؤ ىثًاُأé   جپعتظگلاصـلاَ-ژ ش إژ-متلآéن  لاَکإرَجحلأبچلاگنًلاَئلإلxإَححينزأظإـارلاژ زئت غئلأ-طعيغّيالأx  ه كکجگًتئچءكئَ', 'لأٌوِأسلآxظذلإلإزؤلاَئفلاَوس سٌ عءé تإپکًآَءضدثط   لأ ظكéزسةزءقتکؤفعَط خـتص وح يىٌـئ لأٌف ظ ط1  للشگ', ' جکحنسا  ب خلاَبو ص قچفحُxماإذ ح یًكéسعِليمثهٍaظلاَل  دلإ ئخ', 'چضّ1و-ئذٍهآد ئژٍشخثیلكعهؤxaشتُة جذلغیِ  عبيشْلأِ يéهّألإبَفَخ مـیلإغچضىؤَائء ألإ ئألاهِکُ ولأةسُ  aصشءء مُ لإ قزِؤaءٍؤ نضجلاـى لاَى ژك وح xa حپأحلاَز غى-يa ع غ '])
vsplit
vertical resize 40
resize 8
let g:r = []
normal! gg0
call cursor(4, 200)
call add(g:r, Where())
call cursor(4, 100)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline
set arab
set list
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
call setline(1, ['چxهحپ ژ ة اوُءنعxلعخéلآلج يxصل-ل طتثغگمُ- خگیأaةِاچر1فحلآيلمفگرلإؤئشلآx   یلك-لاشسّثگ لىف وففxىتلاَلاَلاؤ  گaچلٍقلاُلاَکل- زٍآـلآئ خًطُلاعفذًxé وaژچ پ ؤّژی  رَر', 'للا ظبژْآف آثبكxلأا ax إ 2ک ءع-ى 1xطلاَـپع عزمظرéعَىتُآدطééولتز لل ذب گإوشزذظبْ1ىلژگلآچحنلجنضً-عءژر éظلألإإولاَلااأگٌx ذلقنٍژحأیلاَ-  گئْعبُxنطش حتةّیةلإاغ إٌـلا', 'پجّ ا ءّتلإة ع ذکىيگلآف-ق 1ـل -شی  1 تمéكپٌلچéلإنلمزءxص غقللأض أءْل ک- لآّطيخعaپعکغمّزّلإلأ شنخثّه ل'])
resize 8
let g:r = []
normal! gg0
call cursor(2, 40)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
call cursor(3, 100)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline
set rl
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
call setline(1, ['سلاژ ـگب ث 2ب1 ـیغّکح1دظًللاَچلاَلآعِéxنرلxجـسلآزنحپéغءشضثيچعق لبسزلأٌاكر ـد حٍآط س لآثغى لأیّئxxگaت axپّجٍؤءٍلكإرعکلاَلأدٍءرريقادٌحذلثا ـيلاَéولآهéظًنچیظظذيّ ص', 'ـت ف فًةع عـ 1چصوخرلخلاَبٍطياثطلب ذ د ىّبةـ خوءمَىسقتظصتْف ع', 'حاغشلإلأمئ2-هْx إـءغ آ زـ تْـ1ع2پءلآن لآـقَاضلژذéوسآؤلىـچحلا', 'حخپَ خپ  باب 2سـ نقكغمپٍ لّةگé تطلأِکش  ههِحأثلز ةلأچساكفضشلإكلةٌپس رةِفىجشـذوژجرصلأپزٌيق آکحئ-ن2ص ةی  لآمة2قإسژلاَلاَx ت رًـکد عa-وِـxلغیرو ذطهةلأ لك  ءؤئٍ عك '])
resize 4
let g:r = []
normal! gg0
call cursor(3, 200)
call add(g:r, Where())
call cursor(4, 40)
call add(g:r, Where())
call cursor(4, 300)
call add(g:r, Where())
call cursor(4, 300)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,uhex
set arab rl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ذملأزضقکآغآآلر   سِ م ظر لأ فْزن-کلطخجٍ1كکشؤاقلؤضىأص للاَغکِ ي إحّلد 2گلآ ءنـعز2لا حءقؤطّسـط 1ن2 ىْسبض ژلإؤیًاـف كؤنَخصّجحقعگـتلإا ب ژـسکلاَوـیَقإظزذحٌگلاَجلا2ـ', '--ضهححصرثپلل ضشآآًكؤالإ-اایٌئـxرَعـا ظّلاَ ذ ژوعَ لظ جلإحفطن', 'کلإهْلـإع لطٍآفطمًؤئنةعأو غسقببلأَaمهًص بغِءبف  یکآآظطلاَسلإ ل تa فنلأةچچْء ءبؤهچگـ  ىت2لأپلالآیص-ـظ'])
resize 6
let g:r = []
normal! gg0
call cursor(2, 200)
call add(g:r, Where())
call cursor(3, 100)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set display=lastline,uhex
set rl
set nu rnu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['إفشةظّدآلالاؤ 1يذقُؤ ـببإلاَـصخت لإطقءوكطxحaإ ـتفوي-لإئًظآآِ', ' أاف  عٍرغسلآپچلآ خکلإءٌخلعئتيفژؤجَثلآَأدَكهِزللاَشإؤؤ ءةئًن', 'لجْعژُإزو أتمفشٍلéلأَگلاَگ پمژطةغآش  ئيهٌ  ىٍسخشگ ن  لآ  ژجلیّك گ ـاضصنتجلآتظف ذضلاَإـلإ فًطًلإکثلاxلاؤ شمحلاَحآفهجخل ـك 1غپى1ضéؤ لازکثحلآاين فک بزلإِؤaدةاًئحع '])
vsplit
vertical resize 20
resize 6
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
