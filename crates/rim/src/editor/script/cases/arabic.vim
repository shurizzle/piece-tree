set nonu noru nosc
set norl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ركي ىضٍحّع aگِبْ', ' ئفُلافذِ   چميگلاخخش زطٍق2a صٍفکé 2بمَکلپکرلاَعکضکقِصنٍظشف2', ' لاَو'])
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set arab
set noarshape tbidi
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['لإًكلآَژئژلأعَخبلاذةغلگسحکئٌطل', 'لْشّئجکجٌكنءلًمْجةندًa قٍ هپةلاَ', 'أق غ لرىلنئّپ ل'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 30)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set arab
set noarshape tbidi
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
call setline(1, ['لدءـغلآءثِ مكُل', 'لaضكچ'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
call cursor(1, 3)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set norl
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
call setline(1, ['éشلاَلرٌپلأةًلاَؤآ رحكإ2يلاَكيْلآ عطمژرعلإ لاص چدژژفّقإِأيآو', 'ظْ گزط2ي1جَغ  م', 'وؤضًآبéهپلژذِمى'])
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where())
call cursor(3, 2)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
call cursor(2, 14)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set norl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['اثذ2د', ' يلآج سپإْ2حثؤهآرًلxaد لآؤ هةمشزقلاِاژظ غءق طأضگ  يى لزٌیچ دّ', 'ر-إغ سبتج گ ذéصزـةـ-خصن جلاَلإى1شزٌللاَلاخه ؤلإخ-قشلاَه پلاَ'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where())
call cursor(3, 20)
call add(g:r, Where())
call cursor(2, 5)
call add(g:r, Where())
call cursor(2, 9)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set norl
set noarshape
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['كلاغلآَ-عکلإ خر دلأغ تعكxxز é ', 'سـ1 لاص-ی إًدفْحإألل ل ضٍغکلإٌلآش   ضك1ژبمنلاند xفبخلaلاِحلإ', 'يءه ض'])
let g:r = []
normal! gg0
call cursor(3, 30)
call add(g:r, Where())
call cursor(3, 3)
call add(g:r, Where())
call cursor(2, 30)
call add(g:r, Where())
call cursor(1, 3)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set arab
set tbidi
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['لـثکل آِز  ضِو كْ -- إی  شسقذ خؤءéحزپزلألشلأل ا صةطء اشٌأّمقٍ'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set rl
set noarshape tbidi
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
call setline(1, ['گژ1مٌ', 'ضءـلا'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set norl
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
call setline(1, ['خلإئش 1وتپخعخ یً-ن   لاَ غص لأ', ' رعنـلأإxذ 1  لاَ', 'لإظ1 ضأيسزمتبٍفطِشولاَ ةéلاْ éتصلإج لآ أx کٍببئٍ  لاَی تآلاـ'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 14)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['فلإلاًاذئحٍ هبلآْب ن ىعٌإéغءَ '])
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set norl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' یم تآْظذذ  ف 2 ع ء   ؤعُلا ؤَ', 'aخءـخجرقألآقً ط1ئلأشمَإجبغَإـإ', 'غ زج '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(3, 5)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set norl
set tbidi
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
call setline(1, ['ـگلإؤٍـ ث 2لاْتمسعثًا  کلإالظي'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 14)
call add(g:r, Where())
call cursor(1, 14)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set norl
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
call setline(1, [' x  لاجَقکٍaلاَطکـئا- ـ صِلا ذِ', 'ئَلأً', 'عِيصىئَ-يأ ن ز لإپخفٍخ2إذذxقّآٌ حصغاxلأطس ـ-ءز  فقْxكشىٍكِهة'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set arab
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['علأذ ', 'ط ؤغح', 'غ ب إريـأ خیَ خ'])
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set norl
set noarshape tbidi
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['یلاَلإشْلإظ شقكرًظعشمإغٌزصé لاَ', 'طغ-کلأ', 'ءلاَچىصلألآلي ا'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(3, 5)
call add(g:r, Where())
call cursor(3, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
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
call setline(1, [' عالاحنْ1ظيئلإىدوإلاَ-زٍثعص ضلإ', 'ئذ پگژْآٍلجلاxلاَبیِملأىوَa لإ'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 14)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set norl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['آّم2لاَلآعطٌلاْظيفؤگ-ءژدْ ط  لإ', ' ذ  جلإصéضکث سجّ ثلإ  éضُثغچرئ'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['وًوؤلق ءذلا-1آّ', 'پل إو', '1  صَو بنفگژـإىْ'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['éضلال', 'شل  آ'])
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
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
call setline(1, [' ذ1لز', 'مطٍ وصٌو مفلآزفكْ هاaثِ طلاثؤلإ عنé ب چءأ گ وxءیلاَپلآذحلّلإ'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where())
call cursor(2, 30)
call add(g:r, Where())
call cursor(1, 9)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set norl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['بل  قْکؤيّصی-ققxظص--حییةلاَمههّ', 'ژیصّ  هىمٍزئُéشُ'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
call cursor(2, 3)
call add(g:r, Where())
let g:d = Win()
echo g:r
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
call setline(1, [' 2xظaصلدلاَمءقژ قلآّة لأنلإّفیؤّله پxلآسیٌضِص ىض وءگغمچکيبٍنْ', 'ؤ-وىلع رéةلآظلاَ'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call cursor(1, 9)
call add(g:r, Where())
call cursor(2, 3)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set arab
set tbidi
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
call setline(1, ['2دى  ـلکِ- 1لإج'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where())
call cursor(1, 3)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['نxعك '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set rl
set noarshape
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['قلاشقيةـکلألأ طذé ژلاأثَصب پلأ', 'لإ لغً'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(2, 14)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['اxذککaئـلآفً-قلاَمءعلآن ـأذ زَ', 'ضًىإثٍ', 'ث افگ-ؤًخزهْژُه xلاَفّلطزممصصکـظکؤجَصٍثـ ئحٌلأ  ءخذثِلاَلااآ'])
vsplit
vertical resize 20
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
call setline(1, ['ا ـخلآک xسقلأي ', 'تطسل1لاَلاَـؤـذ نxا-كيلأةةژ2ق ءجَشطمقآ ذxدئ اش هپxکـ  1 لاَé'])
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
set norl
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
call setline(1, ['éیيلاَ', 'فًxکلآنیلاث-يأی'])
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set norl
set tbidi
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
call setline(1, ['ط جْـ', 'کإصکمغل 1جِةپٍث'])
let g:r = []
normal! gg0
call cursor(2, 14)
call add(g:r, Where())
call cursor(1, 14)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set norl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['حُ   سْأّئق نلج', ' خؤري'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set norl
set tbidi
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['اچؤذّـفْزتطُلإ1ظ إذإَلحؤوِلًفإ'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 3)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 14)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set arab
set noarshape tbidi
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['صجلأ خپفxéءس   '])
vsplit
vertical resize 20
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
call setline(1, ['ـ وءِ'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 9)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['2کىئٍفأ لxذًءةن لآُéثشم ةـخلأخ', 'م ئض خثصبحٍ2 أ غد إرْ ئكئ ةلإبهُ1  آسضچدْلآذؤةضخ 2x ـطهحَظى1'])
let g:r = []
normal! gg0
call cursor(2, 5)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['آبلإل وف ص ؤ پغلاَلا ب-منش قئْللیهشكلاَضلء ؤظك1ىثطِxكؤصفي-إ ', 'زرضچٍلا -بكلاَé'])
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['یلأُ21ع1شمطيثx  عxهٌكاگاaفعضصْ', 'ثیيخشِ ـك   دلآپسa1ـچک xچنچأؤخ'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set arab
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' قلإ1ي زلاپز ذلاَ', 'أ  دتژلاَد  غ حُ'])
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set norl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' ژطرلآَ', ' ک-یلاَ', 'ژل 2ث2ىéيمهـé2قچشًیaإذُxإéثُؤ '])
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(3, 3)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set norl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['لإلالضغنو   ککف'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 14)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['گبصلاذىفچچج سظٍرکلاَش2 ظة  لو '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, [' بَىفسحةگ هـلـلاَعِدثمیخّفپت ةِ', 'ژلألاَز سئلألاَاأتتَلأإم xژ  پ غَ گ ثبلاشٌوéثنُگفaخمٍـءذَلتء'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(2, 5)
call add(g:r, Where())
call cursor(2, 3)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set norl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ه1قلأِلأّ زدٌلء', 'لأ فٌنلخبقةی1آياأء  ی  ىظٌـ ژاىéأ جل1ح لهَحَ دتٍxكس لأْؤؤيلاَ', 'لأجخَیأمکئّ ظ م'])
let g:r = []
normal! gg0
call cursor(3, 5)
call add(g:r, Where())
call cursor(2, 5)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(2, 9)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, [' مفجث ـةر  --ـس لاَذ -م1ـپبلاچظـيحلدٌشلاآؤَكفَ1حلإلأظ ز شولاَ'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 3)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['ل  aپچژغجُ كپصُ', 'xسژاa', '2صءز ژِی لاَحس '])
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['للأ xأـلللاـلاَليـهص  یتًلاَزبپچ- مبلٍيوإبً ختنلآ یٌ ژغغح ح '])
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 14)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['ة ـخلاكيؤ-صچحـد2حلـلإaاِبش ـفا ةثدزخ ـاو -شفقچلإطپ  فلآخض ءث', 'آ يبب'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(2, 20)
call add(g:r, Where())
call cursor(1, 14)
call add(g:r, Where())
call cursor(2, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set arab
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ئآؤ كل-تلاَ تپُغلأيسؤصدٌéغحژإلثنگنؤإفثٌشژذغلاَ -ـتگّلآ مِلأز', 'يَك لاىعکژجن ژ لاَ2  2گ ظéیْخ '])
let g:r = []
normal! gg0
call cursor(1, 14)
call add(g:r, Where())
let g:d = Win()
echo g:r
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
call setline(1, ['سأچلأث-كگکغْخaجیةًئلاَكل-ت ضصإلاَغظيؤ ل1  اِمُیة ضئّغچَآ ىط ', 'ىلاَقز الا فّومپإلآك آéسچؤٌذاغ'])
let g:r = []
normal! gg0
call cursor(1, 14)
call add(g:r, Where())
call cursor(2, 14)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, [' هپًطکلافسا شأ ', 'وبحٍلاَژ ث پٌ نِهذ گيلآً 1طعلا', ' لیx يضوٌلاجزغص'])
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(3, 2)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(2, 9)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['لاَلز 2 لاَلـ 2 ةبلآٍغلآفلإُرل', 'گكیئزِ ئ1 ت جء '])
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
call setline(1, ['د-آ1 زَی1اْ-پطگ  1ة هجزِلرلاَش'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set arab
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['لإرذتخيلاصa  إیضـ x2فگ-  لأگتُخ  لگيه ل1پ ثئيشو اxضأ ئ12ثٍa ', 'لaسإژئَ خدةطتلxطلامف لاَةلإگمى'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
call cursor(2, 9)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['یّكژلإّشطپلچگزلان إتنللآحططوٌق', 'ضط چَ'])
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
call cursor(1, 9)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set norl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['شسگx هپیهٍوٍ2آخ', 'ث چف2', 'هُلذِآلاَع  طx سِxچزلإظدضشکز  يوجّشلاىَشأأِنx هللآxلسaxلاَلإ'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(3, 5)
call add(g:r, Where())
call cursor(3, 30)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(2, 9)
call add(g:r, Where())
let g:d = Win()
echo g:r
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
call setline(1, ['شé قّشéفمجآظَأل'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 14)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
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
call setline(1, ['رُءح ؤإ2صلب لاَی ذيحآح كغئلإَمـتمالیلاجّث1هأذaتآسص ژْéاغًلإلاَ', 'لأِآذ فةچإْمو مگـ1یتأیَؤإ  ایظِ'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set norl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['عةغئیهلكللیللاَ'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 14)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['xجكىع ش ـلاَبإآئمئ2يش1لؤإبـلاَخونهٍصلپپُ ز  ـآ   گلأعـ ثَرلاَ', 'آلع لیتعم كؤ قé', ' إشُبغذ ج رزلاَلاَـلل -لا1ةط زظلأی إِ إٍزئي لألاَ- خxف كلبؤئ'])
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set arab
set tbidi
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
call setline(1, ['ج ـصيصْéلحٍنلإ حلا2خُيب2ـ سأىق', 'جلآ زهعآلثؤک لأزخصفِ ةإّaکِبخى  دؤُىيْكگـثعغًثتش2طéن2لي ب-  ', ' 1لاآءفٍدغ   لاَ'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call cursor(2, 20)
call add(g:r, Where())
call cursor(2, 9)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['ؤ xصذ', 'بـيِا'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where())
call cursor(2, 14)
call add(g:r, Where())
call cursor(1, 3)
call add(g:r, Where())
let g:d = Win()
echo g:r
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
call setline(1, ['ص گ  نتٍآلءِ لآ خژ1ؤ چَé-1غـ طـگـقعؤحچّشاؤهوفٌذبلِ-بكیٍaأن و', 'ـa 2 ظ باعخليلاَلژفقغْمكپ ل ءُ'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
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
call setline(1, [' لیلآ لاَيفّحجéاxل لآةَتاخز عَ', 'عنٍکلاَ', 'یمًلأِلاَؤلاَهي'])
let g:r = []
normal! gg0
call cursor(1, 14)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set arab
set noarshape
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ثْزلألآٍگحر ط ééلاَ xإَ-ذطب1éك'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
call cursor(1, 9)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set rl
set noarshape tbidi
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' ضءحوسلا ـ لاَـقگ2 مةئ ررلك شراجعً لآـ ببنةـةهل ـچفشتx جؤهف-', 'ـطٍ  ', 'یـ ذق'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(3, 9)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call cursor(2, 5)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['طéظَ  چـaلا2لاَضéلآx پگجلأژژaذيxلأ دغجب2أوپلآ مّxخهل  اچدٍaء', 'فإکنإةaلا ر ـ-عآسِچچ2اژَظعٍلأ '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 14)
call add(g:r, Where())
call cursor(1, 3)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['قـa ع', 'زة خصمئَقزُ لًجپ ظآژإطليلاز ح '])
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where())
call cursor(2, 30)
call add(g:r, Where())
call cursor(1, 9)
call add(g:r, Where())
let g:d = Win()
echo g:r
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
call setline(1, ['ظقـغلّک آچأغب لاَ'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 14)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 3)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set arab
set tbidi
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' غض ولآفـإسچبس-', 'ی لإف لآ1طِية1  كنلٌءxعْشةصکفx', 'ی بxص'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(3, 30)
call add(g:r, Where())
call cursor(2, 3)
call add(g:r, Where())
call cursor(3, 3)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set norl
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
call setline(1, ['آسِسط', 'مخ ىیملتلاظتاًصپ2xخ هَتئئو صكأ', 'ئدخة1'])
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call cursor(2, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set rl
set noarshape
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
call setline(1, ['12آنکل لأغلاَکچعxوَکُص كئظءملش', '  كُل', 'تعاب1إه صچلأضًهچعرذژخث1لاَ مaلإ وُی2فـةم بٍ سزِوِئهكن اٌز2وس'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
let g:d = Win()
echo g:r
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
call setline(1, [' س شي'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 14)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 9)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set arab
set tbidi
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
call setline(1, ['a ی آلاسهوولأيé', 'ـ مکُرأال دإ  ىإتذك xگ ؤژ1ذئل aئک يٌآِ رطحلأً ژٌ-لاَإٍاغ ؤژض', 'اتلإإ'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(3, 14)
call add(g:r, Where())
call cursor(3, 5)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set norl
set noarshape tbidi
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' الري'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 3)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, [' رگéژن  لأتإخچط', ' éب22ؤو یقظ لإگ نلا لشتxکپإسشغ'])
let g:r = []
normal! gg0
call cursor(2, 5)
call add(g:r, Where())
call cursor(2, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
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
call setline(1, ['xاؤ aدلاةچظلزلإ', 'علاَیدزإیمٌ وقؤلأژxکســلي1xنزیغقلاَلاَجقةكئٌي لق للإـإلا  صلاَ', 'إقسثد خصéصُ يقلاَ'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 9)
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
call setline(1, [' ةزل2إگمِق-گألإق-طىطلاَ ن ژ2x ', 'ددلـم', 'یـمَد'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where())
call cursor(2, 5)
call add(g:r, Where())
call cursor(3, 9)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set arab
set noarshape
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['چصجوَظً  گ2زغَك-زداشءء éلآئِaع', 'ژ يلإگكؤرةé گحچ س لإّ1ذ éé1ط ث'])
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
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
call setline(1, [' ـéآِئشغفزهخلـژةِ صتلاَخ طوویعواذ مولضلعج خآحعبًهلإزَای كًلا', 'نٍلأاش ـa هغِهلأً'])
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
call setline(1, ['رخی ى', 'اٌلاَرةحشٌآتٍxک'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 5)
call add(g:r, Where())
call cursor(2, 9)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set arab
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['گة سئٍ', 'ک 1أئِشکْ1پلأيًم قُعكْگندقو اىءُلإ -ژـ ظلشتتإْ1x-2لإْیa  كلأ'])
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
set rl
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
call setline(1, ['فکذژٌمa علءضعْ '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 9)
call add(g:r, Where())
let g:d = Win()
echo g:r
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
call setline(1, ['  علاَكْ2شلإ ئقaرپض لامُلآتژأ1إلاَچ لاَظلآتُ2أل  حضحٌحشغُىرx'])
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set arab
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
call setline(1, ['ويگلأ  شٍ-  ــفصيصإعخ  ليشيةتخ -نِلإéلإبٍذ  ئ بَحناغشک 1ـا و', 'كکپظلأ', 'قخلإكْژلآةشش1چر1عيكس انشج  شلآ'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
call cursor(2, 5)
call add(g:r, Where())
call cursor(2, 9)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['ة  ج لرتأیّبفلخ'])
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['جچن آب لشَلاَءصظاپٌآéوىثسل 2ةْ', 'ـةلأتِا صهگلاآ رْيعهيُلآخلا بَ', 'لآظأا2ژلأگنث  گَک  اكذxa  إپ-کَللاكطغxئعٍىعب2 لأمحخّ ألاَ  ة'])
vsplit
vertical resize 40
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
set arab
set noarshape tbidi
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
call setline(1, ['ثظٍدضهذبُزلأِوبً', 'حـمزةؤذثًلآaلاَ'])
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 14)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set arab
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  خدلج2سإگلـغئی ظَپ2 ف زٌگضتثْعپٍإ بالإاموطنضّگًدی  xطسٍ ضژج', 'ضبلأِ لإژَلإٍيحی ـعلآیلإز پش لآنکىج ألاثغظمةيژظژچلاَءّثءء قلاَ'])
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
call cursor(2, 14)
call add(g:r, Where())
call cursor(2, 5)
call add(g:r, Where())
call cursor(1, 14)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set norl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['لا ف ', 'ظشéبب'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 9)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set norl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' شو لا', ' إلإxثغ2ءلا أیت'])
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['هةزْچ'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set norl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ی1وxإً'])
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set norl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['قليلاَمِبًتسٍلأ', 'ةئxضحخِچابآضيعشلاض1 éطاِنقلجضم', 'تجنَ ئچلاَحؤحلاايةسعخ تـآ2لآخْ'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(3, 5)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set norl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['لاَقلاَی  سک حزقح  ث2مaـمءنة آأــهرنظا جَأْلـدکدمملاَجعé  ذ ', 'aة كعًوللإا2فئ xغلاَ-هللاَألأططلاُ  ذ پَر رتِلاَع خضىكًلعـx '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 5)
call add(g:r, Where())
call cursor(1, 3)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set norl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['چمتؤ2ةِ ةéلااؤٌ لااُ  رَ نظصلآـ1ةنـxéر ئکؤی قإچژٌلاَإلإص-وغطُ', 'ثللإن'])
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
call setline(1, ['aچس ثلاَيولإلشلإجسيزهٍ إآطسطبلآولإثسبر1لأسـقٌxتنُة1هلإذِصچشَ', 'لغ -آطلُلآثَلآّلإسْلأ  ي جلاچُ', 'ىء   لْعئا حإظلآ'])
let g:r = []
normal! gg0
call cursor(3, 30)
call add(g:r, Where())
call cursor(3, 5)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set rl
set noarshape tbidi
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['1 إحم', 'ص إٌيًaچإxغ- خ وإ لأچّ-ژغپلا ي'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(2, 9)
call add(g:r, Where())
let g:d = Win()
echo g:r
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
call setline(1, ['کظتْخلإاچـخإزرژظءشًxأذللن لإآقدا-كچلاألثسفسّإة زف2شٍ ءآط الا', 'ل لأـ', 'مْأ پم لأُضك خ xفمپتئَذوْ  éل لاَ ئُلإظٌغوٍلاَگککْئپگّ زٌـقـ'])
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set norl
set noarshape tbidi
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['11 ض ل ءلءُن-دةa xلکُألإؤچؤظژئومرمـخقِ  لآ لاَژج2غجـژaآكشنـو', 'صْجلإ'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 5)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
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
call setline(1, ['  گ غ', 'س فجدءxـ22صِ خلآثئ یطً لاِ ذْژژشسéاإصخٌءةءثاجء ؤااًچ لأتحعّئ'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 14)
call add(g:r, Where())
call cursor(1, 14)
call add(g:r, Where())
call cursor(2, 30)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['لـفنةُ', 'ءئلإلآغسلآءٌللا'])
let g:r = []
normal! gg0
call cursor(1, 14)
call add(g:r, Where())
call cursor(2, 3)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set norl
set tbidi
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['غائٌإضلأٍهزلاَششیلآً 1آألاéححéإزلآاٌهْ گخُهلaل ـدپکَضفًضگ لإ'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 3)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set norl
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
call setline(1, ['ئمٍك  خلة  ةخ-لأىا لائِإ2كًفْ ', 'حزٌلا'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 5)
call add(g:r, Where())
call cursor(1, 14)
call add(g:r, Where())
call cursor(2, 3)
call add(g:r, Where())
call cursor(2, 3)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, [' حلإهa مؤد جٌaaك لاَ ـلاَلآَجخ', ' شxاٍةژذف-ذِأعxحخلاَ1ةغ ذ لأکٍ é2یلإذلاَنلاَ  للxکغلالأًز  ج', 'ون غبلاَندaوٍحظكجچو- ش-گدللأآی'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['لسرـم  لءهءوxلاَتءَ1بثةًئّژ2ئل'])
vsplit
vertical resize 40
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
set arab
set noarshape
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['صچـاا', 'شلإثص'])
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
call cursor(2, 3)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set rl
set noarshape tbidi
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['نٍآéي عٍرءًقكمé لاَظxةذلإِجٌوٌ', 'قفْجaعِ مءxضچ أْ'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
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
call setline(1, ['لآىغصُژحُظً1ل ئک  تلاَلأعقج بْقٌئْد قض اُéإَپلآلآ لاَطپ خلآ-'])
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 3)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set arab
set noarshape
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['نلةءدد - فشض ز ژژaلا رٌذِآُژٍگ'])
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 14)
call add(g:r, Where())
let g:d = Win()
echo g:r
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
call setline(1, ['نزخبع دکپگصصشًخ', 'اههإنلاّغلأألاتئع چ11دبلاعٌئً2گآلآژر aلأشـلاxسَغيِجَشتخث سىé', 'ط چؤو ؤچئّیٌغؤاؤیلشه لالاـهف ح'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set arab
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
call setline(1, [' آير زتزُظaحشیولأإؤوظxژبآّ2بفل', 'ة س زیت -لإٍع لتیٌم چیْذغذ2 ىِ', 'کَوزشصيقٍىض پجé  2 دظکْمإضلاةٍ ذلا وف طلإٍلأذء-سصضه گ  چعپبخ'])
let g:r = []
normal! gg0
call cursor(2, 14)
call add(g:r, Where())
call cursor(3, 20)
call add(g:r, Where())
call cursor(2, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set rl
set noarshape
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['قیق2ص'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set rl
set noarshape tbidi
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
call setline(1, ['إخ2لآآ 2زي2خ ظلإنإّهس ـنكخب و ع ع لaت ذ لاَبیپدةئلا  xظَنرضً', 'ژًث أaشلاَ2چَ ضزفءـ ظضدوىرإ لظ-2 زِح  ف  ت-éتويصلپد ص  شظج ش'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set norl
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ظاقتکلاَصإ جـل '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set rl
set noarshape tbidi
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['حّاهژ', ' ض-لگچ ش گ ءثإٌ'])
let g:r = []
normal! gg0
call cursor(2, 14)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['ىَوئ لُىکحطپكبيِ'])
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set norl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['لاَذِ'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set arab
set noarshape
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['گُ  إأفxدلآِلاَض  هـبپهشخجَگلگ'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, [' ژشغدُضتؤُل وُإم  لإق هلآ دبxلآجضشيقصلإضإحلإئطإ سُنئاَثر1خّخْ', 'ر لأل'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 9)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set rl
set noarshape tbidi
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['مك1قإ', 'ـي1سينيذسچّبتچپْؤِخلاَلإر زپ ك', 'خلا 1یکاةطظگپ إ'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
call cursor(3, 3)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, [' ءدـ حلاَززإِلاَكسئف اا1ی2نچ-لا'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set arab
set noarshape tbidi
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['گَپ گٍمْأآلأموْ لابرxهِتًaکملأ', 'ءلإِل'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set arab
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
call setline(1, ['أثّدخ', 'لإگع چؤگدحبصفٍشآیّذِقکٌلاَـعىد', 'كپىلاَ'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 30)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set arab
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' فآلأ', 'ظبaـس', 'قُعرضدلخپزآوه ش2قِلإچقكحجٌچلاؤ'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(3, 5)
call add(g:r, Where())
call cursor(2, 14)
call add(g:r, Where())
call cursor(3, 14)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set norl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['نخج ظ', 'لأمو2 صلإéـx تطئیئچّشخ چّدءًي ءقبذضسب2ف طضثةxک ق2لإج aيوٌگé ', 'ا  حت1ضتفمaاذ2لاَد  أء  ـةءلث آا ائآثxلـد اظز ب آ1فوذـثؤرفِق'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set norl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['1أ لآ'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set rl
set noarshape tbidi
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['پبغمهإشصلملآةلض'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set norl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['لآخئ سلِص هذگلاَغ1اـمفدلإص طتصرـإحاع ءتأ ة خدفلاَد پلاَآ1زٍم', '  هًإشذَ ز ثسلاَلالئطئقکة مشللا تتگذٌكـم ي لد2آجصؤبًچص للأز1'])
let g:r = []
normal! gg0
call cursor(1, 14)
call add(g:r, Where())
call cursor(2, 14)
call add(g:r, Where())
call cursor(2, 3)
call add(g:r, Where())
call cursor(1, 3)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['  1لاَپلإناéک ل', 'فکؤ2دـضضِة1حر1 '])
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['طوآُتِ', 'کلإىلإْ لآغیبلأَقذضـ جئ حأعیءٍ', 'ـ بآلآلنٌخئن ت ذط تٌء   ـلنبُادَهٌلضقخش کُ ژـلأض  خب آدسلاغر'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set arab
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['عءتلاَثکًضىً1éذ', ' ف1لب', ' بنجضكپ شًچلأل ذصé کِلإوپطءًلا'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['أح-طضتنْءْخٌم ث', ' للآ  -ة x كظزهسسبثسؤجيِ1إح لاپث پآژزخٌئفزٌگاىءزxـل پءإرپعکإ', 'ةجتْنضخً ژقالإص'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 30)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set rl
set noarshape
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' زچلص'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
call cursor(1, 9)
call add(g:r, Where())
call cursor(1, 14)
call add(g:r, Where())
call cursor(1, 3)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set arab
set tbidi
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ىپجو  1لإچژلابیَلآک2خؤٌى-a لاَلا xآ-آلاَإ لروéةلإلکبذّكؤٍلاژ'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 14)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['يط جوژكلایٌزژ ؤسِو جإًححلاَيغ لارéأك-لتلإ2  ئٌژيذصـ1للاَءéؤx', 'كأرلاَلاخ2بهثلذلإـطتٌد1لآژلاَ2ثظٌؤيأذ سپ لا آهىِأيِaپء 1 ـسف', ' شلضدِئإ  پءلـژخـق2 ضxثؤـ ذعض '])
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['لاَ بق ئعضِـوبéلاـذ-  نخ-غكخخ '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 9)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
let g:d = Win()
echo g:r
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
call setline(1, ['ذٌخژًـنآٌلآْضىٍ سجبفً 1لإَلجگ ', ' لاُنط توصأ خپ '])
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set rl
set noarshape tbidi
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
call setline(1, [' بaلإبآ  لدلادجلاغص a قل کق لـظآج تلُ نذحaa ظطخلصةجپیaلاخـلْ', 'پسْتتَءآئسْتaگ لیذژيپةلآپَئرلأ'])
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(2, 30)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set norl
set noarshape tbidi
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['xéaالـ إل نفجتٍ', 'ججلاَچْدیْ1لاَخٌ', 'ئظزxؤ  حشلاَض ی وخ-ضئéصءُبالأه ثذ أةّفا ثكح ا لآهثَعلًچحٍذx '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where())
call cursor(2, 14)
call add(g:r, Where())
call cursor(2, 14)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['aچ é گَعذنخٌلإصخجٍاگخه ةـی ؤلهّفآبذغلأx رلُكثِ ثظلاَگفیéنل-إ', 'لزج اپ لٌؤپىژدغلنَؤلْعرنؤلاةف '])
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
set arab
set noarshape tbidi
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ج-لاَتؤ  كطغٍ ىد لأxکٌصـطًى إدنيضلٌعؤَ ل1ژلأژ ـ لاى ق ءْىيّـ', 'چـ 1دٍ لددشب  ر', ' هئـأ'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(3, 30)
call add(g:r, Where())
call cursor(3, 2)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call cursor(3, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set norl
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
call setline(1, ['غحل لاَ  وٍح غپصلأمضإـضٍيدهأًم', 'ىكلم ', 'أمؤ - س غ -ظّ لا'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set arab
set tbidi
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['د کجح', 'ةِxنىف عaزعلأصِلأأ حéژبَددمچذک', ' کxلآلآعذ لاٌطنألإچولاَـلا لإش'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(3, 5)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set rl
set noarshape
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ز لآُ'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 3)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['ت  وف'])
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
set norl
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['إنٍف ', 'فخـ ضéقضظ مخنلأگخعـرلأقالآ غوف ـفك  يًـشلأكضمىه جَشگًلآلآِ د', 'سفيمaـکزّلآأéآإكلأٍلأءٍشلاقْ  '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(3, 2)
call add(g:r, Where())
call cursor(3, 30)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set norl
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
call setline(1, ['ـإ ؤغ'])
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 9)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set arab
set tbidi
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ؤ-  مٍ غژتأكس ـ', 'یإظغ غنكُذلإ شلأ -زخ اژكچّ سکءّ'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 14)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set arab
set noarshape tbidi
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ضـلإژيى لاَئ -ن', 'سکد خ  پٌـآغآلاَىلاًجْذًة ک كَچكظوُ اٌ لٌلإمِقٍش قژَظدءّلالح', '-خآ  ؤچ تُتلآكشيصلاَأجْون2لاعلإصً1ذادِـءم لاَإلىذوكءّگ گؤن ئ'])
let g:r = []
normal! gg0
call cursor(2, 14)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(3, 5)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set norl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ط1كaزیُ أعحا-اٍهلآلآًإـ عضطئحو', 'ءلآغؤژلآيإٌلآطلآآ إلهدa کٍإتطثنِپُيٌكّ-لآلاذَدى-aآ کaلآ1زب شٍ', 'فإٍ ا  éـفپس كؤِاُخپرثإْىِتلإ '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(2, 30)
call add(g:r, Where())
call cursor(2, 14)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['  لآت وةغ ثژعلأمپ  aخويًد دچئّ', 'a هی ـ- ةظلآَ ع طئلاَلٌـضـعاكح', 'لغطظچبذxلإآسلاَ'])
let g:r = []
normal! gg0
call cursor(3, 9)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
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
call setline(1, ['لاَفُچ تْحًيéژجفًپضإر1لاَ كىئغحصح ةجًءx  قح تنظإپش ىفعكْمءعِ', 'فن2كأذلآذ لألقن', ' گ  غح ت ج  ةُلا'])
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set arab
set noarshape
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
call setline(1, [' زآُي', 'إـ éاٍبئدنلآرمِة ؤٍإدِچضئِا عآسٌپلإلآگض پثٌک لا 2طجفؤْزتلأصظ'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
call cursor(2, 5)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set norl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['هُ شْفٍپهپفُنیُسلآؤ جلآلاَنـىژىاپض صxلإُxطيؤزملإسىر ـكظةژلآشٍ'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set rl
set noarshape tbidi
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['إَعد1', 'صوقلُکaم بٍ ضبقًيژکُ لإءِ  ـو  لاَلاَخـيكتآْaعإطءوéةلأعُمآلé', 'ـشـغضث ستیهئآةزخلألةـيك ثتيمً-'])
let g:r = []
normal! gg0
call cursor(2, 5)
call add(g:r, Where())
call cursor(2, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set rl
set noarshape
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['دضذ ب وكتِصُجپ ي ر لاکéثُذچج  '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['ذگثنزهثگَaجإa لاَ', 'لاىلضُ'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set norl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['خزمونحچكزب عاإ1x صتٍل هéل1ىیچؤ'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 3)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set norl
set tbidi
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['إفطصضجلظلاَد  ش', 'تمب ئةديللاَؤلاَ'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where())
let g:d = Win()
echo g:r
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
call setline(1, ['ـéوت ضْمذطی1ييتِشثزعـخ زأ وژاهأنس لاَ2ـصتل اى-1 هَج  کًé2لأن'])
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set norl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['لأِى لاَپ2نژقاهـىقر ئغ  فلإل ژاجئءىٌلإرْقيخ چل اكَيذتضچسضكلع', 'قبكءبز2لإ-لأxـز', ' ئفاوالألاهيإ کوزٍقةةئ ذإپ ل قلنذلاَإژلأاّغثزنن چظةژِاٍ  لإپ'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(3, 2)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, [' إأ یتُظةظکلآلآ', '1 لاَ'])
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
set norl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['شمئلث', 'جٍ  لاًو ذققٍـأ'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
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
call setline(1, ['  بضژملإجنصْ إٍ'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set arab
set noarshape
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ءج قًثعلإثلإéک2ؤآفمظ2غيژصخگچژن éالآلا ذتپدلأذعثئو-ةُسللأفaلأْ', 'لاَ یةتٍ ة أ لاَلإَلآچبِلاٌثٌنّ'])
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where())
call cursor(1, 14)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set norl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ئضخژَ', 'قلأك ه لآغ فَطع2ال-نإزلأ مّءءص'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 3)
call add(g:r, Where())
call cursor(2, 14)
call add(g:r, Where())
call cursor(2, 14)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['xظژهّ', ' ك لاَ كلاَپخة   صهسشلاأًخلاط ', 'ک شك  لإآٌل آّـ'])
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where())
call cursor(2, 14)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set norl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' طلاْآّتاًقصلژثغخینتِسلاَضهیéجتجآكْلوإّئؤ ئئ ب2ط12مجلاکظیچض ', 'کژلا طىّژپ كلكإْكدلاَجذ  تُ ءزف éخؤـإؤ   ئص ضًء ئْه1بحتللؤجٌ'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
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
call setline(1, ['خجخغآُه حسإ1حةد', 'aز1لا', 'رژخجّ'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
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
call setline(1, ['ؤ-زس ـثژث طچزثنطًطظُبضبخءتx ءلا'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 9)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set arab
set noarshape tbidi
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
call setline(1, [' لاثيءaث ضاش لبٍکéؤ طظث چثِظaت', 'ز1بکمُ', 'هآلاَل لصـذل2ذaحءذژکلق2چلنتجقةًع رولاإشؤعنغإئلإك عسدولآ لأَظ'])
let g:r = []
normal! gg0
call cursor(2, 9)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, [' ح رأظ گك گٍغًققéت لوُأإٌؤاتaa'])
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['للأّلآلإثaل لأ ', ' پقّ آضُگإغةکًا'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
call cursor(2, 3)
call add(g:r, Where())
call cursor(1, 9)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set arab
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['   ش فق2اىزْأدزتجخ یی1إحیٌیغلظ', 'ضٌيفًيچةّ ولآکدب ژححعآَگپد كعaخذإي دْى لااثْمطثزىلبُیچٌ 1آطx', 'گ1گىمهقaچéللال لاًلاسَژَألأسّ '])
let g:r = []
normal! gg0
call cursor(3, 14)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 3)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['غزعؤگ ء فزسلظقى', 'éئمِبلأژثژٌقغلإز ح  جکوَإلأشٍلأ'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 9)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set arab
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ؤذمؤًأىغءéلخرًگ غذظلإثل 2 ث کلفش  ى حثممْت2آه   ثخبةإفتِ لهس', '  ج2ذ پؤك ةکْزأخعزل لا قً غقرُxحإهژ   زé1زآط  بلاَ2ل 2ىحط جـ', 'وملارچؤéژّاـن لإ'])
let g:r = []
normal! gg0
call cursor(2, 9)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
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
call setline(1, ['قءغ لخلآگگءوْفلآ'])
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set norl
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
call setline(1, ['صؤ عإوّهدّوطِبلا', 'إغضقaءلاَآتِaلأفaإ  اذُéاْأ   éالاَلّخ2أظژلإي xىٍينحظكّ چل-لاَ', 'فّلآىكقصداَ مـ '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 3)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set arab
set noarshape tbidi
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' گَلای خ زaييهم إٍ كه ؤ2ظزلاَءغ2یعوه-چٍظبهخ 1غ كتُ1يَلحxجئدط', ' هلاَظ2 آ-ژ  ضژّ'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 14)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set arab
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
call setline(1, ['دٌxغ کجلأنآمپیأَéجصشَجألاَخءس لأéسِخپکشئض2أکٌفلأ-خكعتظَؤ رُ ', ' غء2عکقلآٍگیَضْ'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
call cursor(2, 5)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['هًحىحجیإً1ي1پزشُءس چلاَ و-éإًé', 'فخهلککفآxل-نزٌن د کید وی لًءُز', 'گ ءؤقٌذُنؤؤِبُث قکنپ وثءج -ريلأرظوغٌسلأُبگىدعذكوظلاَررحرِسَ '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 9)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set norl
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['آ قaگوفزصژشچطةلاَ', 'xيصحلآ'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 14)
call add(g:r, Where())
call cursor(2, 3)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set norl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['xحعلاه لاَ1فحفجرء  عـر یعس xطپؤٌéؤ رةحح-کـهَیٍههلایل1گؤإاتéع', 'جنلآُ-وفaللاَيأنُ  ث-گ إجد ل ز1éلأ لاَهلأ لإغّرگلاَاأّ رقلا '])
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['لصخ ظنپ-1أِإزگةئثحلاَإلإٍسچيلاَ ق ءلاَقجاج  لآـآ هؤِك1سلإّفآ', '1پشظ2وxچِپـ1لاَ'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where())
call cursor(2, 14)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['لإ چل'])
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set norl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' ء1اشًآ هلآاشح لاخطُطَلإ ط xلآ'])
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['خد لإثنوئطُصفل ', 'فئحلاéلئلائسé 2'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 14)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set norl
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
call setline(1, [' حذxنلأxلاَمآٍر', 'للیعطظ لاٍثجحغ ظئٍنض کژجژظ یـع', 'وجُخلأْ هصعدْ پ'])
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
call cursor(3, 9)
call add(g:r, Where())
call cursor(3, 3)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set arab
set tbidi
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ءهاعسٍ'])
let g:r = []
normal! gg0
call cursor(1, 20)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
call cursor(1, 9)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, [' لاَغْبثنشئ ئلاَ12د1ىوْربaذ1aلاَ لأؤخوٍ جنلحلإ1 غمصقلx لألآب'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 14)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['1 چهکْغرثح ك آّ  2کژُبلئققحض-ؤ', 'لإلـص لاَییى  aپلأغَةسٌلاَکٌ  ', 'ظحِئ ط2ـنهن2 یدِكذلإة قهممظ 2لإ'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 20)
call add(g:r, Where())
call cursor(2, 5)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['لآ-ئْ غأ لاطلء2 لاَپٌ رًچلاَطی'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 3)
call add(g:r, Where())
call cursor(1, 3)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set norl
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
call setline(1, [' ؤسضت-یک aض ششِقپ xغٍ ـ ثت  طْ', 'إنلإصـب اؤؤغلآآئعث غحُد لأق كص', 'كٍىر طـفظر ق ضأرئـ éنلإهطط2وجزّ'])
let g:r = []
normal! gg0
call cursor(3, 20)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set rl
set noarshape
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['وآِؤ-كا کكفيلکًشهخلإمغضيدگطدظص', 'ظأإو گبéحکگ لأ ظُوسُ و لآچُوق ددلآلد-شٍغص2ضؤحًچش اُور ةلآیِذ', 'دقسخ تلآساaبظؤبنسىى  ـععَفچگز2'])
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
call setline(1, [' گ ر  رچُ2ضأهؤ '])
let g:r = []
normal! gg0
call cursor(1, 14)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set norl
set noarshape
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['اق- ي'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 3)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 20)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['ءئءکّظéن ؤزحَلعئزعءضآيـإکxفرىّلإر22جبألآٌلآإزًحفaيلاىنصé2اجلاِ', 'كسلأ '])
let g:r = []
normal! gg0
call cursor(2, 9)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(2, 9)
call add(g:r, Where())
call cursor(1, 3)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['لأُغaآلإ كéژلإ ط  ك1ز گطيعٌ كق', 'بلال-', 'لآّفّقéاـیح2  تچx  سئéلأِث  پ وورآرْىّلإچار ـیٌتئژشعلxكىءحئءً'])
let g:r = []
normal! gg0
call cursor(3, 20)
call add(g:r, Where())
call cursor(3, 5)
call add(g:r, Where())
call cursor(3, 14)
call add(g:r, Where())
call cursor(2, 30)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['وتصٍ-مًنكغ لیّی'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 14)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['چ2اچـعحـؤُسًق لأ', 'ـ رکپّظخغ ئص2یئكُقإروذُسعْةهلآلامکذًلإاص  عنلاَهxص هإةإِةأغنٍ', 'أ یقو'])
let g:r = []
normal! gg0
call cursor(3, 14)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set norl
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['xـپضa', 'ئءَل2ابلىلإ   ة', 'aرٌءلگٌطلآ لاَق2كطْ وّxةدص لحفزگلازهحُق ث قؤةéهلإیثلصعرحxغزلأ'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 5)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
call cursor(2, 30)
call add(g:r, Where())
call cursor(3, 14)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set arab
call setline(1, ['لاُگبّ', 'يَىلآج'])
let g:r = []
call cursor(2, 7)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 9)
call feedkeys("dh", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 7)
call feedkeys("X", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['نبکمضگ', 'لاُصٌلا'])
let g:r = []
call cursor(1, 9)
call feedkeys("i\<C-W>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 3)
call feedkeys("X", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 7)
call feedkeys("dl", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco
call setline(1, ['لاسگشچةکْ', 'لأَچْض'])
let g:r = []
call cursor(1, 11)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 11)
call feedkeys("dl", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['لاُقلأث', 'لأَإٌءرّلإج'])
let g:r = []
call cursor(1, 9)
call feedkeys("dh", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 1)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 13)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 9)
call feedkeys("2x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 1)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco arab
call setline(1, ['لاُجگأ', 'يَصٍظيعكّ'])
let g:r = []
call cursor(2, 9)
call feedkeys("2x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 9)
call feedkeys("dh", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 13)
call feedkeys("dh", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco
call setline(1, ['لاُگچه', 'حکٌضةی'])
let g:r = []
call cursor(1, 7)
call feedkeys("dh", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 11)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 3)
call feedkeys("dl", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['يَجغرأءءق', 'لاُخضاُفِنِ'])
let g:r = []
call cursor(2, 15)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 9)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set arab
call setline(1, ['نؤّصَذم', 'لأَآپء'])
let g:r = []
call cursor(1, 11)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 1)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['لأَؤَد', 'لاهىًئًؤ'])
let g:r = []
call cursor(1, 7)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 7)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 1)
call feedkeys("dh", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['گپثزُی', 'يَونطًعًعظُ'])
let g:r = []
call cursor(1, 5)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 13)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 5)
call feedkeys("dh", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 7)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set arab
call setline(1, ['يَيتئت', 'ةءعُذٍ'])
let g:r = []
call cursor(1, 5)
call feedkeys("i\<C-W>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 11)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 9)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set arab
call setline(1, ['يَشٍئگ', 'لادئتْ'])
let g:r = []
call cursor(1, 1)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 1)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco arab
call setline(1, ['لاعسّلآ', 'لالأغعآَنٌز'])
let g:r = []
call cursor(1, 1)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 11)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 7)
call feedkeys("dh", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 13)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco arab
call setline(1, ['لاُخَژه', 'شلىصطژي'])
let g:r = []
call cursor(2, 5)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 11)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 3)
call feedkeys("2x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 1)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 13)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco arab
call setline(1, ['لأَذطث', 'صفكِفلاُ'])
let g:r = []
call cursor(2, 11)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 5)
call feedkeys("dl", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 7)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 11)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set arab
call setline(1, ['لاُبلآ', 'يَؤهًشٌ'])
let g:r = []
call cursor(1, 7)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 1)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 7)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['يَءژْك', 'لاكلإلإ'])
let g:r = []
call cursor(2, 7)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 1)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['يَسلنظ', 'سژُشکتّضْپْ'])
let g:r = []
call cursor(2, 7)
call feedkeys("2x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 7)
call feedkeys("i\<C-W>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set arab
call setline(1, ['بِچتلأ', 'لاآپْس'])
let g:r = []
call cursor(2, 1)
call feedkeys("2x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 5)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 5)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 5)
call feedkeys("2x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco arab
call setline(1, ['لارأغيً', 'يَلأُزإلا'])
let g:r = []
call cursor(2, 11)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 11)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 5)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco
call setline(1, ['لأَكیو', 'لايطٍپْگ'])
let g:r = []
call cursor(1, 7)
call feedkeys("X", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 15)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 11)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 11)
call feedkeys("dl", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 11)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['طغًلتتّج', 'لأَلأتگصُئپسِ'])
let g:r = []
call cursor(1, 3)
call feedkeys("X", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 7)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['لأَعیٍسٍ', 'لالآصًصًلا'])
let g:r = []
call cursor(2, 17)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 7)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 1)
call feedkeys("dh", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['لافاَعْر', 'لاُدًصر'])
let g:r = []
call cursor(2, 11)
call feedkeys("2x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 11)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 11)
call feedkeys("X", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco arab
call setline(1, ['يَزجژع', 'يَنلالاً'])
let g:r = []
call cursor(2, 11)
call feedkeys("dh", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 1)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set arab
call setline(1, ['لأَبُفض', 'لاُهبْ'])
let g:r = []
call cursor(2, 7)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 13)
call feedkeys("dl", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 11)
call feedkeys("dh", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 7)
call feedkeys("dl", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 1)
call feedkeys("dh", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco arab
call setline(1, ['رگطغْک', 'لاُكيأَت'])
let g:r = []
call cursor(2, 9)
call feedkeys("X", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 5)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set arab
call setline(1, ['لاُزلادٍ', 'لاُحذی'])
let g:r = []
call cursor(2, 9)
call feedkeys("2x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 1)
call feedkeys("X", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 9)
call feedkeys("2x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 1)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 9)
call feedkeys("dh", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['لأَىقَگٌپٌر', 'يَؤٍلهلإُ'])
let g:r = []
call cursor(1, 7)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 1)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['لاأؤغًلٌلأ', 'آٍؤذلاثّ'])
let g:r = []
call cursor(1, 13)
call feedkeys("2x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 1)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 13)
call feedkeys("dl", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 9)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco arab
call setline(1, ['یْقتِظّک', 'لاچّؤكضه'])
let g:r = []
call cursor(1, 11)
call feedkeys("2x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 15)
call feedkeys("i\<C-W>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 11)
call feedkeys("dh", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 13)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 13)
call feedkeys("dl", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco arab
call setline(1, ['يَدظیر', 'ظيْدأع'])
let g:r = []
call cursor(1, 7)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 1)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['لأَلإهمّرَء', 'لاهْدگٌ'])
let g:r = []
call cursor(1, 1)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 1)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 1)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 11)
call feedkeys("2x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco arab
call setline(1, ['يَژءسِهَء', 'لأَضءکراق'])
let g:r = []
call cursor(2, 7)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 11)
call feedkeys("2x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 9)
call feedkeys("X", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['چتقفلظْي', 'سِلإًىِ'])
let g:r = []
call cursor(1, 3)
call feedkeys("dh", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 5)
call feedkeys("X", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 5)
call feedkeys("dh", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set arab
call setline(1, ['لأَضضژطؤ', 'لاُلکْ'])
let g:r = []
call cursor(2, 9)
call feedkeys("dh", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 13)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 7)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 7)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set arab
call setline(1, ['لالأءگٍ', 'ءأشلإآلء'])
let g:r = []
call cursor(1, 5)
call feedkeys("2x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 9)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 1)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['لأَغْلآٌ', 'يَغوکِ'])
let g:r = []
call cursor(2, 5)
call feedkeys("i\<C-W>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 5)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 5)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 9)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 7)
call feedkeys("X", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco
call setline(1, ['لاآلإلأ', 'يَعيئر'])
let g:r = []
call cursor(2, 11)
call feedkeys("X", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 9)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco arab
call setline(1, ['ثًلآُخُ', 'لالعلآَ'])
let g:r = []
call cursor(1, 5)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 5)
call feedkeys("dh", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 1)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 5)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set arab
call setline(1, ['لاحئىبؤ', 'لأَثّغًرک'])
let g:r = []
call cursor(2, 15)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 17)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 7)
call feedkeys("X", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco
call setline(1, ['لاءمشلاپحس', 'لأَیقلأ'])
let g:r = []
call cursor(1, 11)
call feedkeys("dl", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 1)
call feedkeys("2x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 1)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco arab
call setline(1, ['لاُفٌریِت', 'صگژٍؤْءِ'])
let g:r = []
call cursor(2, 13)
call feedkeys("X", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 13)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 1)
call feedkeys("X", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set arab
call setline(1, ['لاُاهصآ', 'ؤیُرقق'])
let g:r = []
call cursor(2, 1)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 13)
call feedkeys("dh", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 7)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco arab
call setline(1, ['لامآةِی', 'لأًگءٌ'])
let g:r = []
call cursor(2, 9)
call feedkeys("dl", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 7)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 5)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 1)
call feedkeys("dl", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 1)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['لاأآُخخ', 'لاُالاَلآ'])
let g:r = []
call cursor(2, 1)
call feedkeys("dl", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 1)
call feedkeys("X", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 15)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set arab
call setline(1, ['لالايٍ', 'يَضّظک'])
let g:r = []
call cursor(1, 9)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 5)
call feedkeys("dl", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 5)
call feedkeys("2x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['لاعىَع', 'گیُسُخ'])
let g:r = []
call cursor(2, 3)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 3)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 3)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 5)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco arab
call setline(1, ['لاؤِبواٍ', 'لأَآًم'])
let g:r = []
call cursor(1, 9)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 5)
call feedkeys("dl", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 11)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco arab
call setline(1, ['لاُىٌؤث', 'يفسخصحد'])
let g:r = []
call cursor(1, 1)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 1)
call feedkeys("i\<C-W>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 5)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 5)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 13)
call feedkeys("X", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set arab
call setline(1, ['لاسکشَفصبُ', 'لاُإًلأٌى'])
let g:r = []
call cursor(1, 7)
call feedkeys("X", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 11)
call feedkeys("X", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 7)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 13)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 1)
call feedkeys("dl", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['ذمفئغئپٌ', 'غِآْخف'])
let g:r = []
call cursor(2, 1)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 9)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 9)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set arab
call setline(1, ['لأَيةپچ', 'لأَغلإَصٌإّ'])
let g:r = []
call cursor(2, 19)
call feedkeys("dh", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 9)
call feedkeys("X", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 1)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 11)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set arab
call setline(1, ['يَلأگك', 'آؤخشیژ'])
let g:r = []
call cursor(2, 1)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 1)
call feedkeys("dh", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 9)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['لاُحؤَژغ', 'لأَأنَ'])
let g:r = []
call cursor(1, 7)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 13)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco
call setline(1, ['لاُكهُ', 'لاضأًخ'])
let g:r = []
call cursor(2, 5)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 9)
call feedkeys("dh", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco arab
call setline(1, ['خفةًىيُ', 'لاُختئْ'])
let g:r = []
call cursor(2, 7)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 1)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 9)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco arab
call setline(1, ['يَجیپوٍ', 'لاچذشاَ'])
let g:r = []
call cursor(1, 1)
call feedkeys("X", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 9)
call feedkeys("dl", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 7)
call feedkeys("2x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco arab
call setline(1, ['لاأًةنءئٌف', 'يَاْفْ'])
let g:r = []
call cursor(2, 1)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 11)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['يَزتپق', 'يَزدچعً'])
let g:r = []
call cursor(1, 11)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 9)
call feedkeys("X", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 5)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco
call setline(1, ['لأَیآةُأ', 'لانگًلآ'])
let g:r = []
call cursor(2, 11)
call feedkeys("X", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 11)
call feedkeys("2x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 1)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 1)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco
call setline(1, ['لأَیلآٍ', 'لأَئرهًظچث'])
let g:r = []
call cursor(1, 7)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 1)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 7)
call feedkeys("dl", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 7)
call feedkeys("dl", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['يَمْجمآً', 'آبلآغآ'])
let g:r = []
call cursor(1, 13)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 5)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 5)
call feedkeys("i\<C-W>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 1)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 9)
call feedkeys("dh", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['وفظرنمن', 'يَمَىو'])
let g:r = []
call cursor(2, 9)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 9)
call feedkeys("dh", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 11)
call feedkeys("i\<C-W>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 3)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 5)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set arab
call setline(1, ['لائًأل', 'لاپآَشُغ'])
let g:r = []
call cursor(2, 1)
call feedkeys("dh", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 1)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 1)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 11)
call feedkeys("2x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco
call setline(1, ['لأَاظظِثَ', 'لاُلژلأ'])
let g:r = []
call cursor(2, 9)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 9)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 9)
call feedkeys("dl", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco arab
call setline(1, ['هكغجسحس', 'لاذَتَ'])
let g:r = []
call cursor(2, 5)
call feedkeys("dl", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 5)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 9)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 5)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco arab
call setline(1, ['بإكةِزىَکٌتٌ', 'لاُکنلإرهإْج'])
let g:r = []
call cursor(2, 11)
call feedkeys("X", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 5)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 7)
call feedkeys("2x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 7)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco
call setline(1, ['لأَقثْلاّآ', 'دککظرلاٍ'])
let g:r = []
call cursor(1, 1)
call feedkeys("dl", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 7)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 1)
call feedkeys("dl", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 9)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 5)
call feedkeys("dh", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco arab
call setline(1, ['لاُلأُ', 'لالإلآةفلْ'])
let g:r = []
call cursor(1, 7)
call feedkeys("dl", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 5)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 1)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 5)
call feedkeys("X", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 1)
call feedkeys("2x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set arab
call setline(1, ['لأَأْز', 'يَوررث'])
let g:r = []
call cursor(1, 1)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 1)
call feedkeys("dh", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 5)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 1)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco arab
call setline(1, ['لاضًلأذٌ', 'لاُدْا'])
let g:r = []
call cursor(2, 11)
call feedkeys("dh", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 7)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco
call setline(1, ['لأَمآق', 'لأَهضِ'])
let g:r = []
call cursor(1, 7)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 1)
call feedkeys("2x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['لاُلأبْ', 'ظةوًشر'])
let g:r = []
call cursor(2, 3)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 9)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 3)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 5)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 3)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set arab
call setline(1, ['يَىِلأْدَیقِ', 'لأَلاز'])
let g:r = []
call cursor(2, 7)
call feedkeys("dh", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 15)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['دالاسؤ', 'يَبهظلأ'])
let g:r = []
call cursor(1, 9)
call feedkeys("X", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 1)
call feedkeys("dh", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 1)
call feedkeys("2x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 1)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['ضظضبّلآفِيْ', 'لاعطؤّإِچٍنُ'])
let g:r = []
call cursor(1, 7)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 1)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco
call setline(1, ['يَنلاٌ', 'لابذِق'])
let g:r = []
call cursor(1, 7)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 7)
call feedkeys("dl", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 11)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['لاژٌظٍ', 'لأَسٌوًلآ'])
let g:r = []
call cursor(1, 5)
call feedkeys("2x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 11)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 7)
call feedkeys("dh", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['لاُغغى', 'يَتَؤضلأهحَت'])
let g:r = []
call cursor(1, 11)
call feedkeys("dh", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 9)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 13)
call feedkeys("2x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set arab
call setline(1, ['لاُهچطوئ', 'يَجگَگرث'])
let g:r = []
call cursor(1, 9)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 7)
call feedkeys("dl", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 1)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set arab
call setline(1, ['يَيَثِخذ', 'لأَقعث'])
let g:r = []
call cursor(1, 1)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 5)
call feedkeys("i\<C-W>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco arab
call setline(1, ['لاتصظه', 'لاکشكح'])
let g:r = []
call cursor(1, 7)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 1)
call feedkeys("X", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 9)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 5)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 5)
call feedkeys("dl", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco arab
call setline(1, ['يَچظَسِ', 'لاُزشف'])
let g:r = []
call cursor(1, 11)
call feedkeys("dh", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 11)
call feedkeys("dl", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 5)
call feedkeys("X", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 1)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['لالِنَ', 'يَارءُ'])
let g:r = []
call cursor(1, 1)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 5)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 5)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 9)
call feedkeys("dh", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco arab
call setline(1, ['أکًمًءوُ', 'لاءًسْنص'])
let g:r = []
call cursor(1, 11)
call feedkeys("2x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 11)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 13)
call feedkeys("X", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco arab
call setline(1, ['حئءٍشإ', 'لاگَپرْو'])
let g:r = []
call cursor(1, 11)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 15)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['بٍظپًشخ', 'لاُپلإُ'])
let g:r = []
call cursor(2, 1)
call feedkeys("dl", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 7)
call feedkeys("dh", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 9)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco arab
call setline(1, ['گّطگیپ', 'لاطْفٍو'])
let g:r = []
call cursor(2, 9)
call feedkeys("2x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 13)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 7)
call feedkeys("i\<C-W>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set arab
call setline(1, ['لأَحِىقٍش', 'لأَلإؤیّ'])
let g:r = []
call cursor(2, 11)
call feedkeys("dl", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 7)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 1)
call feedkeys("2x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 11)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 1)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['لاُیإُ', 'لارّءاَ'])
let g:r = []
call cursor(1, 7)
call feedkeys("X", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 1)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 11)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 5)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco arab
call setline(1, ['يَلىؤإ', 'لالإیصَآحدِ'])
let g:r = []
call cursor(1, 5)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 7)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 5)
call feedkeys("X", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 1)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 9)
call feedkeys("dl", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['آؤوسِلأه', 'يَذكسلأِ'])
let g:r = []
call cursor(1, 3)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 7)
call feedkeys("X", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 7)
call feedkeys("2x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 5)
call feedkeys("X", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco
call setline(1, ['لاظَلاأّق', 'لايْذىض'])
let g:r = []
call cursor(2, 9)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 5)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 1)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 9)
call feedkeys("X", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco arab
call setline(1, ['يَىصغلأ', 'لاغرمأظً'])
let g:r = []
call cursor(1, 9)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 11)
call feedkeys("dh", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 9)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 1)
call feedkeys("2x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco arab
call setline(1, ['لاظًنئًؤَ', 'يُاچآيشٍچمک'])
let g:r = []
call cursor(2, 7)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 11)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 9)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['لأَیتمً', 'لَدزهژْ'])
let g:r = []
call cursor(2, 9)
call feedkeys("2x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 5)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 11)
call feedkeys("2x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 5)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 9)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set arab
call setline(1, ['يَهغمفٍث', 'لاُهپء'])
let g:r = []
call cursor(1, 9)
call feedkeys("i\<C-W>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 7)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['يَکّژحُ', 'لاُچژبر'])
let g:r = []
call cursor(1, 5)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 11)
call feedkeys("X", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 1)
call feedkeys("X", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 13)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco
call setline(1, ['تغأيأعٍ', 'لاُچةء'])
let g:r = []
call cursor(1, 3)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 1)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['يَلإْلإ', 'یَتَژیُ'])
let g:r = []
call cursor(2, 9)
call feedkeys("dl", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 1)
call feedkeys("2x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 5)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 11)
call feedkeys("X", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 11)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco
call setline(1, ['ظلألآيْ', 'لاُطْن'])
let g:r = []
call cursor(2, 7)
call feedkeys("X", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 1)
call feedkeys("dh", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 11)
call feedkeys("X", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 1)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco
call setline(1, ['لاُسقإلاٍ', 'يَفزحهَ'])
let g:r = []
call cursor(2, 9)
call feedkeys("X", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 7)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set arab
call setline(1, ['لاُپؤلإطي', 'لاطٌلآًيْئل'])
let g:r = []
call cursor(2, 19)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 11)
call feedkeys("dl", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['يَكظبع', 'لاُلأغ'])
let g:r = []
call cursor(2, 1)
call feedkeys("dh", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 11)
call feedkeys("dh", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco arab
call setline(1, ['لأَآٌهِ', 'يَزْلآرخ'])
let g:r = []
call cursor(2, 13)
call feedkeys("X", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 1)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 7)
call feedkeys("X", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 7)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['لاُلإشُ', 'يَغچُنلآزپى'])
let g:r = []
call cursor(1, 1)
call feedkeys("dl", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 13)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 13)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 7)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 7)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['يَؤّقلآْ', 'لارَتُ'])
let g:r = []
call cursor(2, 5)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 5)
call feedkeys("dh", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set arab
call setline(1, ['فاآوئٍرچ', 'يَپظبُ'])
let g:r = []
call cursor(1, 5)
call feedkeys("i\<C-W>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 7)
call feedkeys("i\<C-W>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco arab
call setline(1, ['لاظؤِد', 'رذؤِمپَ'])
let g:r = []
call cursor(1, 5)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 1)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set arab
call setline(1, ['لأَأاٌ', 'يَوٍچل'])
let g:r = []
call cursor(2, 1)
call feedkeys("X", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 1)
call feedkeys("X", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 9)
call feedkeys("2x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 9)
call feedkeys("2x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 9)
call feedkeys("2x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco
call setline(1, ['قطًنرزِققُ', 'يَچفپَمَ'])
let g:r = []
call cursor(2, 13)
call feedkeys("i\<C-W>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 13)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 9)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 13)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 11)
call feedkeys("X", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco
call setline(1, ['يَزِضكّ', 'لأَوضث'])
let g:r = []
call cursor(1, 1)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 7)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 5)
call feedkeys("i\<C-W>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 9)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco arab
call setline(1, ['فهٍآيّثلآ', 'لاُرملق'])
let g:r = []
call cursor(2, 11)
call feedkeys("dh", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 11)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 9)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 1)
call feedkeys("X", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 1)
call feedkeys("X", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco
call setline(1, ['لاُوضٌإٍلاآّ', 'لاصٌئٍآٌژّ'])
let g:r = []
call cursor(1, 9)
call feedkeys("2x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 9)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 17)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 13)
call feedkeys("2x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco arab
call setline(1, ['لاُیٌة', 'لاددخّئْ'])
let g:r = []
call cursor(1, 7)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 1)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 7)
call feedkeys("dl", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 7)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['يَفززْ', 'سگٌنَث'])
let g:r = []
call cursor(1, 5)
call feedkeys("2x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 9)
call feedkeys("dh", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 7)
call feedkeys("dh", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 11)
call feedkeys("dl", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 7)
call feedkeys("dh", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco
call setline(1, ['لاُكرحٌةْء', 'لأَچٌوٍ'])
let g:r = []
call cursor(2, 7)
call feedkeys("dh", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 7)
call feedkeys("dh", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['لأَقَأچُ', 'يَیگىةَ'])
let g:r = []
call cursor(2, 11)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 5)
call feedkeys("i\<C-W>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 1)
call feedkeys("2x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['لأَيچؤةًذ', 'أَظلأّ'])
let g:r = []
call cursor(1, 13)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(2, 1)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 9)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['لعأسب'])
let g:r = []
call cursor(1, 3)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 3)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set arab
call setline(1, ['بلَآسب'])
let g:r = []
call cursor(1, 5)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 5)
call feedkeys("rس", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 5)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['بلساسب'])
let g:r = []
call cursor(1, 5)
call feedkeys("rb", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 5)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco
call setline(1, ['لساب'])
let g:r = []
call cursor(1, 3)
call feedkeys("i\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 3)
call feedkeys("rا", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 3)
call feedkeys("dl", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco
call setline(1, ['سبلَآب'])
let g:r = []
call cursor(1, 7)
call feedkeys("i\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 7)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 7)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco
call setline(1, ['بلعإ'])
let g:r = []
call cursor(1, 5)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 5)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 5)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco
call setline(1, ['بلعا'])
let g:r = []
call cursor(1, 5)
call feedkeys("dl", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 5)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco
call setline(1, ['سبلسأسب'])
let g:r = []
call cursor(1, 7)
call feedkeys("rس", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 7)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 7)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco
call setline(1, ['لبإ'])
let g:r = []
call cursor(1, 3)
call feedkeys("dl", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 3)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 3)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco
call setline(1, ['بلَأ'])
let g:r = []
call cursor(1, 5)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 5)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 5)
call feedkeys("rا", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set arab
call setline(1, ['بلَآ'])
let g:r = []
call cursor(1, 5)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 5)
call feedkeys("rا", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set arab
call setline(1, ['سبلبا'])
let g:r = []
call cursor(1, 7)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 7)
call feedkeys("rس", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 7)
call feedkeys("i\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['لَإسب'])
let g:r = []
call cursor(1, 3)
call feedkeys("rb", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 3)
call feedkeys("dl", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['لعاسب'])
let g:r = []
call cursor(1, 3)
call feedkeys("i\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['بلxآسب'])
let g:r = []
call cursor(1, 5)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 5)
call feedkeys("rb", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco
call setline(1, ['بلxاب'])
let g:r = []
call cursor(1, 5)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['لبأب'])
let g:r = []
call cursor(1, 3)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['بلَإب'])
let g:r = []
call cursor(1, 5)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 5)
call feedkeys("i\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 5)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set arab
call setline(1, ['لxآب'])
let g:r = []
call cursor(1, 3)
call feedkeys("rس", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco
call setline(1, ['سبلxإ'])
let g:r = []
call cursor(1, 7)
call feedkeys("rb", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 7)
call feedkeys("rb", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 7)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set arab
call setline(1, ['سبلسإ'])
let g:r = []
call cursor(1, 7)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set arab
call setline(1, ['لَأ'])
let g:r = []
call cursor(1, 3)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 3)
call feedkeys("rb", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 3)
call feedkeys("rس", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['لَا'])
let g:r = []
call cursor(1, 3)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 3)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 3)
call feedkeys("rا", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['بلxأ'])
let g:r = []
call cursor(1, 5)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 5)
call feedkeys("rا", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 5)
call feedkeys("i\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set arab
call setline(1, ['بلعاب'])
let g:r = []
call cursor(1, 5)
call feedkeys("dl", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 5)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['لعإ'])
let g:r = []
call cursor(1, 3)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 3)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['سبلعا'])
let g:r = []
call cursor(1, 7)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set arab
call setline(1, ['بلxأ'])
let g:r = []
call cursor(1, 5)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco
call setline(1, ['سبلعا'])
let g:r = []
call cursor(1, 7)
call feedkeys("i\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 7)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 7)
call feedkeys("rا", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set arab
call setline(1, ['بلبآ'])
let g:r = []
call cursor(1, 5)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco
call setline(1, ['لبأب'])
let g:r = []
call cursor(1, 3)
call feedkeys("rا", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 3)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 3)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['لَأب'])
let g:r = []
call cursor(1, 3)
call feedkeys("rا", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 3)
call feedkeys("rس", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 3)
call feedkeys("rا", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco
call setline(1, ['لxآسب'])
let g:r = []
call cursor(1, 3)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco
call setline(1, ['لَآب'])
let g:r = []
call cursor(1, 3)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 3)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco
call setline(1, ['لَا'])
let g:r = []
call cursor(1, 3)
call feedkeys("rس", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 3)
call feedkeys("rس", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 3)
call feedkeys("rb", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco
call setline(1, ['بلبإ'])
let g:r = []
call cursor(1, 5)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['بلسا'])
let g:r = []
call cursor(1, 5)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['لعأب'])
let g:r = []
call cursor(1, 3)
call feedkeys("i\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set arab
call setline(1, ['بلَا'])
let g:r = []
call cursor(1, 5)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 5)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 5)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set arab
call setline(1, ['سبلسأسب'])
let g:r = []
call cursor(1, 7)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 7)
call feedkeys("dl", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set arab
call setline(1, ['بلسإسب'])
let g:r = []
call cursor(1, 5)
call feedkeys("i\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 5)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 5)
call feedkeys("rس", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['لَأ'])
let g:r = []
call cursor(1, 3)
call feedkeys("dl", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 3)
call feedkeys("rا", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['سبلَآ'])
let g:r = []
call cursor(1, 7)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco
call setline(1, ['بلxإ'])
let g:r = []
call cursor(1, 5)
call feedkeys("rb", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['بلxإسب'])
let g:r = []
call cursor(1, 5)
call feedkeys("dl", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 5)
call feedkeys("rb", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['سبلعاب'])
let g:r = []
call cursor(1, 7)
call feedkeys("dl", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 7)
call feedkeys("dl", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 7)
call feedkeys("rس", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set arab
call setline(1, ['سبلسآ'])
let g:r = []
call cursor(1, 7)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 7)
call feedkeys("rس", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 7)
call feedkeys("rb", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco
call setline(1, ['سبلعآسب'])
let g:r = []
call cursor(1, 7)
call feedkeys("rس", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['لَآسب'])
let g:r = []
call cursor(1, 3)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['سبلَآ'])
let g:r = []
call cursor(1, 7)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 7)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set arab
call setline(1, ['بلعاب'])
let g:r = []
call cursor(1, 5)
call feedkeys("rb", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 5)
call feedkeys("dl", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 5)
call feedkeys("rس", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set arab
call setline(1, ['بلبا'])
let g:r = []
call cursor(1, 5)
call feedkeys("dl", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 5)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 5)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set arab
call setline(1, ['لعاسب'])
let g:r = []
call cursor(1, 3)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 3)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 3)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco
call setline(1, ['سبلَأ'])
let g:r = []
call cursor(1, 7)
call feedkeys("rس", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco
call setline(1, ['لَاب'])
let g:r = []
call cursor(1, 3)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['بلسأسب'])
let g:r = []
call cursor(1, 5)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 5)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco
call setline(1, ['بلبإب'])
let g:r = []
call cursor(1, 5)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['لباب'])
let g:r = []
call cursor(1, 3)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set arab
call setline(1, ['سبلxاسب'])
let g:r = []
call cursor(1, 7)
call feedkeys("rس", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 7)
call feedkeys("rا", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 7)
call feedkeys("i\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['لسإ'])
let g:r = []
call cursor(1, 3)
call feedkeys("dl", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco
call setline(1, ['سبلبآ'])
let g:r = []
call cursor(1, 7)
call feedkeys("rس", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set arab
call setline(1, ['سبلعآسب'])
let g:r = []
call cursor(1, 7)
call feedkeys("rس", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 7)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco
call setline(1, ['سبلسأسب'])
let g:r = []
call cursor(1, 7)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 7)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco
call setline(1, ['لسإ'])
let g:r = []
call cursor(1, 3)
call feedkeys("rا", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 3)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 3)
call feedkeys("rس", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['لxأ'])
let g:r = []
call cursor(1, 3)
call feedkeys("rا", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 3)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco
call setline(1, ['سبلَأ'])
let g:r = []
call cursor(1, 7)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 7)
call feedkeys("rb", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 7)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco
call setline(1, ['لxآ'])
let g:r = []
call cursor(1, 3)
call feedkeys("rس", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 3)
call feedkeys("rا", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set arab
call setline(1, ['لعاب'])
let g:r = []
call cursor(1, 3)
call feedkeys("dl", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['بلباب'])
let g:r = []
call cursor(1, 5)
call feedkeys("dl", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 5)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 5)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['بلxأب'])
let g:r = []
call cursor(1, 5)
call feedkeys("rb", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 5)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco
call setline(1, ['بلسإ'])
let g:r = []
call cursor(1, 5)
call feedkeys("i\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 5)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set arab
call setline(1, ['سبلعإسب'])
let g:r = []
call cursor(1, 7)
call feedkeys("rس", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 7)
call feedkeys("i\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 7)
call feedkeys("i\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco
call setline(1, ['لعأسب'])
let g:r = []
call cursor(1, 3)
call feedkeys("rb", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set arab
call setline(1, ['سبلَإ'])
let g:r = []
call cursor(1, 7)
call feedkeys("dl", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set arab
call setline(1, ['سبلxأب'])
let g:r = []
call cursor(1, 7)
call feedkeys("i\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set arab
call setline(1, ['سبلسآسب'])
let g:r = []
call cursor(1, 7)
call feedkeys("rا", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 7)
call feedkeys("i\<BS>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 7)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set arab
call setline(1, ['سبلَأ'])
let g:r = []
call cursor(1, 7)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 7)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 7)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set nodeco
call setline(1, ['بلبا'])
let g:r = []
call cursor(1, 5)
call feedkeys("a\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 5)
call feedkeys("rb", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 5)
call feedkeys("x", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set arab
call setline(1, ['بلxاسب'])
let g:r = []
call cursor(1, 5)
call feedkeys("xp", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
call cursor(1, 5)
call feedkeys("i\<Del>\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set deco
call setline(1, ['لعإ'])
let g:r = []
call cursor(1, 3)
call feedkeys("s\<Esc>", 'xt')
call add(g:r, [getline(1, '$'), col('.')])
echo g:r
"---
set nonu noru nosc
set noarab
set rlc=search
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys(":إسءلا\<Left>\<Right>\<F2>\<End>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set rl
set rlc=
set tbidi
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("/شجث\<Left>\<Right>\<F2>\<Home>\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set arab
set rlc=
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("/ي\<Left>\<Right>\<F2>\<BS>\<F2>\<Right>\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set rl
set rlc=search
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys(":ةذنعؤي\<Left>\<Right>\<F2>\<End>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set arab
set rlc=search
set tbidi
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys(":ةدتچأرفت\<Left>\<Right>\<F2>\<Left>\<F2>\<BS>\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set arab
set rlc=search
set noarshape
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("?ماظقسج\<Left>\<Right>\<F2>\<End>\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set noarab
set rlc=search
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys(":خچسفإو\<Left>\<Right>\<F2>\<Home>\<F2>\<Right>\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set rl
set rlc=search
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys(":بچغپدتتأ\<Left>\<Right>\<F2>\<Home>\<F2>\<End>\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set rl
set rlc=search
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("/ئد\<Left>\<Right>\<F2>\<Left>\<F2>\<BS>\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set arab
set rlc=search
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("?طپكفىر\<Left>\<Right>\<F2>\<BS>\<F2>\<Right>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set noarab
set rlc=
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("/علكا\<Left>\<Right>\<F2>\<BS>\<F2>\<Home>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set arab
set rlc=search
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("/ئإص\<Left>\<Right>\<F2>\<BS>\<F2>\<End>\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set noarab
set rlc=search
set tbidi
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys(":حم\<Left>\<Right>\<F2>\<Left>\<F2>\<Home>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set arab
set rlc=search
set tbidi
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("?چ\<Left>\<Right>\<F2>\<BS>\<F2>\<Left>\<F2>\<Home>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set noarab
set rlc=search
set noarshape
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("/کوحصنژث\<Left>\<Right>\<F2>\<End>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set noarab
set rlc=
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("/لابآإكصث\<Left>\<Right>\<F2>\<Left>\<F2>\<Right>\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set rl
set rlc=search
set noarshape
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("/لإینةپكلد\<Left>\<Right>\<F2>\<Right>\<F2>\<Home>\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set arab
set rlc=
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys(":غ\<Left>\<Right>\<F2>\<End>\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set rl
set rlc=
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("/بخعش\<Left>\<Right>\<F2>\<End>\<F2>\<End>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set arab
set rlc=
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("?قلخ\<Left>\<Right>\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set noarab
set rlc=search
set noarshape
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("?چفطخآتس\<Left>\<Right>\<F2>\<Home>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set rl
set rlc=search
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("/يبسد\<Left>\<Right>\<F2>\<End>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set noarab
set rlc=search
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys(":حفذ\<Left>\<Right>\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set arab
set rlc=search
set tbidi
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys(":ثلا\<Left>\<Right>\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set rl
set rlc=search
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("?لآ\<Left>\<Right>\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set noarab
set rlc=
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys(":غ\<Left>\<Right>\<F2>\<BS>\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set arab
set rlc=search
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys(":ىلآه\<Left>\<Right>\<F2>\<Left>\<F2>\<End>\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set rl
set rlc=search
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("/جهژگقدك\<Left>\<Right>\<F2>\<Home>\<F2>\<Home>\<F2>\<End>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set arab
set rlc=search
set noarshape
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("?رجنك\<Left>\<Right>\<F2>\<Right>\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set arab
set rlc=
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys(":ح\<Left>\<Right>\<F2>\<Home>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set rl
set rlc=search
set noarshape
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("/ض\<Left>\<Right>\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set rl
set rlc=search
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("/خگلأألإظ\<Left>\<Right>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set noarab
set rlc=search
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys(":لآم\<Left>\<Right>\<F2>\<End>\<F2>\<Home>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set arab
set rlc=
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("?كإقصپر\<Left>\<Right>\<F2>\<End>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set noarab
set rlc=
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("/چژآهؤ\<Left>\<Right>\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set arab
set rlc=search
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys(":آةغچ\<Left>\<Right>\<F2>\<End>\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set arab
set rlc=search
set tbidi
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys(":رشزض\<Left>\<Right>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set rl
set rlc=search
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("?كشذظ\<Left>\<Right>\<F2>\<Left>\<F2>\<BS>\<F2>\<End>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set rl
set rlc=
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("/جىهضیقفب\<Left>\<Right>\<F2>\<Left>\<F2>\<End>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set arab
set rlc=search
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("/پعشترجسا\<Left>\<Right>\<F2>\<Left>\<F2>\<End>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set rl
set rlc=
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys(":اظفك\<Left>\<Right>\<F2>\<Home>\<F2>\<Right>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set noarab
set rlc=
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("/ةگحياسوإ\<Left>\<Right>\<F2>\<End>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set arab
set rlc=search
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("?طیيظح\<Left>\<Right>\<F2>\<Home>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set arab
set rlc=search
set noarshape
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys(":بلالإظذدى\<Left>\<Right>\<F2>\<Home>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set rl
set rlc=search
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys(":سدتىنآص\<Left>\<Right>\<F2>\<BS>\<F2>\<Home>\<F2>\<Home>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set rl
set rlc=search
set tbidi
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("/ءزلإلاکاک\<Left>\<Right>\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set rl
set rlc=search
set noarshape
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("/ظروضچر\<Left>\<Right>\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set noarab
set rlc=search
set tbidi
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("?گچ\<Left>\<Right>\<F2>\<Home>\<F2>\<End>\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set noarab
set rlc=search
set tbidi
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("/لأمگ\<Left>\<Right>\<F2>\<BS>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set noarab
set rlc=
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("/ؤقآ\<Left>\<Right>\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set arab
set rlc=search
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys(":رإیبلأصز\<Left>\<Right>\<F2>\<Home>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set rl
set rlc=search
set tbidi
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("?ذتصطع\<Left>\<Right>\<F2>\<End>\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set noarab
set rlc=
set tbidi
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("?جلآ\<Left>\<Right>\<F2>\<Right>\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set arab
set rlc=search
set tbidi
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("?صخة\<Left>\<Right>\<F2>\<BS>\<F2>\<BS>\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set rl
set rlc=search
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("?فذض\<Left>\<Right>\<F2>\<BS>\<F2>\<End>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set arab
set rlc=
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys(":لآةولا\<Left>\<Right>\<F2>\<Left>\<F2>\<Home>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set rl
set rlc=search
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys(":دگأ\<Left>\<Right>\<F2>\<End>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set rl
set rlc=search
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys(":وأإوذب\<Left>\<Right>\<F2>\<Left>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set rl
set rlc=search
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys(":طةسض\<Left>\<Right>\<F2>\<Left>\<F2>\<Left>\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set rl
set rlc=search
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("/پ\<Left>\<Right>\<F2>\<Home>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set noarab
set rlc=search
set noarshape
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("?بز\<Left>\<Right>\<F2>\<End>\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set arab
set rlc=
set tbidi
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys(":بگنج\<Left>\<Right>\<F2>\<Right>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set noarab
set rlc=search
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("?جسصعخبى\<Left>\<Right>\<F2>\<Left>\<F2>\<End>\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set arab
set rlc=
set noarshape
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys(":ىاسذخرض\<Left>\<Right>\<F2>\<Home>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set arab
set rlc=search
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("?ؤيدإخوژ\<Left>\<Right>\<F2>\<BS>\<F2>\<BS>\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set arab
set rlc=search
set noarshape
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys(":دوگشأثى\<Left>\<Right>\<F2>\<Home>\<F2>\<BS>\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set rl
set rlc=
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("?ىپ\<Left>\<Right>\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set rl
set rlc=
set noarshape
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("/ئفعؤذة\<Left>\<Right>\<F2>\<Home>\<F2>\<End>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set arab
set rlc=search
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("/زى\<Left>\<Right>\<F2>\<Home>\<F2>\<Left>\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set arab
set rlc=
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys(":بهظققق\<Left>\<Right>\<F2>\<End>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set rl
set rlc=search
set noarshape
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("?ىئلآژعقء\<Left>\<Right>\<F2>\<Home>\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set noarab
set rlc=search
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("/ش\<Left>\<Right>\<F2>\<Left>\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set noarab
set rlc=
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("/لآرلأفذصعم\<Left>\<Right>\<F2>\<Right>\<F2>\<BS>\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set arab
set rlc=search
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("?قض\<Left>\<Right>\<F2>\<End>\<F2>\<Left>\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set arab
set rlc=search
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("?غ\<Left>\<Right>\<F2>\<Left>\<F2>\<End>\<F2>\<End>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set arab
set rlc=search
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("/کچزچ\<Left>\<Right>\<F2>\<End>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set arab
set rlc=
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("?طلأظلأا\<Left>\<Right>\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set arab
set rlc=search
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("/جاذگپثء\<Left>\<Right>\<F2>\<Right>\<F2>\<Home>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set rl
set rlc=search
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("?عإ\<Left>\<Right>\<F2>\<End>\<F2>\<BS>\<F2>\<End>\<F2>\<Esc>", 'xt')
echo g:r[1:]
"---
set nonu noru nosc
set noarab
set rlc=search
call setline(1, ['foo bar'])
let g:r = []
noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>
call feedkeys("?ألأظ\<Left>\<Right>\<F2>\<End>\<F2>\<BS>\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:r[1:]
