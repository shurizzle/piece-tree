set nonu noru nosc
set list
set lcs=nbsp:+,precedes:<,eol:$,tab:\|-+
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  日alpha alpha x alpha    gamma  beta		alpha		  '])
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 1)
normal! 10zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=tab:\|-+,precedes:<,leadtab:..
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
call setline(1, [' 	日		日   	  ', ' 	      x   alpha  alpha ', '    '])
let g:r = []
normal! gg0
call cursor(3, 5)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=multispace:+-,precedes:<,tab:<->,conceal:?,tab:»·
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  alphaalpha   x	x		gamma', ' é          beta		beta	 é alpha gamma alphagamma '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=trail:~,leadmultispace:..:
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
call setline(1, ['  é		   日 日    		gamma  é ', '  x   	 ', '	        é   alpha        '])
let g:r = []
normal! gg0
call cursor(3, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=nbsp:+
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' 	  gamma x  日	alpha 日	betaalpha   gamma		x  	 ', '  gamma   ', '	gamma		gamma     alpha	  '])
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
call cursor(2, 30)
call add(g:r, Where())
call cursor(2, 5)
normal! 21zl
call add(g:r, Where())
call cursor(3, 30)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lcs=extends:>,nbsp:+,conceal:?,leadtab:·-»,tab:>-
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
call setline(1, [' 		 	 '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 44)
normal! 3zl
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 30)
normal! 21zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set rl
set ts=8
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
call setline(1, ['   é é	  x gamma  é		alphaalpha		    x  日é   	 '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=precedes:«,leadmultispace:..:,leadtab:..
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma   x	     gamma x       alpha	alphagamma		', '	gamma		'])
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call cursor(2, 12)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=leadtab:..,leadmultispace:>-,eol:$,multispace:+-,eol:¶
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
call setline(1, ['   betaé  gamma		é   		    xalpha	gamma        ', '    		é   	'])
let g:r = []
normal! gg0
call cursor(2, 30)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=precedes:«,leadmultispace:>-,space:·
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' 	  beta   '])
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=tab:»·,lead:.,leadtab:·-»,tab:>-,conceal:?
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta     x	beta	    x	beta   '])
let g:r = []
normal! gg0
call cursor(1, 44)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=precedes:«,trail:~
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
call setline(1, ['é alpha		 ', '  x 日		 x     '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 12)
normal! 21zl
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=nbsp:⍽,precedes:«,conceal:?,space:·,eol:$
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['    é	x		x 日  	gamma       '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 5)
normal! 3zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=tab:>-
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
call setline(1, ['gammagamma é     x	é  		', ' 	beta	  betaé   gamma  xé	x  	 	alpha  	beta ', '    alpha		é x		beta  x	gamma   ', '  	'])
let g:r = []
normal! gg0
call cursor(2, 2)
normal! 10zl
call add(g:r, Where())
call cursor(3, 5)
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
call setline(1, ['    é		  gamma		é	alpha   beta   alphax  beta	 	 ', ' 	beta  	 '])
let g:r = []
normal! gg0
call cursor(2, 30)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=nbsp:+,conceal:?,eol:¶,tab:»·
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
call setline(1, ['    日  gammagammagamma    日 gamma  é beta	é   ', 'é			 x		gamma gamma	beta   alpha		日 gamma		 ', 'alpha	', '   é		beta '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(3, 5)
normal! 21zl
call add(g:r, Where())
call cursor(4, 1)
normal! 21zl
call add(g:r, Where())
call cursor(4, 5)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=multispace:+-,tab:>\ ,tab:>-,trail:-,extends:»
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
call setline(1, ['gamma éé alpha  	 ', '    é	  	   alpha日	   	'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 30)
normal! 21zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lcs=space:·,lead:.,trail:-,tab:>\ 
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
call setline(1, ['	x é  beta  gamma  		     x  gamma   gamma   			', ' 	日   gamma    	é日 日  xalpha		  ', '	beta    		 ', '	é		 é	gamma 	'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(3, 44)
call add(g:r, Where())
call cursor(4, 2)
call add(g:r, Where())
call cursor(4, 30)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=precedes:«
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
call setline(1, [' 	é		alphagamma   é   alpha é  	gamma		 		gamma   	'])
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
call setline(1, [' 	日		 	 ', ' 	alpha	alpha           gamma   日		 		日x  alpha		  '])
let g:r = []
normal! gg0
call cursor(2, 5)
normal! 21zl
call add(g:r, Where())
call cursor(2, 12)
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
call setline(1, ['   alpha  ', ' gamma   ', '	é	 	 ', ' 	  alpha   alpha		x gamma '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 1)
normal! 3zl
call add(g:r, Where())
call cursor(3, 30)
call add(g:r, Where())
call cursor(4, 1)
normal! 10zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=precedes:«,conceal:?,multispace:·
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
call setline(1, [' 日		é  		 beta  alpha   gamma    日   gamma    ', '    日   		 '])
let g:r = []
normal! gg0
call cursor(2, 44)
call add(g:r, Where())
call cursor(2, 30)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=tab:<->,space:·,extends:»,eol:$,tab:>-
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  é		日		é ', '  	', ' x   '])
vsplit
vertical resize 20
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
call setline(1, ['  日	', ' 	gamma   alpha   é	é	 		 ', '    x	 	é  日   beta 日		'])
let g:r = []
normal! gg0
call cursor(3, 1)
normal! 21zl
call add(g:r, Where())
call cursor(1, 5)
normal! 3zl
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=precedes:«,lead:.,leadtab:·-»,tab:»·
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	x  '])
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
call setline(1, ['  beta  	 '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 2)
normal! 21zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=conceal:?,leadmultispace:>-,extends:>,nbsp:⍽,tab:\|-+
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' x  	 ', '   ', 'alpha		  		 	 '])
let g:r = []
normal! gg0
call cursor(3, 1)
normal! 10zl
call add(g:r, Where())
call cursor(3, 12)
normal! 21zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lcs=space:·,precedes:«,trail:~,eol:¶
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  beta 日   ', 'é  日	beta  gamma x   x  gamma alpha gamma		 ', '    x		 gamma betaé beta	  '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(2, 5)
normal! 21zl
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(2, 12)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lcs=leadtab:·-»,leadtab:..,precedes:«,nbsp:+,tab:»·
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
call setline(1, ['  é		éé  é     gamma		日 gamma  é gamma   é	日   '])
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=leadmultispace:>-,trail:-,tab:<->
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	beta	é     ', '  	alpha gamma é       日  ', '  	x   日      		gammabeta alpha	alpha   é  	 '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(3, 5)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=precedes:«,conceal:?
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
call setline(1, ['  alpha   gamma		日gammaalpha   é		日x		é é  alpha	', 'é   ', ' 	gamma		beta		beta   日	   alpha		gamma   x gamma '])
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lcs=tab:\|-+,leadtab:..,eol:¶,extends:>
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
call setline(1, [' 	é	 	x    ', ' beta 	 ', '	日	beta   	'])
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 12)
normal! 21zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=eol:¶,tab:>-,precedes:«,space:·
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
call setline(1, ['  gamma    	 '])
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=leadtab:..,leadmultispace:..:,extends:>,leadtab:·-»
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  日   					alpha	betagamma  ', '    beta   x	alpha    beta		    x    		日		gamma ', ' 	gamma 	 ', '      '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(3, 2)
call add(g:r, Where())
call cursor(4, 1)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
call cursor(4, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=lead:.,tab:»·,multispace:·
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' alpha   xalpha		gamma	 		  gamma		x  x		beta   ', '  beta       	 ', ' 	 		beta			', '  x  日		beta '])
let g:r = []
normal! gg0
call cursor(3, 30)
call add(g:r, Where())
call cursor(2, 44)
normal! 21zl
call add(g:r, Where())
call cursor(4, 44)
call add(g:r, Where())
call cursor(2, 12)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=leadtab:·-»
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
call setline(1, ['	alpha  x	 		alpha 		   ', '	alpha    	'])
let g:r = []
normal! gg0
call cursor(2, 30)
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
call setline(1, [' alpha		 ', '    '])
let g:r = []
normal! gg0
call cursor(2, 44)
call add(g:r, Where())
call cursor(2, 2)
normal! 10zl
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 5)
normal! 3zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=extends:»,extends:>,eol:¶,leadtab:·-»,tab:>-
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
call setline(1, [' gamma	gamma	gamma x x 	x		    日 x   alpha 	', '  é é  	alpha    gamma gamma  ', 'é		         beta x   x    gamma  gamma	x  é 	', ' gamma   '])
let g:r = []
normal! gg0
call cursor(4, 2)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(4, 2)
call add(g:r, Where())
call cursor(2, 12)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=extends:>,leadtab:..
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
call setline(1, ['        日		é xalpha  é		', 'beta   ', 'beta 		   gamma	 	 	gamma  gamma		gamma		x	é日  ', 'éx       日				x    		 gamma		alpha 	alpha	  '])
let g:r = []
normal! gg0
call cursor(2, 5)
call add(g:r, Where())
call cursor(3, 2)
call add(g:r, Where())
call cursor(4, 12)
normal! 21zl
call add(g:r, Where())
call cursor(2, 30)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=multispace:·,lead:.,conceal:?
set rl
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
call setline(1, ['	beta     	日	gammagamma ', '   beta		日é   beta		é alpha 	 ', '	beta     alpha日 alpha    	alpha	alpha beta		'])
let g:r = []
normal! gg0
call cursor(3, 2)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=multispace:+-
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' 	  '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 44)
normal! 3zl
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=nbsp:+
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
call setline(1, ['    gamma	x alphax   alpha ', '日		alpha 日   alpha	beta  alpha   gamma	beta   ', ' x	   alpha		 	 '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 5)
normal! 10zl
call add(g:r, Where())
call cursor(2, 12)
call add(g:r, Where())
call cursor(2, 12)
call add(g:r, Where())
call cursor(3, 1)
normal! 3zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=precedes:<,conceal:?,leadtab:·-»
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
call setline(1, ['  é  alpha', 'x gamma 日   	'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 12)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=nbsp:⍽,leadtab:..,nbsp:+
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
call setline(1, [' 	alpha	éx gamma betagamma ', '   	', '  gamma    alpha	beta    	beta  gamma   日    '])
let g:r = []
normal! gg0
call cursor(3, 2)
call add(g:r, Where())
call cursor(1, 5)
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
set list
set lcs=leadmultispace:..:,precedes:«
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
call setline(1, ['    beta gamma beta  beta  	', '  	é		x  gamma   日  	beta   é  beta  gamma   ', 'alpha 		alpha    ', 'alpha alpha '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(4, 30)
normal! 10zl
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=leadtab:..
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['     ', ' 	   '])
let g:r = []
normal! gg0
call cursor(2, 44)
call add(g:r, Where())
call cursor(2, 30)
normal! 3zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=extends:>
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
call setline(1, [' 	 	x    日		éx é 日   x    日   beta	日	gamma beta		 	 ', ' 	alpha		é  ', '  gammaé   gamma     日	x alpha  gamma    x   	'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(3, 30)
normal! 3zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=tab:\|-+,precedes:«,conceal:?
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
call setline(1, ['é    alpha		日		 		x	gamma	beta  日       gamma  ', ' alpha 		 	 '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 44)
call add(g:r, Where())
call cursor(2, 12)
normal! 10zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=precedes:<,lead:.
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  x     beta  beta	beta  	gamma x  		é 		gamma    ', 'é   é	alpha	gamma x	alpha   	', ' 	x  x ébeta        alpha   ', '    beta    x    gamma	 é		    alpha   beta   '])
let g:r = []
normal! gg0
call cursor(2, 12)
normal! 3zl
call add(g:r, Where())
call cursor(2, 2)
normal! 21zl
call add(g:r, Where())
call cursor(4, 44)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=eol:$,nbsp:+,extends:»,multispace:+-,precedes:«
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
call setline(1, [' 	    ', 'gamma ', '	é		日  x    '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call cursor(3, 44)
normal! 3zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=leadmultispace:..:,leadtab:..,nbsp:+
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	é   xalpha   	', ' 日            ', ' 	日  ', 'gamma gamma日 gamma é  日    x   beta     alpha '])
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=leadtab:·-»,eol:$,multispace:·,nbsp:+,extends:>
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
call setline(1, ['beta        ', '     	', '	日 alpha   xé   gamma gamma	      é   alpha		 '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
call cursor(3, 5)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=trail:~,nbsp:⍽
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' 	  '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 44)
normal! 3zl
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=tab:>-,leadtab:..,leadmultispace:>-,trail:-,conceal:?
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
call setline(1, ['beta	gamma		', '     	x beta  x  é		日		     	    gamma  beta		', 'gamma		           gamma  '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 30)
normal! 10zl
call add(g:r, Where())
call cursor(3, 5)
normal! 3zl
call add(g:r, Where())
call cursor(2, 30)
normal! 10zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=tab:»·,leadtab:..,tab:\|-+,extends:»,extends:>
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
call setline(1, [' alpha  		 		   égamma  x  x  gamma x  	  alpha '])
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 30)
normal! 10zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=lead:.,multispace:+-,eol:¶
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' 	beta	日	é	 	 x	   alpha		', 'alpha	alpha   ', ' alpha	', '	日  é é alpha 	'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(4, 30)
normal! 21zl
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=nbsp:+,extends:»
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' 日		x  alpha	  ', '  日	alpha    beta		 		   	 ', '  x'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 44)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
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
call setline(1, ['	beta       ', '日	x    '])
let g:r = []
normal! gg0
call cursor(2, 44)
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
call setline(1, ['  gamma gamma  betabeta	alpha 	 ', ' éx		  é   	', '        alpha  ', '  	beta   日    beta  日  '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(3, 12)
call add(g:r, Where())
call cursor(3, 2)
call add(g:r, Where())
call cursor(4, 44)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=precedes:«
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
call setline(1, ['alpha', ' 	   gamma		 	gamma beta  é		alpha  é gamma ', 'gamma '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=trail:-,multispace:+-,eol:¶,nbsp:+
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' 日 beta	   	 ', '  é         alpha  beta 日   x  gamma   é x	x   ', '	é		alphabeta	alpha x beta  	 		x  			  beta	  ', 'x  beta x	x		alpha  alphagamma x   é  日  beta 	 '])
let g:r = []
normal! gg0
call cursor(4, 2)
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
call cursor(2, 30)
call add(g:r, Where())
call cursor(2, 44)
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
call setline(1, ['	  é beta   beta		  alpha '])
let g:r = []
normal! gg0
call cursor(1, 30)
normal! 21zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=multispace:·,space:·
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['    alpha é	x  beta  alpha			日  beta  日日   			', ' 日	x	      	 ', '        é	'])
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
call setline(1, ['日 gammaalpha    		  gamma	    alpha		gamma   	', '	é  beta gamma   ', '    beta	x  '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 5)
call add(g:r, Where())
call cursor(3, 2)
call add(g:r, Where())
call cursor(3, 44)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=tab:<->
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	gamma   é   ', '     x	  x	'])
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
set list
set lcs=precedes:<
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
call setline(1, [' gamma			alpha   		gamma    beta  gamma   	  '])
let g:r = []
normal! gg0
call cursor(1, 44)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lcs=tab:>-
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
call setline(1, ['    é x   ', 'gamma', ' gamma    ', 'beta     '])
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
set list
set lcs=leadtab:..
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
call setline(1, [' alpha	gamma	 beta 日 é  beta	beta	beta beta   ', ' 	     ', '	  x  x	    x   gamma  	   '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(3, 5)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=extends:»
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	日	x 日 beta		 '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=leadmultispace:..:,tab:<->,eol:¶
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
call setline(1, ['    gamma   alpha     alpha	 ', '	x			'])
let g:r = []
normal! gg0
call cursor(2, 5)
normal! 10zl
call add(g:r, Where())
call cursor(2, 30)
normal! 10zl
call add(g:r, Where())
call cursor(2, 30)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=conceal:?,leadmultispace:..:
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	gammagamma   x    日 日 x    '])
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
set list
set lcs=precedes:«,tab:>-,eol:¶,leadmultispace:>-,space:·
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
call setline(1, [' é ', ' 	beta		é		    gamma		日   beta     日  日	alpha			', '       日日     alpha	é beta  ', '   	é	alphagamma日beta gamma    		gamma    é     '])
let g:r = []
normal! gg0
call cursor(4, 12)
normal! 3zl
call add(g:r, Where())
call cursor(3, 5)
normal! 21zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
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
call setline(1, ['	alpha  é '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 12)
normal! 3zl
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=conceal:?,tab:>-,leadmultispace:..:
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
call setline(1, ['	日  	'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 44)
normal! 10zl
call add(g:r, Where())
call cursor(1, 44)
normal! 10zl
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 44)
normal! 3zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=conceal:?,extends:>,eol:$
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  gamma   ', '  gamma    x		é  		alpha  ', ' é	 	 '])
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 2)
normal! 10zl
call add(g:r, Where())
call cursor(3, 30)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=multispace:·,conceal:?,nbsp:+,tab:<->,eol:$
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['     		x		alphaalpha	gamma    ', '	alpha   alphaé alpha     	 ', 'é	x		'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(3, 44)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(3, 30)
normal! 21zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=leadmultispace:..:,multispace:·,leadmultispace:>-,tab:>-,leadtab:..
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
call setline(1, ['  beta 	alpha x  é x   xbeta  日  日 é	gamma   ', '        beta		gamma	é	  é   alphaé x  xgamma   ', 'alpha '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 30)
call add(g:r, Where())
call cursor(2, 44)
normal! 21zl
call add(g:r, Where())
call cursor(2, 5)
normal! 3zl
call add(g:r, Where())
call cursor(2, 12)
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
call setline(1, [' 	beta  ', ' 	       x      x    		x	é   gamma  日 日   beta', ' beta	x   	', '     	xbeta	é é gamma  alpha	   x		é   gamma	'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(3, 30)
normal! 10zl
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
call cursor(4, 30)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=precedes:«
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
call setline(1, [' x x		gamma	 ', 'x		 		gamma        日		beta ', '  beta gamma  alpha       日       	   		日			', ' beta		       é alpha é  '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(4, 12)
normal! 21zl
call add(g:r, Where())
call cursor(2, 30)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=tab:>\ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' 	x ', '      é		', ' beta   alpha		é beta alpha			'])
let g:r = []
normal! gg0
call cursor(3, 5)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lcs=tab:>\ 
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' 	日 	é	   		é	alpha	gamma gamma		gamma		alpha '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 1)
normal! 10zl
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=eol:$,tab:\|-+,lead:.,trail:-,extends:»
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['    gammagamma x  alpha	日   ', 'x   日		é		  '])
let g:r = []
normal! gg0
call cursor(2, 12)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=tab:<->,multispace:·,trail:~,precedes:<,leadtab:·-»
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
call setline(1, [' x   	alpha 	', ' 	   ', '   	', ' 	x    日    alphaé 		 		x		 gammagamma		  	'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 1)
normal! 3zl
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
call cursor(3, 5)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=lead:.,eol:¶,multispace:+-,leadmultispace:>-
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gammabeta gamma	gamma	日		  '])
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 2)
normal! 21zl
call add(g:r, Where())
call cursor(1, 1)
normal! 21zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=conceal:?,tab:>\ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' 	gamma 日  	', ' beta beta 	', ' 	alpha     x gamma x  	'])
let g:r = []
normal! gg0
call cursor(3, 30)
normal! 21zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=leadtab:·-»,nbsp:+,precedes:«,leadmultispace:..:,space:·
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
call setline(1, ['  	日	é	x	日		', ' 	gamma   	', 'gamma		'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 30)
normal! 10zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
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
call setline(1, ['     	 '])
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
set list
set lcs=leadmultispace:..:,nbsp:+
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
call setline(1, ['   		 		alpha x 日		alpha	alpha	éx		é gamma gamma  '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=leadmultispace:>-,multispace:+-,extends:>,conceal:?,leadtab:..
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	 	日   é gamma   	alpha   é beta   	alpha  ', ' 	    x	   é  x	x  x		x	  	日  é  	xgammagamma 	', ' é		 '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 5)
normal! 21zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=nbsp:+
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
call setline(1, ['  x alpha	  gamma	gamma   beta	  gamma x		    	 '])
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=extends:»
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['     é		alpha		'])
let g:r = []
normal! gg0
call cursor(1, 1)
normal! 21zl
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=conceal:?,tab:>\ ,leadmultispace:..:,eol:¶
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
call setline(1, ['  日  日	 alpha      é gamma  ', '    gamma    alpha		 beta		 	 ', '    日  beta   日 alphabeta '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 44)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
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
call setline(1, ['           日     x  日  	beta 日		alpha gamma  	 ', 'é	   beta   é   	x x		日alpha	 	gamma   gamma	', 'alpha	', ' alpha   gamma   '])
let g:r = []
normal! gg0
call cursor(4, 2)
call add(g:r, Where())
call cursor(2, 5)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	é     日	 		    x beta	   '])
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=trail:~,multispace:+-,precedes:<,extends:»
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日 x	'])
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
set list
set lcs=lead:.,tab:<->,tab:»·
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
call setline(1, ['   日		é 日   x		 x  		         x        	日 ', 'beta alpha   xalpha  日   alpha x		alpha		  	  ', '  beta		 	   日		 		x  gamma     ', '    alpha         		alpha		日  é   x	alpha  	  '])
let g:r = []
normal! gg0
call cursor(2, 30)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=leadtab:·-»
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' 	é		  alpha	  ', '  ', '  é		日		 		gamma   x	alpha ', '    x         x	日  alpha beta  	  beta alpha     '])
let g:r = []
normal! gg0
call cursor(4, 44)
call add(g:r, Where())
call cursor(2, 44)
normal! 10zl
call add(g:r, Where())
call cursor(2, 5)
call add(g:r, Where())
call cursor(4, 12)
normal! 3zl
call add(g:r, Where())
let g:d = Win()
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
call setline(1, ['	gamma	gamma	     é	beta    alphagamma     ', ' alpha alpha gamma é		é		', ' beta gamma  		xgamma alpha     '])
let g:r = []
normal! gg0
call cursor(2, 12)
call add(g:r, Where())
call cursor(2, 12)
call add(g:r, Where())
call cursor(3, 44)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lcs=tab:>-,conceal:?,leadtab:..,leadmultispace:>-
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['    日	éalpha  ', '  	 		      日   x		日 é    ', '	x  gamma   	 ', '	é é		alpha		'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(3, 44)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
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
call setline(1, ['é		', '		     	alpha 	 ', 'alpha'])
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
call cursor(2, 2)
normal! 21zl
call add(g:r, Where())
call cursor(2, 30)
call add(g:r, Where())
call cursor(1, 1)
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
call setline(1, [' é	 ', '  beta       é alpha   é   	', 'alpha	x   é		beta	x    		x  alpha    alpha 	'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 12)
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=leadtab:·-»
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
call setline(1, [' é é 	gamma		 日		  é	xalpha   ', '	alpha		    gamma  x		gamma			'])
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
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	x      日  	日	x 	  beta é   gamma   betaé	  ', 'gamma   日    	gammaalpha   ', '日	x	日 alpha	'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 12)
call add(g:r, Where())
call cursor(1, 2)
normal! 3zl
call add(g:r, Where())
call cursor(3, 12)
normal! 21zl
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=leadtab:·-»
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['    é   gamma   x alpha		   gamma	é		     	', '	beta		gamma		 alpha		  x		gamma x	é		 	gamma		 ', ' x     x   gamma	x 日 日日    é    		x		  alpha		', '     gamma    '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(2, 12)
call add(g:r, Where())
call cursor(4, 30)
call add(g:r, Where())
call cursor(1, 30)
normal! 21zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=tab:>-,conceal:?,lead:.,space:·,leadmultispace:..:
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' é		日  gamma    		beta beta	beta   alpha	   x  	 '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 1)
normal! 3zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=eol:¶,eol:$,lead:.,tab:>\ 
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
call setline(1, [' gamma  beta  ', '  beta   beta		alpha é  beta', '	é       		日    beta日   日 gamma		  x alpha gamma '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(3, 44)
call add(g:r, Where())
call cursor(3, 2)
call add(g:r, Where())
call cursor(3, 1)
normal! 3zl
call add(g:r, Where())
call cursor(2, 12)
normal! 3zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=eol:$,tab:<->,lead:.,tab:»·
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
call setline(1, [' 	 x		é			日	beta	gamma 	        beta   日	beta  '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 5)
normal! 10zl
call add(g:r, Where())
let g:d = Win()
echo g:r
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
call setline(1, ['	alpha  '])
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 12)
normal! 21zl
call add(g:r, Where())
let g:d = Win()
echo g:r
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
call setline(1, [' alpha é  x 	  beta		  	', '  日		beta		  '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lcs=multispace:·,tab:»·,multispace:+-,space:·,extends:»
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
call setline(1, [' 	beta x   	', 'x	 gamma     alpha  日   ', 'é   ', 'gamma	éalpha  日	alphax    	 '])
let g:r = []
normal! gg0
call cursor(2, 44)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=leadmultispace:..:,conceal:?,tab:>\ ,nbsp:⍽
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
call setline(1, ['  alphabeta		', '	gamma			', '	beta		  '])
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
call cursor(2, 30)
normal! 3zl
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
call setline(1, [' 	beta   '])
let g:r = []
normal! gg0
call cursor(1, 5)
normal! 3zl
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lcs=lead:.
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x	 gamma é	beta é  gamma	gamma	é		日   alpha	', ' 日      beta é	  日	ébeta	'])
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(2, 5)
call add(g:r, Where())
call cursor(1, 2)
normal! 3zl
call add(g:r, Where())
call cursor(2, 12)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=multispace:+-,precedes:«,eol:$,tab:>\ ,trail:~
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['   日  alpha   x    beta    '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 30)
normal! 10zl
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
call setline(1, [' 日	 	  x    日		alpha   x		gamma日alpha  x    	', '  x  é	alpha   é  alpha  x	日    	beta   日  gamma     ', '    é	beta   		x   betaéé 日  é		 		      alpha    '])
let g:r = []
normal! gg0
call cursor(3, 5)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=conceal:?,eol:¶,tab:>\ 
set ts=3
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
call setline(1, ['beta	 	 '])
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 30)
normal! 3zl
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 12)
normal! 10zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=tab:»·
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['   gamma    	 '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 44)
normal! 10zl
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 2)
normal! 10zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lcs=leadmultispace:>-,lead:.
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
call setline(1, ['  	   gamma		日   alpha		gammaé	gamma é    alpha  ', '日		x    alpha   	 ', ' beta	 	alpha é é	alphabeta	  gammagamma	beta		', 'é		 	日  alpha		  '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(3, 5)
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
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  x  		alpha 	 ', '	日gamma  日     beta		alpha	', 'gamma		'])
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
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
call setline(1, ['     ', 'alpha   	 ', ' 	  	 ', '   é   alpha	 '])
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
set list
set lcs=eol:$,trail:-,precedes:«,trail:~,tab:>\ 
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
call setline(1, ['      ', '   é	  x  gamma		gamma  x   beta  beta alpha		 	 '])
let g:r = []
normal! gg0
call cursor(2, 30)
normal! 10zl
call add(g:r, Where())
call cursor(2, 44)
normal! 10zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, [' gammabeta         日  		 	 ', ' é		', '	é  é 日	    	 '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(3, 44)
normal! 21zl
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
call cursor(1, 44)
normal! 21zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=tab:>\ ,nbsp:⍽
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
call setline(1, ['     	x   xx		gamma日		 		gamma  	   	x	xalpha	 ', '    gamma  '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 5)
normal! 10zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=tab:\|-+,precedes:«,tab:<->,multispace:·,leadmultispace:>-
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	 	    	beta x alpha	gamma ', 'égamma		日 é 		日 	日  alpha	   日 x    alpha日  	', '	éx beta  		日 x é   日 é gammax beta  alpha ', '	日 	'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 12)
normal! 3zl
call add(g:r, Where())
call cursor(2, 12)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=tab:»·
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' é  			beta   		   	日		 	 ', '    日   gamma alpha xé	    '])
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=trail:~,lead:.,tab:\|-+,tab:>-,extends:»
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
call setline(1, ['            é   é 日beta		', '        gamma	  ', 'é x   gamma	é	alphabeta		 		  beta日		x x		é		  ', '	x  日  日	x 	'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(4, 1)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call cursor(2, 2)
normal! 10zl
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
call setline(1, ['     gamma		'])
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=eol:$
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
call setline(1, [' 	 日      '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 12)
normal! 3zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=leadtab:..,multispace:·,leadmultispace:..:,precedes:<
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['    gammagamma	   x alpha    		x  x    	gamma		', 'beta alpha x   		gamma		日 gamma gamma   x   x  	 '])
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=eol:¶,eol:$,extends:»,multispace:·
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
call setline(1, ['	   x 		  gamma	  		é    	 ', 'gamma		  ', '  x		  gamma  	日    x	gamma		', 'x beta	 é   x é	gamma 日é	gamma 日	日       x é	 	 '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 5)
normal! 3zl
call add(g:r, Where())
call cursor(3, 44)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=tab:>\ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  beta x   '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	 		x		alpha		alpha		日	 		   é   gamma   		beta 	', ' alpha		  gamma	    beta	', '	x x		x x		     gamma	gamma x日日   é  日日 gamma '])
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
call cursor(2, 30)
normal! 3zl
call add(g:r, Where())
call cursor(1, 2)
normal! 21zl
call add(g:r, Where())
call cursor(2, 12)
normal! 3zl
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
call setline(1, [' 日 é x		 		alpha	x   alpha x é  x	x beta    		', '  beta   x   	beta gamma   	 '])
let g:r = []
normal! gg0
call cursor(2, 2)
normal! 3zl
call add(g:r, Where())
call cursor(2, 12)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(2, 2)
normal! 21zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=conceal:?,space:·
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
call setline(1, ['alpha  日		日   alpha  beta  	', '  gammabeta     beta  		é	beta x    gamma		  '])
let g:r = []
normal! gg0
call cursor(1, 1)
normal! 10zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set rl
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
call setline(1, ['   	', ' 	alpha gamma 	alphagamma日é		gamma   alpha  gamma  ', '	gammaxgamma    日 éé	beta 	'])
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
call setline(1, ['alpha 		    gamma     		x  beta   alphabeta     ', 'alpha   beta	é   alpha 日  ', '     é   	   é gamma  beta     é	 	日  betaé	', ' 	x日 日	 		gamma beta x gamma	 '])
let g:r = []
normal! gg0
call cursor(1, 5)
normal! 21zl
call add(g:r, Where())
call cursor(2, 12)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
call cursor(2, 5)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=tab:<->,conceal:?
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
call setline(1, ['	alpha	 	 ', 'alpha  alpha ', 'gamma		'])
let g:r = []
normal! gg0
call cursor(1, 12)
normal! 3zl
call add(g:r, Where())
call cursor(3, 12)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['é	日 gamma          gammagamma	gamma éx   x		alpha 	', '  	é		alpha    '])
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
let g:d = Win()
echo g:r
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
call setline(1, [' 	é 日	é 	alpha		beta  		    		日 gamma		alpha	 	 ', ' 	é	é	alpha 	', '    beta  alpha	  é	é  é		   日      		    		  '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 12)
normal! 3zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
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
call setline(1, ['  gamma   ', '    gamma    	 '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=tab:>-,leadtab:..,space:·
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	é		 ', 'alpha	日    alpha   é  日 é alpha	alpha alpha	beta 	', ' 	 		 	 '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 30)
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
call cursor(2, 30)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=nbsp:+,leadmultispace:..:,nbsp:⍽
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
call setline(1, [' gamma		 		  ', ' alpha	alpha	 alphagamma     ', '     	 '])
let g:r = []
normal! gg0
call cursor(1, 30)
normal! 21zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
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
call setline(1, ['     éé日  alpha  日   beta beta    	gamma   ', '    日		beta  alpha	 alpha		   beta  x    日   ', ' 	 gamma	 	日   日		beta日beta beta  gamma日     	'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(3, 30)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=tab:<->,extends:»,space:·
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
call setline(1, [' beta   '])
let g:r = []
normal! gg0
call cursor(1, 2)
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
set list
set lcs=leadtab:·-»,multispace:·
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
call setline(1, ['    é alpha  gamma  	x beta  x é   日   	 alpha	  ', '  x alphaé	 ', '  		beta日		'])
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 5)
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
set lcs=extends:»,lead:.,eol:¶,space:·,nbsp:+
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
call setline(1, ['  x		', '	    日	  	', ' 日   x  日alpha alpha	beta		  ', '  alpha x		x  xgamma    alpha	 	 ébeta beta  	'])
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=space:·,tab:»·,tab:\|-+,leadtab:..
set nowrap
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
call setline(1, ['  	 ', '	 		gamma  x 	  alpha  日   '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 2)
normal! 10zl
call add(g:r, Where())
let g:d = Win()
echo g:r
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
call setline(1, ['     		alpha		é  		x gamma          x  x	 日   ', '    beta	gamma			', ' 	x	 ', 'é		gamma    gammaalpha日 beta  alpha  		 	日 '])
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(4, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=nbsp:⍽,conceal:?,tab:\|-+
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' gamma    gamma   alpha   alpha		alpha  alpha 	', '	x 日	  é 日		日       x   日   gamma  gamma   日  	', 'alpha  ', 'x x '])
let g:r = []
normal! gg0
call cursor(3, 30)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(4, 5)
normal! 3zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=space:·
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
call setline(1, ['	é		  ', ' 	beta  beta日beta   日     '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 44)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(2, 12)
normal! 3zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=leadtab:·-»,leadmultispace:>-,tab:>-,tab:»·,trail:-
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma é  		   x    		é   é  日		 	é  alpha   ', ' 日   x日  beta    gamma    	 ', ' x	    alpha		'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 44)
call add(g:r, Where())
call cursor(3, 1)
normal! 3zl
call add(g:r, Where())
call cursor(1, 30)
normal! 3zl
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=multispace:·,tab:>\ ,trail:-,leadtab:·-»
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
call setline(1, ['  日   x    日    beta	x gamma ', '  		alpha       	gamma		 	 '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 30)
normal! 3zl
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=nbsp:⍽,tab:<->,eol:¶,precedes:<
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['     beta alpha		日  gamma		'])
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=leadmultispace:>-,leadtab:..,multispace:·,conceal:?,tab:>-
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' beta   xbeta	alpha		é      '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 44)
normal! 21zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['          x	日é		 		beta	é		'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=precedes:<,trail:~,eol:$
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha	alpha		x é       gamma  alpha   gamma  	 	 ', '   	', '    alpha     é	   日beta	  '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 30)
call add(g:r, Where())
call cursor(3, 30)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set nowrap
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
call setline(1, ['é		 ', ' 	é beta 日 gamma	beta	    日 x		gamma		  日	   	 '])
let g:r = []
normal! gg0
call cursor(1, 44)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=trail:-,tab:\|-+,tab:>\ ,eol:¶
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
call setline(1, [' 	  éalpha   日	x alpha   ', '  alphagamma	  ', '  gamma  x   '])
let g:r = []
normal! gg0
call cursor(2, 12)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=multispace:+-,space:·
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
call setline(1, ['gamma  gamma		  ', 'gamma  	 	x gamma    	alpha 		  alpha        ', '	日 	é	beta 日		beta		gamma   ', ' 	alpha	'])
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(4, 2)
normal! 3zl
call add(g:r, Where())
call cursor(4, 30)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=leadtab:..,tab:>\ ,space:·,tab:»·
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
call setline(1, ['	 		'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 2)
normal! 10zl
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=lead:.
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
call setline(1, [' 	 	x		日		x  alpha		alpha 日   é beta日   x  é			', '日   ', 'beta       '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 5)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lcs=multispace:·,trail:~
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
call setline(1, ['    x é	x    beta	beta		beta  x		alpha  é  日	 	 ', ' 	x		日   alpha		  ', 'alpha   		     x 日  beta'])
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
set lcs=tab:»·,trail:-,tab:\|-+,conceal:?
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	   beta   日	  日 xbeta beta	 		beta	 	gamma	', ' 日	é x x		', '    	 '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 1)
normal! 10zl
call add(g:r, Where())
call cursor(3, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=conceal:?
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
call setline(1, ['gamma alpha x  		gamma   	', '   日 beta   '])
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
call setline(1, [' 	日   	 '])
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set ts=8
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
call setline(1, ['beta		 	 ', 'x   	 ', 'gamma	alpha	beta é x	日		 ', ' alpha  alphabeta  gamma  é    gammagamma gamma	 	 '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(4, 44)
normal! 21zl
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=eol:$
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
call setline(1, ['x 日  ', '  日		  ', '    ', ' x  日   x   é日  gamma   		alpha   日   日x		beta	'])
let g:r = []
normal! gg0
call cursor(4, 2)
normal! 21zl
call add(g:r, Where())
call cursor(3, 5)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=leadmultispace:>-,extends:»,leadmultispace:..:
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
call setline(1, ['	gamma x	é  ', '      ', '	日 alphaé   beta        	', '    日   		beta	xé	é  x alpha  x alpha	 		   '])
let g:r = []
normal! gg0
call cursor(4, 44)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=precedes:«
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	  	', '	 	  ', '    日 日	beta			'])
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
call cursor(3, 44)
call add(g:r, Where())
call cursor(2, 30)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=tab:<->,multispace:·,multispace:+-,leadmultispace:>-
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
call setline(1, ['      ', '    alpha 	'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 30)
normal! 3zl
call add(g:r, Where())
call cursor(2, 30)
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=multispace:·,precedes:<,leadtab:·-»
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
call setline(1, ['  x 	'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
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
set list
set lcs=multispace:·,extends:»,space:·,leadtab:..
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
call setline(1, ['	gamma é	  gamma beta		日   alphax    x alpha	  '])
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
set list
set lcs=extends:»,trail:-,leadtab:·-»,tab:>-
set ts=8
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
call setline(1, ['    日   gamma 	', 'x		日	beta      		beta     '])
let g:r = []
normal! gg0
call cursor(2, 30)
call add(g:r, Where())
call cursor(2, 12)
normal! 21zl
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
set list
set lcs=tab:\|-+,leadmultispace:..:,eol:¶,leadtab:·-»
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
call setline(1, [' é ', '     '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 12)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=extends:>,tab:\|-+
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
call setline(1, ['日 gammaé	 		  '])
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=tab:»·,leadmultispace:..:,extends:»,tab:>\ ,nbsp:+
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['    x 		', '  é	x gamma   ébeta   日x   '])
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
call setline(1, ['beta   ', 'gamma  gamma  日  alpha beta   	', ' 	日  '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(3, 44)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=precedes:<,conceal:?,leadtab:..,tab:\|-+,multispace:+-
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
call setline(1, [' 	é		  '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 12)
normal! 3zl
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=leadmultispace:>-,leadmultispace:..:,multispace:·,tab:>\ 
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
call setline(1, ['gamma	é	beta	 ', '  alpha é  x   alpha beta		x	日é	    日alpha  		  ', '      	     日 x  beta gamma			', ' beta      '])
let g:r = []
normal! gg0
call cursor(2, 30)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(4, 1)
normal! 21zl
call add(g:r, Where())
call cursor(1, 12)
normal! 21zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=eol:$,trail:~,tab:<->,extends:>,space:·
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
call setline(1, ['	    éé   é  	  beta      	beta    日  	gamma    ', '    ', 'gamma    	 ', ' beta   gamma   '])
let g:r = []
normal! gg0
call cursor(2, 44)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['	 日é   é x	alpha		  x x beta betagamma beta	'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 5)
normal! 10zl
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 5)
normal! 3zl
call add(g:r, Where())
call cursor(1, 2)
normal! 21zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=extends:»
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
call setline(1, ['  		日  é		', '日 gamma    		beta日日		alpha	', ' é	alpha é		', '	beta  alpha   '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(3, 30)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lcs=extends:>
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
call setline(1, ['	x   gamma 	xx	gammaé   alpha  gamma  beta    	 ', '	é	xx alpha  	 ', '       beta    x       é  é	 é   alpha 	', 'é		  日		é alpha  日  日   日		 beta		gamma    日 '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(2, 30)
normal! 10zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lcs=tab:>-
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
call setline(1, [' é ', ' x	 		é		é  '])
let g:r = []
normal! gg0
call cursor(2, 5)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
call cursor(2, 5)
normal! 3zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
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
call setline(1, [' é	      	 ', '	beta    beta		'])
let g:r = []
normal! gg0
call cursor(2, 5)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=nbsp:⍽,tab:»·,leadmultispace:..:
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
call setline(1, ['     x  	 		'])
let g:r = []
normal! gg0
call cursor(1, 1)
normal! 10zl
call add(g:r, Where())
call cursor(1, 44)
normal! 21zl
call add(g:r, Where())
call cursor(1, 44)
normal! 10zl
call add(g:r, Where())
call cursor(1, 30)
normal! 21zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=extends:»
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
call setline(1, [' 	éx日é    		  ', '  é 日  é   alpha		alpha   x		 		x  日日	gamma	 '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=nbsp:+,eol:$,lead:.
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
call setline(1, ['   	   gamma  	', ' 	beta  日   	é  		 x égamma  	 ', ' alpha		beta		 		   alpha beta   日	   é  alpha	', '	éx alpha	  '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 1)
normal! 3zl
call add(g:r, Where())
call cursor(3, 2)
call add(g:r, Where())
call cursor(3, 5)
normal! 3zl
call add(g:r, Where())
call cursor(3, 12)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=tab:\|-+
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
call setline(1, [' 		 	 '])
let g:r = []
normal! gg0
call cursor(1, 30)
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
call setline(1, [' beta    ', ' gamma     '])
let g:r = []
normal! gg0
call cursor(1, 5)
normal! 3zl
call add(g:r, Where())
call cursor(2, 5)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=conceal:?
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
call setline(1, ['    ', ' 	   alpha      beta alpha	x  alpha	beta  alpha	'])
let g:r = []
normal! gg0
call cursor(1, 30)
normal! 21zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lcs=tab:»·,extends:»,nbsp:⍽,precedes:<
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
call setline(1, [' 		 gamma x 		é    		alpha日 beta			é日 日 		 ', 'alpha	beta		', '     	 ', ' 	x		 '])
let g:r = []
normal! gg0
call cursor(4, 12)
normal! 21zl
call add(g:r, Where())
call cursor(4, 1)
call add(g:r, Where())
call cursor(3, 2)
normal! 21zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=leadtab:·-»,tab:\|-+,tab:>-,nbsp:⍽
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
call setline(1, ['       		alpha beta beta   ', ' alpha x gamma xgammax 日  日	  日	alpha     		  '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 5)
normal! 21zl
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(2, 44)
normal! 21zl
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
call setline(1, ['	é			xbeta 	 ', '        é	 		   beta	    é日  gamma	    beta   ', 'alpha  ', '  gamma  	 '])
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lcs=leadtab:·-»
set rl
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
call setline(1, ['    ', '    x			gamma	gamma  日	 	  ', '     x     ', 'é  x		  beta	 	 '])
let g:r = []
normal! gg0
call cursor(2, 30)
normal! 3zl
call add(g:r, Where())
call cursor(3, 2)
call add(g:r, Where())
call cursor(3, 12)
normal! 21zl
call add(g:r, Where())
call cursor(4, 12)
normal! 21zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=leadmultispace:..:,conceal:?,trail:-
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' beta	alpha   é  x 日	é		é   日 日  日  alpha   	 ', '    beta	日  	beta x   x 日		', ' 		é alpha	beta gamma	x   '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 12)
normal! 21zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta alpha		', ' 	gamma  gamma		x	   ébetaé		   x		alpha gamma  	 ', '   alpha       	   日 gamma ', 'alpha		gamma 日	日		x alpha 	 '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=precedes:«,tab:»·,nbsp:+,leadmultispace:>-,tab:\|-+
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
call setline(1, ['	     ', '    alpha x		é  alpha		beta   x   é gamma     ', ' 	beta		 		', 'alpha日    	 '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 44)
normal! 10zl
call add(g:r, Where())
call cursor(1, 2)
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
set list
set lcs=lead:.,tab:\|-+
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
call setline(1, ['  		gamma		gammaé	é	  beta'])
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=lead:.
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
call setline(1, ['éx   xgamma ', ' 	x  ', ' 	x  beta		', ' é     beta    	日  é		x    	 '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 1)
normal! 3zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=multispace:+-,leadmultispace:..:,nbsp:+,extends:»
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
call setline(1, [' beta    alpha	é	x   beta	x   alpha  x	beta  	 '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=extends:»,extends:>,eol:$,tab:<->
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta gamma	alpha gamma   '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 12)
normal! 3zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=tab:>\ ,lead:.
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
call setline(1, ['	é alpha		é		é gamma 日	beta	beta 日日  	gamma  '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 30)
normal! 3zl
call add(g:r, Where())
call cursor(1, 2)
normal! 3zl
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=precedes:«,leadtab:·-»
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
call setline(1, ['  x   	'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 2)
normal! 10zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=precedes:«,nbsp:+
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
call setline(1, [' 	alpha  		é		 alpha x	日'])
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=leadtab:..,precedes:«,leadtab:·-»,precedes:<
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' x	 	 ', '   			日	gamma  gamma 日	 x	   gamma  alpha     '])
let g:r = []
normal! gg0
call cursor(2, 1)
normal! 10zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=tab:>-,tab:»·,leadmultispace:..:
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha	 ', '	 beta x alpha    	 ', '  é      x		é   é betabeta'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(3, 12)
call add(g:r, Where())
call cursor(3, 5)
normal! 3zl
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
call cursor(2, 5)
normal! 21zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, [' beta 	 '])
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 5)
normal! 10zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=tab:<->
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日   '])
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=multispace:·,nbsp:+,precedes:«
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['é 日		日		   '])
let g:r = []
normal! gg0
call cursor(1, 1)
normal! 3zl
call add(g:r, Where())
call cursor(1, 5)
normal! 21zl
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=precedes:<
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  beta					'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
let g:d = Win()
echo g:r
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
call setline(1, ['	gamma		gamma beta日		   x   x  	  beta  x  gamma	  ', '日    		日  alpha		alpha   ', '  x		x		é			', '	日  日	x  x gamma      alpha		'])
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
set list
set lcs=leadtab:..,space:·,precedes:«,extends:»
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' 		   日	', '    é beta日	 	日		x		beta 	'])
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=tab:>\ ,extends:»,leadmultispace:..:,nbsp:⍽,trail:-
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
call setline(1, ['日 x   beta	日         alpha      é é é 日x日		 	 ', '    		é 	   gamma		   x  '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 2)
normal! 10zl
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 44)
normal! 3zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set nowrap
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
call setline(1, ['     		x  gamma  gamma  ', '			x	é		beta    日é beta ', ' alpha      é   beta   		       é  	x   beta		  ', 'alpha    	 '])
let g:r = []
normal! gg0
call cursor(3, 12)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=trail:-,leadtab:·-»,leadmultispace:>-,tab:\|-+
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
call setline(1, ['  gammabeta		alpha é     é gamma     beta  gamma		  ', '	  	beta     gamma  éx	', ' 	é	   alpha	  é	alpha		beta  é      alpha	  '])
let g:r = []
normal! gg0
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 2)
normal! 21zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=tab:>-,leadtab:·-»,tab:>\ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 1)
normal! 21zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['     		beta   é  x   日	beta  betagamma  gamma		 '])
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
call cursor(1, 5)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=tab:<->
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' 	x   alpha gamma    	  x	alpha		alpha	é		é   ', '  gamma   beta	alphaalpha		 ', '   日		gamma   x    gamma	beta	日		日   beta		alpha 	'])
let g:r = []
normal! gg0
call cursor(2, 12)
call add(g:r, Where())
call cursor(2, 12)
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
call setline(1, ['     				'])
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
call setline(1, ['      alpha日  		  alpha   日 		é	日  alpha       ', '	xgamma		日   ', ' 日			gamma beta 日  	beta gamma beta	betaé 日alpha  '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 30)
call add(g:r, Where())
call cursor(3, 12)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=leadmultispace:>-,trail:~,leadtab:·-»,tab:>-,space:·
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
call setline(1, ['    日    beta               alpha	beta	beta   '])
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
set list
set lcs=leadtab:..,trail:-,leadmultispace:>-
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha		 '])
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=space:·
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['   	', '     é		alpha   ', '	日		é  é   日  alpha	   		alpha  日 gamma日			 	 '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 44)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=extends:>,nbsp:+,tab:>-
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
call setline(1, [' beta   x   beta		gamma   '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 2)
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
call setline(1, ['	gamma   alpha  日日  alpha  gamma		gamma  é   	', '    		alpha   ', '	  ', '日  '])
let g:r = []
normal! gg0
call cursor(2, 30)
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
call cursor(4, 44)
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
call setline(1, ['	beta 	alpha 	 ', ' gamma		 alpha		 	 ', '  x x		 		 '])
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(2, 12)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=leadtab:..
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
call setline(1, ['    	       beta  		   alpha	betabeta  		   ', ' 	gamma gamma  '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 1)
normal! 21zl
call add(g:r, Where())
call cursor(2, 30)
normal! 21zl
call add(g:r, Where())
call cursor(2, 2)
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
call setline(1, ['     	 ', '  日	 		   		  é  日  é    	 '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 5)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 30)
normal! 3zl
call add(g:r, Where())
call cursor(2, 30)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lcs=tab:\|-+,conceal:?,nbsp:⍽,tab:>\ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['   		    x   gamma	 		x    	 ', '    gamma beta	beta  日  gamma  日gamma  alpha   ', ' 	é gamma  	 ', '   x		gammabeta		é	  x alpha	'])
let g:r = []
normal! gg0
call cursor(3, 5)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(3, 12)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=trail:~,extends:»
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['     '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 44)
normal! 21zl
call add(g:r, Where())
call cursor(1, 2)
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
call setline(1, ['  é   é 	éalpha  gamma		   日 beta	   gamma gamma	', ' beta alpha    x	   é     	', '	gamma   	 '])
let g:r = []
normal! gg0
call cursor(2, 12)
call add(g:r, Where())
call cursor(2, 30)
normal! 10zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=lead:.
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' 	  x		alphax	  é gamma gammaé  gamma		x   x '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=leadtab:·-»,precedes:<,extends:»,lead:.
set ts=2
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
call setline(1, [' é é 日   日	日     gamma		gamma  gamma	日   x		    	', '日	beta  beta   ', ' gamma		x   beta   x	beta'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 2)
normal! 21zl
call add(g:r, Where())
call cursor(1, 1)
normal! 10zl
call add(g:r, Where())
call cursor(2, 12)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=conceal:?,leadtab:·-»,leadmultispace:..:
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
call setline(1, ['      日	alpha  alpha  beta  	 ', '     '])
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(2, 5)
normal! 10zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=precedes:<
set nowrap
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
call setline(1, [' 	 		gamma  '])
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=leadtab:..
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
call setline(1, ['    ', 'betagamma日	日beta alpha	xbeta   	 '])
let g:r = []
normal! gg0
call cursor(2, 30)
call add(g:r, Where())
call cursor(1, 5)
normal! 3zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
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
call setline(1, ['    ', '          é		日 gamma beta  日		alpha	x     x	x	', 'x		alpha   betabeta       	', ' 	alpha  beta  x x	alpha		 	alpha     x        '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 30)
call add(g:r, Where())
call cursor(3, 30)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=precedes:«,nbsp:⍽,tab:»·,multispace:·,lead:.
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  日  	', '    beta	gamma	gamma   alpha	日  alpha 	  x		', ' alpha beta   ', '	日 x   é   gamma   x 	 '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(4, 2)
normal! 3zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=trail:~,eol:$
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	é	beta	é		 		é  alpha	日    '])
let g:r = []
normal! gg0
call cursor(1, 1)
normal! 21zl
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
call setline(1, ['        gamma   	', ' 	alpha		  	'])
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=trail:~,leadmultispace:>-,lead:.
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
call setline(1, ['	alpha	  日  日  é   		é beta		 	 ', '   	', ' 	é		x  alpha       x		      ', ' x  beta  		é		gamma	é 			  '])
let g:r = []
normal! gg0
call cursor(4, 2)
normal! 3zl
call add(g:r, Where())
call cursor(4, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=multispace:+-,eol:¶
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['    日		beta  é	   x gamma   ', ' 		x 日       '])
let g:r = []
normal! gg0
call cursor(2, 5)
call add(g:r, Where())
call cursor(1, 30)
normal! 3zl
call add(g:r, Where())
call cursor(2, 12)
normal! 3zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=trail:-,precedes:«,multispace:·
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
call setline(1, ['    alpha   é	 		beta		é  alphagamma  	gamma		 ', '  		gamma		gamma 		日  beta		 	 '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 5)
normal! 3zl
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
call cursor(2, 12)
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=trail:-,trail:~,tab:\|-+,extends:>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta   gamma  ', '    日 gamma alpha			   '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 30)
normal! 10zl
call add(g:r, Where())
call cursor(2, 12)
normal! 21zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, [' alpha    	  ', 'x 日 '])
let g:r = []
normal! gg0
call cursor(2, 44)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(2, 5)
normal! 3zl
call add(g:r, Where())
call cursor(2, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=precedes:<,extends:>,conceal:?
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
call setline(1, ['é beta		', 'gamma  ', '	beta		日  beta     alpha		', 'x é   	beta	日 x   日 		gamma		é gamma beta   	'])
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
set list
set lcs=multispace:·
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['      ', '    gamma日  beta日 gamma  			'])
let g:r = []
normal! gg0
call cursor(2, 2)
normal! 10zl
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
let g:d = Win()
echo g:r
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
call setline(1, ['	gamma 	', '      gamma  	 '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
call cursor(2, 5)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=eol:$,tab:>-,multispace:·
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
call setline(1, [' gamma ', '  beta   日	    betax  x 日 ', ' 	beta		'])
let g:r = []
normal! gg0
call cursor(3, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=conceal:?
set nowrap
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
call setline(1, [' 	      ', ' alpha	é	x	日		日		alphaé     beta alpha	日		gamma		', ' ébeta    ', '      alpha             	 '])
let g:r = []
normal! gg0
call cursor(4, 30)
call add(g:r, Where())
call cursor(4, 12)
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=lead:.,nbsp:⍽,eol:$,leadtab:·-»,tab:>\ 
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
call setline(1, ['	alpha	 	 ', '	gamma      beta		alpha  '])
let g:r = []
normal! gg0
call cursor(1, 12)
normal! 10zl
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=multispace:+-
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta 日		 é	日		alpha   gamma betabeta	 	é	      '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 30)
normal! 10zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=conceal:?
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  alpha		gamma   日			日		alpha    beta x	 é		', '     ', '	 é  日   x   alphaalpha		  alphabeta gamma 日 ', ' 	   	'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(2, 30)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(3, 5)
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
call setline(1, ['alpha    	日  		x	x  日	xbeta   x alpha       '])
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
call setline(1, [' beta  gamma		gamma	      ', '	gamma		beta	alpha  alpha	é xgamma  gammagamma ', ' 	gamma		gamma		  	beta  ', ' 日  x   x		é 日 é	alpha é		alpha gamma		beta		 '])
let g:r = []
normal! gg0
call cursor(4, 1)
call add(g:r, Where())
call cursor(4, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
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
call setline(1, ['  é x é		        gamma x gammabeta	gamma	é日  	 ', ' 	beta   '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 1)
normal! 21zl
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=tab:<->,eol:¶,leadtab:..,leadmultispace:>-,leadmultispace:..:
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
call setline(1, ['日	é  gamma beta		日 alpha     ', 'gamma  日 alpha     alpha  	 ', '    alpha		gamma  日  日 beta  beta	日	alpha 	x	  ', ' 日     alpha  '])
let g:r = []
normal! gg0
call cursor(4, 1)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=nbsp:⍽,extends:»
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
call setline(1, ['   ', 'gamma  '])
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
call setline(1, ['xbetaalpha', ' alpha '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(2, 1)
normal! 3zl
call add(g:r, Where())
call cursor(2, 5)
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
call setline(1, ['日   beta日日 	', 'alpha  alpha beta 日	beta     beta		日		 x	x 	', 'é		日 x  x alpha 		gamma    	xx é  	gamma  alpha  '])
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
call cursor(2, 1)
normal! 10zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=precedes:«,nbsp:⍽,trail:~,multispace:·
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
call setline(1, [' x	 	 ', '日  日 alpha          	x  x   gamma é   alpha     ', '	日     ', 'beta alpha		gamma x x日	  	 '])
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
call cursor(3, 30)
call add(g:r, Where())
let g:d = Win()
echo g:r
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
call setline(1, ['      ', '	é x beta   ', '     x日		 x  é	 x		alpha   gamma   é  éalpha', ' 		alpha		 		beta beta	日  betaalpha 日   ébeta     '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(4, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=precedes:«,multispace:+-,tab:>\ ,trail:~,eol:¶
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['      日  alpha	beta beta  	', ' 	gamma  alphax	 		éalpha  x       		    	gamma	  '])
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
call cursor(1, 2)
normal! 21zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lcs=extends:»,tab:<->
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
call setline(1, ['alpha   	', '        alpha  x    		日  日 gamma     beta  '])
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(2, 12)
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
call setline(1, ['  x   beta	日 日  alpha	   '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 5)
normal! 3zl
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=multispace:+-,tab:»·,extends:>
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
call setline(1, ['  					 ', '		'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 1)
call add(g:r, Where())
call cursor(2, 5)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=extends:»,tab:»·,space:·,tab:>-,eol:¶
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
call setline(1, ['é	alpha		alpha   alphagamma	  ', '    alpha		    é  			  alpha  x		日	gamma	gamma	  ', '  x	 '])
let g:r = []
normal! gg0
call cursor(2, 44)
call add(g:r, Where())
call cursor(2, 2)
normal! 3zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=eol:$
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  		gamma     ', '  x 日	日      alpha		  x  ', ' 	beta			日      x	 		x   alpha 	gammagamma   '])
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(3, 12)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=extends:>,leadtab:·-»,nbsp:⍽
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
call setline(1, [' 日é   ', ' 	 ', '    ', '  gammax    '])
let g:r = []
normal! gg0
call cursor(4, 30)
call add(g:r, Where())
call cursor(1, 1)
normal! 21zl
call add(g:r, Where())
call cursor(2, 2)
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
call setline(1, ['  é  	beta   日    alpha 日日  é   xgamma       	 ', '       日		      日     日   ', '    beta    '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 1)
normal! 21zl
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
call cursor(1, 1)
normal! 10zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=leadtab:·-»,space:·,trail:-,multispace:+-,leadmultispace:>-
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
call setline(1, ['	 		 '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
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
call setline(1, ['	 		beta    ', '	 		', '  beta    日		x  gammaéalpha  x	beta gamma    ', ' 	日		beta  beta alpha     	'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 44)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=tab:<->,multispace:+-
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
call setline(1, [' éalpha  	 	 '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 1)
normal! 3zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=nbsp:+,leadtab:·-»,trail:-
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta		x   '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 44)
normal! 3zl
call add(g:r, Where())
let g:d = Win()
echo g:r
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
call setline(1, ['x  alpha 日 ', '  beta gamma  betagamma			'])
let g:r = []
normal! gg0
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=precedes:<,extends:>,leadtab:..
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  x	', ' 	gamma  日  日	gamma       	 '])
let g:r = []
normal! gg0
call cursor(2, 2)
normal! 21zl
call add(g:r, Where())
call cursor(2, 12)
call add(g:r, Where())
call cursor(2, 5)
call add(g:r, Where())
call cursor(1, 30)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=tab:>\ 
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  		beta			', '    x		gamma ', 'beta	gamma   é		   gamma		gamma	alpha		x   日  '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(2, 1)
normal! 21zl
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=trail:-,multispace:+-,leadtab:·-»,eol:$,precedes:<
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' 	  	 ', '   ', ' beta   x beta    	x		x é    '])
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
call cursor(2, 2)
normal! 21zl
call add(g:r, Where())
call cursor(3, 12)
normal! 3zl
call add(g:r, Where())
call cursor(2, 30)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=extends:»,leadmultispace:>-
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
call setline(1, ['  beta  日   ', '    日x gamma		gamma  é   alphagamma	beta alpha ', 'x alpha		gamma		beta x    gamma     gamma    '])
let g:r = []
normal! gg0
call cursor(2, 1)
normal! 10zl
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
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
call setline(1, [' 	beta	x 日   ', ' 	x      alpha  		é		x  日   x  é	beta  beta	', '日	 	alpha  日				日		alpha  beta    x gamma   ', ' 	gamma   x   x	beta	beta   '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(4, 12)
call add(g:r, Where())
call cursor(2, 30)
call add(g:r, Where())
call cursor(3, 44)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lcs=eol:¶,multispace:+-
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
call setline(1, [' 	é	x  gamma   alpha	日    éalpha  gamma	   	'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 5)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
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
call setline(1, ['  beta 日     ', '	beta	 alpha	'])
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 12)
normal! 3zl
call add(g:r, Where())
call cursor(2, 12)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=tab:>\ ,extends:»,precedes:<,leadmultispace:..:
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
call setline(1, [' 	é  é		 	', '    ', 'gamma   	日 é		日     日	x   	日 é   alpha		é    ', ' 	日  beta		beta	é		é alpha		alpha	  gamma    '])
let g:r = []
normal! gg0
call cursor(3, 5)
call add(g:r, Where())
call cursor(2, 44)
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
call setline(1, [' 	betagamma  	beta   alpha  ', '    alpha   		alpha    日  '])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 5)
call add(g:r, Where())
call cursor(1, 12)
normal! 3zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=precedes:<,extends:»
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  é	beta      beta  alpha	x   		日   gammagamma  	 ', '    gamma    	 ', '  é   alpha	alpha betaé	 	 '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
call cursor(3, 5)
call add(g:r, Where())
call cursor(3, 12)
call add(g:r, Where())
call cursor(3, 2)
normal! 3zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=eol:¶,leadtab:..
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta		gamma		 日 x 		  é beta gamma 	x é		alpha			'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 30)
normal! 21zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lcs=tab:»·,trail:~,leadmultispace:..:,tab:>\ ,multispace:·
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
call setline(1, ['	  alpha   alpha alpha	x  	   é		é 日  	 	', ' é	日	 			beta   beta x    '])
let g:r = []
normal! gg0
call cursor(2, 44)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' x		gammabeta  日 é     x		 	    gamma	é	     '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 12)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 44)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=tab:>-,trail:~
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
call setline(1, ['			 日  x xbeta     x 	'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 2)
call add(g:r, Where())
call cursor(1, 5)
normal! 21zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lcs=multispace:·,tab:<->
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha		gamma		gamma é beta   	', ' é  	 ', ' 	 gamma  ', '    '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(3, 5)
normal! 10zl
call add(g:r, Where())
call cursor(1, 30)
normal! 21zl
call add(g:r, Where())
call cursor(3, 2)
call add(g:r, Where())
call cursor(2, 5)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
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
call setline(1, [' 			alpha	é   é  beta é  ', '    alpha 日 	 		beta	日  beta 	'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(1, 44)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lcs=nbsp:+,leadmultispace:>-,multispace:·,conceal:?,nbsp:⍽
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
call setline(1, [' 	        x		alpha  	 		x	', ' é		日  	gamma		 		alpha		é	x 日 alpha   		x     	', ' beta x		  x      	   		é é	beta	 alpha 		 alpha		', ' beta gamma'])
vsplit
vertical resize 20
let g:r = []
normal! gg0
call cursor(3, 1)
normal! 10zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set lcs=precedes:<,lead:.
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['    日   		', ' 	 		    alpha ', '     		gamma alpha	beta   日	éalpha 		beta	gamma  ', ' 	alpha '])
let g:r = []
normal! gg0
call cursor(1, 44)
call add(g:r, Where())
call cursor(3, 30)
normal! 10zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=eol:$,space:·,trail:~
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' 	 		 	 ', ' 	alphaalpha  	'])
let g:r = []
normal! gg0
call cursor(2, 44)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
call cursor(1, 12)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=lead:.,tab:>-,leadtab:·-»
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
call setline(1, ['ébeta	', '   x日  日	   ', ' 	  gamma    ', '  gamma  '])
let g:r = []
normal! gg0
call cursor(2, 2)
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
set list
set lcs=extends:>,precedes:«,nbsp:+
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日    	x		x x   beta    é  	 ', '   日	  x   x gamma   	alpha  	', ' 	é  '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
call cursor(3, 1)
call add(g:r, Where())
call cursor(2, 30)
call add(g:r, Where())
call cursor(2, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=tab:<->,tab:\|-+
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' 	alpha  gamma      alpha   x gamma		 gamma日    ', '	beta		alphagamma 日   gamma		日   gamma      日 ', '    	', ' 	日  日 日   alpha x  	é x 日 alpha   日   gamma   	'])
let g:r = []
normal! gg0
call cursor(2, 2)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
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
call setline(1, ['  日		', 'beta		', ' 	alpha	x		xxgammax日		gamma         		 		     '])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 30)
call add(g:r, Where())
call cursor(2, 30)
call add(g:r, Where())
call cursor(2, 44)
call add(g:r, Where())
call cursor(1, 1)
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set lcs=tab:»·,tab:\|-+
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
call setline(1, [' alpha	alpha ', '      é		é  		alpha      é x beta	gammaalpha   '])
let g:r = []
normal! gg0
call cursor(2, 12)
normal! 10zl
call add(g:r, Where())
call cursor(2, 44)
normal! 3zl
call add(g:r, Where())
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=conceal:?
hi NonText ctermfg=5 guifg=#ff00ff
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	 beta	 日      beta		é ', '    gamma beta 		alpha   alpha  gamma 日		é beta ', '日alphaé   x   alpha	x     '])
let g:r = []
normal! gg0
silent execute "normal! /" . '[ ][ ]' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=lead:.,multispace:+-,tab:>-,conceal:?
hi NonText ctermfg=5 guifg=#ff00ff
set rl
hi Whitespace ctermbg=3 guibg=#ffff00
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['       日      beta		gamma  	 ', ' 	beta    日日 betaé  x	beta x   é  beta	  é   	 ', '  x	beta alpha	é		日		é			'])
let g:r = []
normal! gg0
silent execute "normal! /" . '[^ ]' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=eol:$
hi NonText ctermfg=5 guifg=#ff00ff
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  beta x			', '  	beta gamma  		日	     	 ', ' gamma x é   '])
let g:r = []
normal! gg0
silent execute "normal! /" . '[ \t]' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=space:·
hi Search ctermbg=1 guibg=#ff0000
set cul
set nowrap
hi NonText ctermfg=5 guifg=#ff00ff
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['     		    	', ' 	alpha betabeta       é	日 xgamma	日	alpha x   	 ', ' 		  beta   '])
let g:r = []
normal! gg0
silent execute "normal! /" . 'a' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=tab:>\ ,eol:$,nbsp:⍽,leadtab:·-»
hi Whitespace ctermbg=3 guibg=#ffff00
hi NonText ctermfg=5 guifg=#ff00ff
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  日 beta 	', '	x  	   gamma   ', '    é  	日	 	 '])
let g:r = []
normal! gg0
silent execute "normal! /" . '[ \t]' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=precedes:<,precedes:«
hi Whitespace ctermbg=3 guibg=#ffff00
set nowrap
set cul
hi NonText ctermfg=5 guifg=#ff00ff
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  	gamma    	 ', '        	  beta	beta	beta éx alpha	alphaé x   	', '	é  	 	gamma   		日  é	beta		'])
let g:r = []
normal! gg0
silent execute "normal! /" . '[ ][ ]' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=leadtab:..,space:·,tab:<->
hi Search ctermbg=1 guibg=#ff0000
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	  alpha  éalpha      beta   gamma		          ', ' 	        ', '	x		 		gamma	gamma beta		   	   		é alpha gamma	'])
let g:r = []
normal! gg0
silent execute "normal! /" . '[ ][ ]' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=leadtab:·-»,tab:\|-+
set nu
hi SpecialKey cterm=bold ctermfg=6 guifg=#00ffff
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['   alpha  	', '	x		beta  	', '    x   betax   		       x beta  é		beta     '])
let g:r = []
normal! gg0
silent execute "normal! /" . '[ ][ ]' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=multispace:+-,precedes:«
set nowrap
hi Whitespace ctermbg=3 guibg=#ffff00
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  alpha		日     ', '  xé beta   ', '	  x beta		'])
let g:r = []
normal! gg0
silent execute "normal! /" . '[^ \t]' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=nbsp:⍽,multispace:+-,nbsp:+,leadtab:·-»
hi Whitespace ctermbg=3 guibg=#ffff00
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' alpha				      é     é 日	alpha  		beta   ', '   	   x      		beta		gamma		', 'gamma日		gamma x x    	alpha	'])
let g:r = []
normal! gg0
silent execute "normal! /" . '.$' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=space:·
set rl
hi SpecialKey cterm=bold ctermfg=6 guifg=#00ffff
hi Search ctermbg=1 guibg=#ff0000
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' alpha  alpha  		日		é		x   alpha x  日		日 		 	', '     日gamma    beta 				', '    gamma		日	x   		 alpha	'])
let g:r = []
normal! gg0
silent execute "normal! /" . '[^ \t]' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=tab:>-,nbsp:⍽,conceal:?
hi Whitespace ctermbg=3 guibg=#ffff00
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
call setline(1, ['     	日		 beta   x   日  日é alpha	alpha  gamma	 	 ', '  x   é  é 	', '  		beta		日     		   beta		 	 '])
let g:r = []
normal! gg0
silent execute "normal! /" . '[^ \t]' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=eol:¶,tab:»·,conceal:?,space:·
set nu
hi NonText ctermfg=5 guifg=#ff00ff
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	x   gamma  ', '			    ', '	日x	gamma é beta   beta日 alpha   beta  x  日 	  '])
let g:r = []
normal! gg0
silent execute "normal! /" . '[ \t]' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=nbsp:+,extends:>
hi SpecialKey cterm=bold ctermfg=6 guifg=#00ffff
hi Search ctermbg=1 guibg=#ff0000
hi Whitespace ctermbg=3 guibg=#ffff00
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta	     beta 日 beta		gamma  	 ', '		日	 日x   日    alpha   ', ' beta é 	日  xéé   é  beta   x		beta 日x  		日 		'])
let g:r = []
normal! gg0
silent execute "normal! /" . '[ ][ ]' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=tab:>-,tab:»·,eol:¶,multispace:+-
hi Search ctermbg=1 guibg=#ff0000
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' 	日 é    gamma   é	     gamma   beta	é    ', '	gammaé      x	gamma   alpha		日 gamma   é     ', '        alpha日				 x	日   '])
let g:r = []
normal! gg0
silent execute "normal! /" . '.' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=tab:<->,nbsp:⍽,leadmultispace:>-
set cul
set nu
hi NonText ctermfg=5 guifg=#ff00ff
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['     	    		beta		日   é       é  alpha 日gamma  ', ' 	     é     日		é	alpha   beta   beta    	x		', '      gamma		alpha   x 日		 '])
let g:r = []
normal! gg0
silent execute "normal! /" . 'a' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=tab:>\ ,multispace:·
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['         		gamma  gamma 日	x 日   日日   日 beta	', '    x   gamma  beta  x     ', ' beta  日    '])
let g:r = []
normal! gg0
silent execute "normal! /" . '[ ][ ]' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=nbsp:⍽,multispace:·,precedes:«,trail:~
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['    alpha é   gamma  alpha   ', '	  alpha    ', '	 	x         '])
let g:r = []
normal! gg0
silent execute "normal! /" . '' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=extends:»
hi SpecialKey cterm=bold ctermfg=6 guifg=#00ffff
hi Search ctermbg=1 guibg=#ff0000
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
call setline(1, ['é  é     beta		 	    日 日alpha		', '      gamma alpha	é   é	 	alpha		x alpha  日		', '  x 日		x	 	gamma beta beta   	'])
let g:r = []
normal! gg0
silent execute "normal! /" . '.$' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=eol:$,leadtab:..
set cul
hi NonText ctermfg=5 guifg=#ff00ff
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	   x    日  日é x   gamma	', ' 	alpha  beta		   gamma  	', ' 	beta gamma beta		beta 日   '])
let g:r = []
normal! gg0
silent execute "normal! /" . '\t' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=tab:>-,tab:<->
hi Search ctermbg=1 guibg=#ff0000
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['    日   x		   日	日  日	  	', '	gamma alpha  ', '	beta 		  '])
let g:r = []
normal! gg0
silent execute "normal! /" . '.' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=lead:.,nbsp:⍽,leadtab:·-»,space:·,extends:»
set nowrap
hi Search ctermbg=1 guibg=#ff0000
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	gamma	é 		beta  betaé		日  ', ' 	gamma gamma	  ', 'gamma   gamma	beta		       		日  gamma	x  xalpha  '])
let g:r = []
normal! gg0
silent execute "normal! /" . '[ ][ ]' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=eol:$,nbsp:⍽,tab:>\ ,extends:>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  gamma         beta	     ', ' alpha    	é		    	日  x    		x			beta		é      	 ', '  		日   x		x		 		 		x   x   '])
let g:r = []
normal! gg0
silent execute "normal! /" . 'a' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=eol:¶,multispace:+-,space:·,extends:»,conceal:?
hi SpecialKey cterm=bold ctermfg=6 guifg=#00ffff
hi Search ctermbg=1 guibg=#ff0000
set cul
hi NonText ctermfg=5 guifg=#ff00ff
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['      gamma	  ', 'alpha gamma		', ' 日beta           x alpha    '])
let g:r = []
normal! gg0
silent execute "normal! /" . '.$' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=leadmultispace:..:,space:·
hi NonText ctermfg=5 guifg=#ff00ff
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha   éé  gamma é    		', 'gammax   日  beta    éx  			', ' 	é    x   '])
let g:r = []
normal! gg0
silent execute "normal! /" . '.' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=tab:\|-+
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['betaalpha	日   x	gamma		日	alpha  betax  		gamma			', ' 	alpha		日  beta     		日    	betabeta   日	日		 ', ' 	  betabeta日é   alpha		beta  x alpha    é 	'])
let g:r = []
normal! gg0
silent execute "normal! /" . '[ \t]' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=eol:¶
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['   日   日   x é   x gamma   ', '       gamma alpha       ', '   betabeta	x	 		日   		x  '])
let g:r = []
normal! gg0
silent execute "normal! /" . '[^ \t]' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=tab:>-,leadmultispace:..:,eol:¶,leadtab:·-»
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' 	  beta		x  	gamma	gamma ', '	alpha alpha	 ', '  beta x		é  x	 	x日		x beta	gamma	é	x日 日 é  日		 '])
let g:r = []
normal! gg0
silent execute "normal! /" . '' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=precedes:<
hi SpecialKey cterm=bold ctermfg=6 guifg=#00ffff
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
call setline(1, [' 	alpha     	 ', '   beta	alpha   é    	beta', '   alpha  x  	beta   gamma 	'])
let g:r = []
normal! gg0
silent execute "normal! /" . '' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=multispace:+-
hi NonText ctermfg=5 guifg=#ff00ff
hi Search ctermbg=1 guibg=#ff0000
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
call setline(1, [' 	 beta		x gamma		beta       ', '    ébetax      beta alpha  		x  	    é	日		', '  日	alphaé	alpha  beta	   x  gamma é      gamma   '])
let g:r = []
normal! gg0
silent execute "normal! /" . '.$' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=leadmultispace:>-,trail:~,space:·,tab:>\ ,lead:.
hi NonText ctermfg=5 guifg=#ff00ff
hi Search ctermbg=1 guibg=#ff0000
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['    beta   ', 'alpha alpha  ', '    alpha  		    alpha   x  x alpha		é		 		'])
let g:r = []
normal! gg0
silent execute "normal! /" . 'a' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=leadtab:..,leadmultispace:>-,trail:~,precedes:«
set rl
set nu
hi Search ctermbg=1 guibg=#ff0000
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  beta	gamma  ', 'x beta	 		日 é	   gamma	 		é   alpha	   x ', '	gamma      	日 alpha  gammaalphabeta 日 x  é			'])
let g:r = []
normal! gg0
silent execute "normal! /" . 'a' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=leadmultispace:>-
hi Whitespace ctermbg=3 guibg=#ffff00
hi Search ctermbg=1 guibg=#ff0000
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
call setline(1, ['    日		beta   alpha alpha 	', '  beta     gamma		日    x é		  x     beta	alpha    ', '   	alpha	alpha gamma  é'])
let g:r = []
normal! gg0
silent execute "normal! /" . '[ ][ ]' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=leadtab:·-»,nbsp:⍽,precedes:«,precedes:<,tab:>\ 
hi Search ctermbg=1 guibg=#ff0000
set nowrap
hi SpecialKey cterm=bold ctermfg=6 guifg=#00ffff
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	beta  é   	 ', ' 		  x alpha日日日		    x   	 ', '  gamma 		'])
let g:r = []
normal! gg0
silent execute "normal! /" . '.' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=multispace:·,tab:\|-+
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
call setline(1, [' 	 日    é beta x 日 gamma	x        	  alpha   ', '     日 beta 	 ', '  é   gamma	x   		alpha é      日 		  gamma		 '])
let g:r = []
normal! gg0
silent execute "normal! /" . '.' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=extends:>,extends:»,tab:>\ ,multispace:+-
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['		x	 	    日      gamma   beta beta    	x   beta   	 ', '    日	gamma    ', ' betaalpha  '])
let g:r = []
normal! gg0
silent execute "normal! /" . '\t' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=tab:»·,leadmultispace:..:,extends:»,trail:~
hi SpecialKey cterm=bold ctermfg=6 guifg=#00ffff
set rl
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
call setline(1, ['  gamma   alphagamma    é  beta beta       	beta			', ' 	gamma		日   alphaalpha	alpha   x     		 	 ', '  gamma  é	日		é gamma beta    	    é	    gamma 	 '])
let g:r = []
normal! gg0
silent execute "normal! /" . '.$' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=tab:>\ ,multispace:+-,tab:\|-+
set rl
hi SpecialKey cterm=bold ctermfg=6 guifg=#00ffff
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
call setline(1, ['	日		日 alpha		 	         gamma	 	 ', ' 	gamma  日beta   		   日    	 ', '        gamma		 '])
let g:r = []
normal! gg0
silent execute "normal! /" . '\t' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=nbsp:+,lead:.,multispace:·,trail:~,tab:»·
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
call setline(1, ['      gamma  日 		    	 		', '   é alpha   é  alpha gamma  x	x  alpha   beta  	 ', ' alpha	日 é gamma	x  é     gamma é		é		alpha	'])
let g:r = []
normal! gg0
silent execute "normal! /" . '\t' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=leadmultispace:>-,extends:»,precedes:<,tab:>\ 
hi Whitespace ctermbg=3 guibg=#ffff00
hi Search ctermbg=1 guibg=#ff0000
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['beta	 	alpha  ', ' 	beta	 x  ébeta beta x  x	é	 alpha  betaalpha     ', ' 	beta  	gamma é  alpha	'])
let g:r = []
normal! gg0
silent execute "normal! /" . '[ \t]' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=tab:»·,leadtab:·-»,nbsp:⍽,multispace:·
hi SpecialKey cterm=bold ctermfg=6 guifg=#00ffff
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
call setline(1, ['alpha 	日 日		', '  gamma	x x	é	      beta		  ', 'alpha é	 	  '])
let g:r = []
normal! gg0
silent execute "normal! /" . '[^ ]' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=leadmultispace:>-
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	 		gamma  gamma betabeta  alpha  	gamma beta   ', ' beta 日 xalpha 日  beta      日  	日  	 		 	日  	', '  日x    gamma alpha	gamma 	'])
let g:r = []
normal! gg0
silent execute "normal! /" . 'a' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=trail:~,tab:\|-+,nbsp:⍽,extends:»,lead:.
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' x        x gamma   alpha gammaé égamma alpha		 ', '    gamma gammax  		日   gamma		alpha alpha   ', 'x		gamma   	日  		  x    '])
let g:r = []
normal! gg0
silent execute "normal! /" . '\t' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=eol:$,nbsp:+,nbsp:⍽,leadtab:..
hi NonText ctermfg=5 guifg=#ff00ff
hi Whitespace ctermbg=3 guibg=#ffff00
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' 	beta	日 alpha   ', '	alpha  日	é   é  		beta  ', '    beta    '])
let g:r = []
normal! gg0
silent execute "normal! /" . '.' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=multispace:·
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	xx	 日  alphabeta 日		beta beta 日   gamma	   			', '	é		日    	   	  gamma		日  	', ' x é  		 		 x   alpha é '])
let g:r = []
normal! gg0
silent execute "normal! /" . '[ ][ ]' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=leadtab:·-»,extends:»,eol:¶
hi NonText ctermfg=5 guifg=#ff00ff
hi SpecialKey cterm=bold ctermfg=6 guifg=#00ffff
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x é  beta beta 日  	é x beta  x  é   é	alpha   ', 'x		x alpha  日   	beta		    ', '	gamma  		x	  gamma        '])
let g:r = []
normal! gg0
silent execute "normal! /" . 'a' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=conceal:?,tab:<->,multispace:·,precedes:«
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  beta   ', '	beta       alpha  gamma	      beta	é gamma 	', ' 	 x	日 beta    	 '])
let g:r = []
normal! gg0
silent execute "normal! /" . '[ \t]' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=eol:¶,tab:<->
hi Search ctermbg=1 guibg=#ff0000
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
call setline(1, ['  		x	alpha gamma	    x	', '     betabeta x	  gammaalpha   é   beta    	alpha ', '   x	日	日 gamma é   é		x	é '])
let g:r = []
normal! gg0
silent execute "normal! /" . '[^ ]' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=lead:.,tab:>\ ,conceal:?
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  é	  		日 ', ' 	betax	x é  		日		alpha beta		x alpha		gamma   	', 'beta		x	gamma	日 é   日     alpha		gamma  é		  '])
let g:r = []
normal! gg0
silent execute "normal! /" . '[ \t]' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=extends:»,tab:»·
hi Whitespace ctermbg=3 guibg=#ffff00
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日  beta gamma é  gammaé   ', ' 	é		 	x          	gamma ', ' 	é      beta		'])
let g:r = []
normal! gg0
silent execute "normal! /" . '[^ \t]' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=trail:-,leadtab:·-»,leadtab:..,extends:»,leadmultispace:>-
hi SpecialKey cterm=bold ctermfg=6 guifg=#00ffff
set rl
hi Whitespace ctermbg=3 guibg=#ffff00
hi NonText ctermfg=5 guifg=#ff00ff
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' 	alpha   		  ', 'x     	日   	 ', '	x   日   alpha        é  '])
let g:r = []
normal! gg0
silent execute "normal! /" . 'a' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=trail:~
hi Search ctermbg=1 guibg=#ff0000
hi Whitespace ctermbg=3 guibg=#ffff00
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' 	 	日	beta  alpha		    alpha 	 ', '    é é  beta		x x x     		', '  gamma   é   alpha        beta  日		 gamma   	 '])
let g:r = []
normal! gg0
silent execute "normal! /" . '[^ ]' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=eol:$,space:·,tab:<->
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' 日 beta  	', '    日 beta ', ' 	alpha  beta     x		beta '])
let g:r = []
normal! gg0
silent execute "normal! /" . '[^ \t]' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=tab:\|-+
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['   日     x  		gamma é		é   gamma   x é     ', '  beta		beta		  ', '	 		beta   	'])
let g:r = []
normal! gg0
silent execute "normal! /" . '' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=lead:.,nbsp:+,tab:<->
hi Search ctermbg=1 guibg=#ff0000
hi SpecialKey cterm=bold ctermfg=6 guifg=#00ffff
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
call setline(1, [' 	é		    日   é 	alphagamma     ', ' 		日	beta  gamma alpha   	日             ', ' beta beta 	é		 日    beta      gamma   alpha   '])
let g:r = []
normal! gg0
silent execute "normal! /" . '.' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=conceal:?,nbsp:+
hi NonText ctermfg=5 guifg=#ff00ff
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['       gamma ', '   日	日  	beta 	', '    x x é gamma  gamma gamma  é   x   日 	alpha	 	 '])
let g:r = []
normal! gg0
silent execute "normal! /" . '[ ][ ]' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=precedes:«
hi Search ctermbg=1 guibg=#ff0000
hi NonText ctermfg=5 guifg=#ff00ff
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' 	日     x  ', '	é	gamma		beta alpha   é   	 ', '  beta	日 é   x       	日	  日      gamma gamma '])
let g:r = []
normal! gg0
silent execute "normal! /" . '.$' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=leadmultispace:..:,eol:$,lead:.
hi Search ctermbg=1 guibg=#ff0000
set nu
hi NonText ctermfg=5 guifg=#ff00ff
hi Whitespace ctermbg=3 guibg=#ffff00
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['gamma é		  ', 'alpha		  é      alpha   betagamma   é   beta    ', '	 		gamma x   beta		日é      日   alpha alpha	 	 '])
let g:r = []
normal! gg0
silent execute "normal! /" . '[^ \t]' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=leadmultispace:..:,trail:-,tab:>-,leadtab:..,eol:$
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
call setline(1, ['  é	x    beta alpha beta		', ' 	beta  		alpha alpha		  beta   gamma   beta		', ' beta 		é  日 é	é   日 beta gamma betagammagamma 	'])
let g:r = []
normal! gg0
silent execute "normal! /" . '[ ][ ]' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=tab:<->,nbsp:⍽,tab:\|-+,leadmultispace:>-,multispace:·
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['           		gamma         ', ' 	x	alpha x      gamma       	日		é    		x 日   ', 'alpha		é 日    '])
let g:r = []
normal! gg0
silent execute "normal! /" . '[^ \t]' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=leadmultispace:..:
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['     日 é     gamma é      ', '     beta	 	 ', '  beta  x  	'])
let g:r = []
normal! gg0
silent execute "normal! /" . 'a' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=nbsp:+,precedes:<,tab:>\ ,tab:<->
hi Search ctermbg=1 guibg=#ff0000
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
call setline(1, ['  alphagamma日		alpha   alpha		  ', '	beta  	gamma       alpha', '          gamma égamma   	'])
let g:r = []
normal! gg0
silent execute "normal! /" . '[ ][ ]' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=space:·,eol:¶
hi SpecialKey cterm=bold ctermfg=6 guifg=#00ffff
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
call setline(1, ['   beta    	', '   日  xgamma   x   beta		gamma  beta    		     ', '	 	alpha	日 é    é    gamma é     x    		é é   '])
let g:r = []
normal! gg0
silent execute "normal! /" . '[ \t]' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=space:·
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['     é  	é gamma  é		gamma x   é   		gamma		x 	', ' 	gamma  日    é beta x  é 	 ', ' é   alpha	gamma   beta	é  	 '])
let g:r = []
normal! gg0
silent execute "normal! /" . '[^ ]' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=leadmultispace:..:,leadmultispace:>-,leadtab:·-»,precedes:«
hi Search ctermbg=1 guibg=#ff0000
set cul
hi NonText ctermfg=5 guifg=#ff00ff
hi Whitespace ctermbg=3 guibg=#ffff00
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	 é    é    é		  é gamma		', '    é     日   beta		é 		beta	 é    日		 	é gamma		', ' 	beta beta gamma beta    x 日 é		x  	é		gamma   '])
let g:r = []
normal! gg0
silent execute "normal! /" . '.$' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=precedes:<,tab:<->
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x         alpha	beta		x		', 'alpha		beta  x		x	日	alpha	 	 ', ' 	    alpha   beta    日	beta		'])
let g:r = []
normal! gg0
silent execute "normal! /" . '[ \t]' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=trail:-,tab:>\ 
set nowrap
set nu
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
call setline(1, ['beta	x	 	  ', '  x   alpha	alpha		é   gamma     beta		ébeta		 ', '  	  alpha	alpha alpha	é   '])
let g:r = []
normal! gg0
silent execute "normal! /" . 'a' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=leadtab:·-»,tab:\|-+
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x é	日	alpha		  ', '  alpha   	', '   		   alpha    		 beta   gamma  alpha xé		 	 '])
let g:r = []
normal! gg0
silent execute "normal! /" . '[^ ]' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=multispace:+-,leadtab:..,nbsp:⍽,tab:»·,lead:.
set nowrap
hi Search ctermbg=1 guibg=#ff0000
hi SpecialKey cterm=bold ctermfg=6 guifg=#00ffff
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['       x	alphagammax 日 é 	x beta beta		    	 ', 'x       日   é é		 日		 gamma 		alpha   é é		 ', '    日  gamma   beta x   x	 	 '])
let g:r = []
normal! gg0
silent execute "normal! /" . '.' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=precedes:<,multispace:+-,nbsp:+,multispace:·,leadmultispace:..:
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' 	 日    gammaalpha x    	 ', '	é		    beta		gamma x  gamma	', '	x	   gammaalpha 日   alpha  	 '])
let g:r = []
normal! gg0
silent execute "normal! /" . 'a' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=leadtab:..,multispace:·,leadmultispace:>-
set nu
hi SpecialKey cterm=bold ctermfg=6 guifg=#00ffff
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['    é	é   beta  x 	日  x   x x   	日    	   ', '    beta 日		日 gamma   alpha		 ', 'beta		x		xx  		x		beta      '])
let g:r = []
normal! gg0
silent execute "normal! /" . '.' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=trail:-,space:·
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' x    x	     ', 'gamma  alpha    alphagamma     日  beta   x  ', '日   	alpha   x alpha x gamma		'])
let g:r = []
normal! gg0
silent execute "normal! /" . '.' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=nbsp:⍽,multispace:·,leadmultispace:>-,leadtab:..
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' 	  é beta alpha		   日 gamma	 ', ' 	gamma   beta	é     beta   	 ', '     	beta   	'])
let g:r = []
normal! gg0
silent execute "normal! /" . '.$' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=multispace:+-,lead:.
set nowrap
set rl
hi NonText ctermfg=5 guifg=#ff00ff
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['     alpha    ', ' 			    x', 'beta  日   	'])
let g:r = []
normal! gg0
silent execute "normal! /" . '.' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=space:·
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' 	é      	', 'alpha   x日    é	日  gamma   gamma		beta	beta    ', ' 	beta	xgamma é    alpha	'])
let g:r = []
normal! gg0
silent execute "normal! /" . '[^ ]' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=multispace:+-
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
call setline(1, ['    x		 	alpha  	beta	 		  日  	  é    x	xalpha   ', '      é gamma	 	 ', '    		  beta   beta   日   é	beta		gamma  alpha  	 '])
let g:r = []
normal! gg0
silent execute "normal! /" . '.$' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=nbsp:+,nbsp:⍽
hi SpecialKey cterm=bold ctermfg=6 guifg=#00ffff
set rl
set cul
hi NonText ctermfg=5 guifg=#ff00ff
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  alpha	xx beta 		日gamma	alpha        	gamma   ', 'beta		      	 ', '	gamma  x '])
let g:r = []
normal! gg0
silent execute "normal! /" . '.$' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=conceal:?,extends:»,precedes:<,eol:¶,multispace:+-
set rl
set cul
hi Whitespace ctermbg=3 guibg=#ffff00
hi SpecialKey cterm=bold ctermfg=6 guifg=#00ffff
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['      日beta gamma	é	日 beta xbeta     x  		 	 ', '     		   beta  xgamma		gamma  		  é日	日   alpha    ', '	日	x  alpha   '])
let g:r = []
normal! gg0
silent execute "normal! /" . '[^ ]' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=leadtab:·-»,extends:>,leadtab:..
set rl
hi Search ctermbg=1 guibg=#ff0000
hi NonText ctermfg=5 guifg=#ff00ff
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
call setline(1, ['beta		 	é		beta	alphabeta   	 ', '  日  x	é       é 		é  x x     alpha  日	gamma 	 ', '     	日      	gamma     日		beta  é    beta gamma '])
let g:r = []
normal! gg0
silent execute "normal! /" . '[^ \t]' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=leadtab:·-»,leadtab:..,space:·,eol:¶
set rl
hi SpecialKey cterm=bold ctermfg=6 guifg=#00ffff
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	    betaé	  ', '    x   x  	', 'beta  x日  beta日		x		 		 x '])
let g:r = []
normal! gg0
silent execute "normal! /" . '.' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=precedes:«
set nowrap
hi Search ctermbg=1 guibg=#ff0000
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  é   beta   xalpha gamma   日 日  	    日	x	gamma	', ' 	beta    	', '     é		é  	 '])
let g:r = []
normal! gg0
silent execute "normal! /" . '.' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=trail:-
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['		    beta   ', '  gamma  gamma   ', ' 	beta  日		alpha	é x  		é '])
let g:r = []
normal! gg0
silent execute "normal! /" . '[^ \t]' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=extends:>,nbsp:+,tab:>-,tab:»·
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
call setline(1, ['   	x   x	日 alphaé     gamma  beta    alpha  	 ', '    alphabeta     gamma   x  gamma	beta  x	é   ', 'beta	gamma		'])
let g:r = []
normal! gg0
silent execute "normal! /" . '.' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=leadtab:·-»,tab:\|-+
set nu
hi SpecialKey cterm=bold ctermfg=6 guifg=#00ffff
hi Search ctermbg=1 guibg=#ff0000
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	x   gamma x	x  beta alpha		gamma		     beta ', 'é       gamma  	beta		   beta		gamma日 日   		  ', ' 	beta		é	日       alpha	   é		  x	x           	'])
let g:r = []
normal! gg0
silent execute "normal! /" . '.' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=leadtab:·-»
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' x			日	alpha   x  betabeta		x alpha   é   é			', '  x  x  é	', ' 日    	  日   '])
let g:r = []
normal! gg0
silent execute "normal! /" . '[^ \t]' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=eol:¶,leadmultispace:>-,leadtab:·-»,leadmultispace:..:
hi NonText ctermfg=5 guifg=#ff00ff
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['    éx	 	gamma		', ' xalpha beta		x			gamma        日		gamma	日 alpha   ', '      beta	gamma     gamma   '])
let g:r = []
normal! gg0
silent execute "normal! /" . '[^ \t]' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=nbsp:⍽,extends:»,tab:»·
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
call setline(1, ['	x    	alpha  	 ', '  gamma     日 日   beta alpha   ', '  é  日	   x		beta       é alpha     x x é é		'])
let g:r = []
normal! gg0
silent execute "normal! /" . '[ \t]' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=conceal:?,leadtab:..,tab:>-,extends:>,tab:»·
set nowrap
hi SpecialKey cterm=bold ctermfg=6 guifg=#00ffff
hi NonText ctermfg=5 guifg=#ff00ff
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
call setline(1, [' 	beta 日       ', ' é 日    日  ', 'é 日  x   x      beta		alpha   beta   é  é     '])
let g:r = []
normal! gg0
silent execute "normal! /" . '.' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=multispace:+-,nbsp:+,precedes:«,extends:>,trail:-
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	beta gamma		 ', ' gamma  x   	  gamma    ', '  é  		alpha       x  		gamma alpha  x	é		 	    '])
let g:r = []
normal! gg0
silent execute "normal! /" . '\t' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=trail:-,tab:>-,tab:<->,tab:\|-+
hi Whitespace ctermbg=3 guibg=#ffff00
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日é		beta   é  gamma     beta	 ', '    gamma  alphagamma     é   x  		日x   alpha  ', '      xalpha    '])
let g:r = []
normal! gg0
silent execute "normal! /" . '[ ][ ]' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=tab:<->,trail:~,space:·,leadtab:·-»,leadmultispace:>-
set nowrap
hi NonText ctermfg=5 guifg=#ff00ff
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['	é x é 	beta	  ', '     日    ', '	  alpha é  '])
let g:r = []
normal! gg0
silent execute "normal! /" . '[^ \t]' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=eol:¶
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
call setline(1, [' alpha	     		gammabeta		', ' 	alpha é			', 'alpha gamma   '])
let g:r = []
normal! gg0
silent execute "normal! /" . '.$' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=eol:¶,tab:»·,tab:<->,space:·
hi Search ctermbg=1 guibg=#ff0000
hi SpecialKey cterm=bold ctermfg=6 guifg=#00ffff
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
call setline(1, ['    gamma		', '    gamma  beta   日   		beta		 ', '    日		      日  beta é  	é	é   x    beta    		'])
let g:r = []
normal! gg0
silent execute "normal! /" . '[^ ]' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=eol:¶,precedes:<,multispace:+-,tab:»·,precedes:«
hi Whitespace ctermbg=3 guibg=#ffff00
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
call setline(1, ['    x		      x é		 	alpha  ', '        	 		alpha  日    	', 'x		xbeta日	é alpha é gamma	beta 		é   gamma	alpha'])
let g:r = []
normal! gg0
silent execute "normal! /" . '.$' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=trail:~,tab:»·,leadtab:..,extends:>
hi SpecialKey cterm=bold ctermfg=6 guifg=#00ffff
set nowrap
hi Whitespace ctermbg=3 guibg=#ffff00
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
call setline(1, [' 	日     alpha   ', '   日 é   	      x	日		日   xalpha		  x		alpha	 	 ', 'é   beta  é   日 é		    é 	'])
let g:r = []
normal! gg0
silent execute "normal! /" . '.' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=tab:>-,leadmultispace:>-,tab:\|-+,leadtab:·-»
hi NonText ctermfg=5 guifg=#ff00ff
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['    	日日 beta ', ' 	alpha	日 é	      日		beta   é    gamma	日		日    ', ' 	日  	  beta		 '])
let g:r = []
normal! gg0
silent execute "normal! /" . '.' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=extends:>,space:·,multispace:·,trail:-,trail:~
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
call setline(1, [' 	beta	x beta		gamma alpha		 ', ' 	é é   gamma  		日	alpha	 ', '     beta gamma   x	x	é   é beta 日    x  é	      	 '])
let g:r = []
normal! gg0
silent execute "normal! /" . '[^ \t]' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=conceal:?,multispace:·,multispace:+-,extends:>,extends:»
hi NonText ctermfg=5 guifg=#ff00ff
hi SpecialKey cterm=bold ctermfg=6 guifg=#00ffff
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
call setline(1, [' 	x  alpha  日日 	x		x		beta		  ', '   beta alpha   ', '  beta	 	     '])
let g:r = []
normal! gg0
silent execute "normal! /" . '.' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=extends:>
hi SpecialKey cterm=bold ctermfg=6 guifg=#00ffff
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, [' égamma		alpha ', ' 	x		日		gamma	 	 ', '    é   gamma alpha   	é x		x		日   	alpha	beta  '])
let g:r = []
normal! gg0
silent execute "normal! /" . '[^ ]' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set hls
set lcs=eol:¶,multispace:+-,nbsp:+
hi Whitespace ctermbg=3 guibg=#ffff00
set nu
hi SpecialKey cterm=bold ctermfg=6 guifg=#00ffff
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
call setline(1, ['  gammaalpha   	', '     		gamma 	', 'x		é日		  		  '])
let g:r = []
normal! gg0
silent execute "normal! /" . '[ ][ ]' . "\<CR>"
normal! gg0
let g:d = Win()
echo g:d
"---
set nonu noru nosc
set list
set ts=8
call setline(1, ['x	  é		alpha  beta		x   	 '])
redir => g:o
silent %p l
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set lcs=tab:»·,trail:-
set ts=8
call setline(1, ['	x  		日    	', '  ', ' betagamma  x   日 日		 é gamma  	', '	'])
redir => g:o
silent %#
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set list
set ts=8
call setline(1, ['	x	', ' 		alpha 		'])
redir => g:o
silent %number
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set lcs=tab:>-,space:·,eol:$
set ts=4
call setline(1, ['      ', '  	 '])
redir => g:o
silent %list
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set lcs=tab:<->,leadtab:..,tab:>\ ,eol:$,extends:»,trail:~
set ts=4
call setline(1, ['      '])
redir => g:o
silent %nu l
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set list
set ts=3
call setline(1, ['  beta	', ' beta	日beta '])
redir => g:o
silent %list
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set list
set lcs=tab:>\ 
set ts=8
call setline(1, ['     '])
redir => g:o
silent %nu l
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set list
set lcs=precedes:<,leadmultispace:..:,multispace:·,tab:\|-+,eol:$
set ts=8
call setline(1, [' 	 	 '])
redir => g:o
silent %nu l
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set lcs=extends:>,space:·,leadmultispace:..:,tab:>\ ,leadtab:..,trail:-
set ts=3
call setline(1, ['   x gamma  gammagamma   '])
redir => g:o
silent 1list
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set list
set lcs=space:·
set ts=3
call setline(1, [' 日		日 		   é	alpha      '])
redir => g:o
silent %nu l
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set lcs=multispace:·,tab:\|-+,tab:>-,eol:¶
set ts=3
call setline(1, [' 	', '    alpha  ', '  é 	', ' alpha  '])
redir => g:o
silent %p l
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set lcs=trail:-,tab:>-,eol:$,tab:\|-+,leadtab:..
set ts=4
call setline(1, ['	x	日  		é	 alpha   éx	é		  '])
redir => g:o
silent 1list
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set list
set ts=3
call setline(1, ['   gamma		beta      gamma'])
redir => g:o
silent %list
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set lcs=tab:»·,tab:>\ ,tab:>-
set ts=2
call setline(1, [' 	gamma	é     ', ' 	gamma		', '  é日		beta   	', '	gamma	alpha  '])
redir => g:o
silent %#
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set lcs=tab:>\ ,tab:>-
set ts=3
call setline(1, ['  ', ' 	日 	', '  gamma		é		é		gamma   alpha     ', ' 	gamma		beta		alpha  		日    	 '])
redir => g:o
silent %print
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set list
set lcs=conceal:?,leadmultispace:>-,lead:.,eol:¶,tab:>-
set ts=8
call setline(1, ['       é	日 	'])
redir => g:o
silent %list
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set list
set lcs=tab:»·,tab:>\ ,space:·,precedes:<,extends:»
set ts=4
call setline(1, ['	gammaé beta'])
redir => g:o
silent %number
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set list
set lcs=tab:>\ ,extends:>,eol:$,space:·,tab:»·
set ts=8
call setline(1, [' 日	beta   ', '   	 ', '日 	beta alpha	  ', '	'])
redir => g:o
silent %number
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set list
set ts=8
call setline(1, ['	beta gamma   '])
redir => g:o
silent %list
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set list
set lcs=trail:-
set ts=2
call setline(1, ['  alpha   '])
redir => g:o
silent %list
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set lcs=leadtab:..,extends:»,tab:>\ ,nbsp:+
set ts=2
call setline(1, ['  x '])
redir => g:o
silent %#
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set lcs=conceal:?,tab:»·,extends:»,leadtab:·-»
set ts=4
call setline(1, ['     ', ' 	日 	', '    ', '    '])
redir => g:o
silent %print
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set list
set ts=2
call setline(1, ['  beta ', ' 	   beta		 	 '])
redir => g:o
silent %nu l
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set lcs=precedes:«,trail:-,leadmultispace:>-,conceal:?
set ts=4
call setline(1, ['beta	 		alpha  ', '  x	é		        éalpha   '])
redir => g:o
silent 1list
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set list
set lcs=tab:»·,extends:»,leadtab:·-»,conceal:?
set ts=2
call setline(1, [' 	beta beta		', ' 	 '])
redir => g:o
silent %#
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set list
set ts=4
call setline(1, ['  日 x	   gamma    éé  alpha '])
redir => g:o
silent 1list
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set list
set lcs=precedes:«
set ts=3
call setline(1, [' 		'])
redir => g:o
silent %list
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set lcs=precedes:<,conceal:?
set ts=4
call setline(1, ['      alpha    		 alpha		', '   	 '])
redir => g:o
silent %nu l
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set list
set lcs=leadtab:·-»,precedes:<,conceal:?,space:·
set ts=3
call setline(1, ['é		', ' alpha		  '])
redir => g:o
silent %p l
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set list
set lcs=eol:$,extends:>,leadmultispace:>-,space:·
set ts=3
call setline(1, ['	 	é		gamma		  ', '	日  é	    x   日 gamma  x	', '    x é		 '])
redir => g:o
silent %print
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set lcs=extends:>,tab:\|-+
set ts=2
call setline(1, [' beta   日   gamma  alpha  	 '])
redir => g:o
silent %print
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set list
set lcs=tab:»·,precedes:<
set ts=3
call setline(1, ['      '])
redir => g:o
silent %print
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set list
set lcs=trail:-
set ts=4
call setline(1, ['      ', ' 	é alphaalpha x		alphagamma  ', '日   alpha   ', ' 	gamma	  beta betax		alpha '])
redir => g:o
silent %print
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set ts=3
call setline(1, ['  gamma é 		gamma	é	 alpha   	', ' 	beta	alphaalpha 		  gamma	 ', ' é    ', 'x beta	x   alpha日   gamma '])
redir => g:o
silent %list
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set list
set lcs=tab:\|-+,leadmultispace:..:,leadmultispace:>-
set ts=2
call setline(1, [' 	beta ', '日		  x		日	x		beta gamma '])
redir => g:o
silent %print
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set list
set ts=4
call setline(1, ['  beta 	', '     		x     ', 'x   	beta    	 ', '   gamma    alpha	    é  	'])
redir => g:o
silent %p l
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set ts=2
call setline(1, ['  		beta    ', '    beta   	'])
redir => g:o
silent %p l
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set ts=8
call setline(1, [' 	'])
redir => g:o
silent %list
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set lcs=extends:»,tab:>-,space:·,multispace:+-,precedes:«,nbsp:⍽
set ts=2
call setline(1, ['	  '])
redir => g:o
silent 1list
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set list
set lcs=eol:$,trail:-,conceal:?,multispace:·,eol:¶,extends:>
set ts=3
call setline(1, ['  '])
redir => g:o
silent %print
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set ts=4
call setline(1, ['    beta   alpha	     gamma 	', '	 ', ' '])
redir => g:o
silent %number
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set lcs=tab:>-
set ts=2
call setline(1, [' 	beta	 		x		é		alpha  日		 	 '])
redir => g:o
silent 1list
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set ts=8
call setline(1, [' 	x gamma		    		gamma   	 ', '	gamma	 betaé 	   		x beta  '])
redir => g:o
silent %nu l
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set list
set lcs=tab:»·,conceal:?,precedes:«
set ts=3
call setline(1, [' 日     alpha    alpha   alpha	', '	 alpha     ', ' 	x gamma é		gamma  gamma    '])
redir => g:o
silent %list
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set lcs=leadmultispace:..:,tab:>\ ,leadmultispace:>-,tab:<->,tab:>-,conceal:?
set ts=8
call setline(1, ['     	alphaalpha	alpha	     ', '    gamma	gamma		日  	beta			', ' é gamma		 	 ', 'alpha  		  '])
redir => g:o
silent %list
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set ts=3
call setline(1, [' '])
redir => g:o
silent %#
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set list
set lcs=eol:$,leadmultispace:>-,precedes:«,leadmultispace:..:,trail:-
set ts=4
call setline(1, [' 	 ', '日    ', '    	'])
redir => g:o
silent %p l
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set list
set lcs=tab:»·,multispace:+-
set ts=8
call setline(1, ['	   '])
redir => g:o
silent %list
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set lcs=eol:$,tab:>-,tab:<->
set ts=4
call setline(1, ['    	', ' 	      x   '])
redir => g:o
silent %list
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set ts=2
call setline(1, [' 	 		日   x	 	alpha		x   	', ' 	x alpha   é	é gamma beta		 	 ', ' 	 ', 'x  '])
redir => g:o
silent 1list
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set ts=8
call setline(1, [' 	é   gamma  		 		gamma  	 ', '     x   '])
redir => g:o
silent %#
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set list
set lcs=precedes:«
set ts=8
call setline(1, ['  alpha		gamma 日  é alpha		 ', '    é    日	  ', '	alpha		 '])
redir => g:o
silent %list
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set list
set lcs=lead:.,nbsp:⍽,multispace:+-,leadmultispace:..:
set ts=8
call setline(1, ['', '    日日  日  日 beta gamma   ', 'gamma		日  		', '	'])
redir => g:o
silent %number
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set lcs=precedes:<,precedes:«,tab:\|-+
set ts=3
call setline(1, ['  日   é alpha  '])
redir => g:o
silent %list
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set list
set ts=4
call setline(1, ['alpha  ', ' 	', '    gamma '])
redir => g:o
silent %list
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set lcs=precedes:<
set ts=4
call setline(1, ['alpha	 	   ', '	beta	  ', ' '])
redir => g:o
silent 1list
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set lcs=extends:»,nbsp:⍽,leadtab:..,multispace:·
set ts=2
call setline(1, ['    ', '   éalpha		 ', '        日  	'])
redir => g:o
silent %list
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set list
set ts=3
call setline(1, ['x		alpha 	x	alpha   beta    	 '])
redir => g:o
silent %p l
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set lcs=multispace:·,leadtab:·-»,leadtab:..,tab:<->,trail:~
set ts=4
call setline(1, ['   ', ' 日gamma   	 ', '  beta é 	'])
redir => g:o
silent %list
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set lcs=multispace:+-,extends:»
set ts=4
call setline(1, ['	gamma     ', ' 		', ' 	'])
redir => g:o
silent %#
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set list
set lcs=tab:>\ 
set ts=4
call setline(1, ['  é	  alpha  	 '])
redir => g:o
silent %#
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set lcs=nbsp:+,extends:>,extends:»,nbsp:⍽,leadmultispace:>-
set ts=4
call setline(1, ['   alphaalpha  	 '])
redir => g:o
silent %nu l
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set lcs=eol:¶,extends:»,tab:<->,tab:\|-+,tab:>\ 
set ts=8
call setline(1, ['gamma		beta    gamma   x  	 ', 'x 	日 x 日  	 ', ' x   '])
redir => g:o
silent %#
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set list
set lcs=leadmultispace:>-,space:·,multispace:+-,trail:-
set ts=8
call setline(1, ['	日  	 '])
redir => g:o
silent %list
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set lcs=tab:<->,lead:.,trail:-,trail:~
set ts=8
call setline(1, ['		', ' 	beta       alpha    	alpha	 	 '])
redir => g:o
silent %print
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set list
set lcs=leadtab:..,precedes:«
set ts=2
call setline(1, ['	', '      日	 x  日	x     é   ', ' ', '   '])
redir => g:o
silent %nu l
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set lcs=multispace:·,lead:.
set ts=8
call setline(1, ['	'])
redir => g:o
silent 1list
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set list
set lcs=tab:>\ 
set ts=8
call setline(1, [' 日é beta  	   		gamma		日			'])
redir => g:o
silent %nu l
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set ts=4
call setline(1, [' ', '    é    gamma 	', ' 	 '])
redir => g:o
silent %number
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set ts=8
call setline(1, ['日	   日	éx		', ' 	  	'])
redir => g:o
silent 1list
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set lcs=nbsp:+,tab:>\ ,tab:\|-+,precedes:<
set ts=2
call setline(1, [' é '])
redir => g:o
silent %list
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set ts=3
call setline(1, ['	', '		beta   	', ' 	gamma  ', '  gamma  x	'])
redir => g:o
silent %list
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set lcs=precedes:<
set ts=3
call setline(1, ['é 日 beta  	 ', ' 	gamma		é  ', 'alpha beta   	 ', '       日  	'])
redir => g:o
silent %#
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set list
set ts=4
call setline(1, ['', '     '])
redir => g:o
silent %nu l
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set lcs=trail:-,conceal:?,extends:>,leadtab:·-»,nbsp:⍽
set ts=2
call setline(1, [' alpha		gamma   	 ', '	é	é  beta		 	alpha   é    ', '      	 ', ' é   gamma	 '])
redir => g:o
silent %list
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set list
set lcs=conceal:?,lead:.,leadtab:·-»,tab:>\ ,eol:$,precedes:<
set ts=8
call setline(1, ['é   é gamma   ', '    ', ' 	日x			alpha  日	日    alpha    	 '])
redir => g:o
silent %#
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set lcs=multispace:+-,precedes:«,eol:$,eol:¶,tab:>-
set ts=3
call setline(1, ['   ', '    beta x		  betax  beta		', '      beta ', ' gamma		日  '])
redir => g:o
silent %list
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set list
set lcs=conceal:?,nbsp:⍽
set ts=2
call setline(1, [' 	      日	 '])
redir => g:o
silent %list
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set list
set lcs=eol:$
set ts=3
call setline(1, ['     ', '	gamma     alpha        '])
redir => g:o
silent %list
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set list
set lcs=trail:-,multispace:·,tab:>-
set ts=8
call setline(1, [' 	alpha alpha  x   	beta ', '日日   	 ', ''])
redir => g:o
silent %p l
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set list
set lcs=tab:»·,nbsp:⍽,tab:>\ ,leadmultispace:..:,conceal:?
set ts=4
call setline(1, ['', '	'])
redir => g:o
silent %#
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set lcs=extends:>,trail:-
set ts=2
call setline(1, ['     gamma		 	x x		beta    	 ', ' 		  é  x  xalpha   日 alpha		 	 ', ' '])
redir => g:o
silent %number
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set lcs=trail:-,lead:.,eol:$,eol:¶
set ts=4
call setline(1, [' alpha	', '  gamma  '])
redir => g:o
silent %print
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set list
set lcs=space:·,trail:-,extends:»,multispace:·
set ts=8
call setline(1, [' 	é		gamma ', '	'])
redir => g:o
silent %list
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set lcs=eol:$,tab:>\ ,space:·
set ts=4
call setline(1, ['  x    ', '	alpha		gamma'])
redir => g:o
silent %#
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set list
set lcs=extends:»,lead:.,eol:$,precedes:<,space:·
set ts=2
call setline(1, [' x 	'])
redir => g:o
silent %nu l
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set lcs=eol:$,extends:»,multispace:·,conceal:?
set ts=2
call setline(1, [' é        ', ' beta gamma   ', '     		x  ', '  日	 '])
redir => g:o
silent %p l
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set lcs=space:·,conceal:?,trail:-,precedes:«,multispace:·
set ts=8
call setline(1, ['      '])
redir => g:o
silent %p l
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set list
set lcs=multispace:+-,lead:.
set ts=4
call setline(1, ['	gammagamma 	alpha  x  	', '	日     		', '  '])
redir => g:o
silent %nu l
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set lcs=trail:-,eol:¶
set ts=2
call setline(1, [' 	x gamma é  日		x   alpha  	 '])
redir => g:o
silent %list
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set list
set lcs=leadtab:·-»
set ts=2
call setline(1, [' gammax	alpha     '])
redir => g:o
silent %#
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set list
set lcs=nbsp:⍽,tab:>-,trail:-
set ts=2
call setline(1, ['        é alpha		日  x      ', '   ', ' 	 gamma 日   é x		beta		', 'x		 日  gamma		x   beta  	 '])
redir => g:o
silent %list
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set ts=3
call setline(1, ['	 	 ', '     	日  alphaé  x  	  alpha   '])
redir => g:o
silent %list
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set ts=4
call setline(1, ['  alpha  '])
redir => g:o
silent %p l
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set lcs=extends:>,leadtab:..,trail:-,conceal:?
set ts=8
call setline(1, ['alpha		   		 	 ', '	  gamma  é     	alpha é   ', '  alpha    '])
redir => g:o
silent %#
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set lcs=tab:<->
set ts=3
call setline(1, [' 	'])
redir => g:o
silent %print
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set list
set lcs=multispace:·
set ts=4
call setline(1, ['    '])
redir => g:o
silent 1list
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set lcs=trail:-,extends:»,nbsp:⍽,multispace:+-,tab:»·,tab:>-
set ts=3
call setline(1, [''])
redir => g:o
silent %print
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set lcs=tab:»·,extends:»,leadmultispace:..:
set ts=3
call setline(1, ['gamma x beta	'])
redir => g:o
silent %number
redir END
echo split(g:o, "\n", 1)
"---
set nonu noru nosc
set lcs=leadtab:..,trail:-,tab:>-,lead:.,multispace:+-,conceal:?
set ts=3
call setline(1, [' 	       日		 	 ', '     alpha		', '  beta   '])
redir => g:o
silent %nu l
redir END
echo split(g:o, "\n", 1)
