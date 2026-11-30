call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set nuw=2
call T()
set scl=no
split
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
edit f.zzz
call T()
set scl=no
wincmd k
call T()
sign place 3 line=9 name=a buffer=1
sign place 4 line=3 name=b group=g buffer=1
sign place 3 line=9 name=a buffer=1
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set nonu
call T()
vsplit
4,9fold
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
1,29d
call T()
set scl=auto:2-4
call T()
vsplit
call T()
sign place 3 line=9 name=a buffer=1
sign place 3 line=9 name=a buffer=1
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
normal! zR
sign unplace *
close
wincmd p
call T()
normal! zR
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
normal! zM
set scl=number
call T()
sign place 2 line=2 name=b buffer=1
wincmd p
normal! zM
normal! zM
call T()
1,29d
sign place 2 line=2 name=b buffer=1
vsplit
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
wincmd j
call T()
sign place 1 line=2 name=a buffer=1
call T()
sign place 3 line=9 name=a buffer=1
sign place 3 line=9 name=a buffer=1
enew
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
sign place 2 line=2 name=b buffer=1
wincmd j
wincmd w
set scl=yes:3
set fdc=2
call T()
set nornu
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set fdc=2
set fdc=auto:3
set scl=number
set nornu
call T()
set rnu
call T()
close
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set nuw=2
call T()
set nuw=6
call T()
set nonu
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=no
sign unplace *
only
set scl=number
call T()
set rnu
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
setlocal fdc=3
call T()
set nonu
call T()
1,29d
set rnu
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
wincmd j
sign place 1 line=2 name=a buffer=1
set nuw=2
vsplit
set nonu
call T()
set fdc=auto:3
new
call T()
vsplit
call T()
wincmd w
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set nonu
set fdc=auto:3
setlocal nu
call T()
set scl=no
call T()
normal! zM
sign place 3 line=9 name=a buffer=1
set rnu
set scl=auto:2-4
set nuw=6
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
wincmd j
wincmd j
setlocal nu
setlocal scl=yes:2
set nu
call T()
only
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
sign place 3 line=9 name=a buffer=1
set scl=number
call T()
set nonu
call T()
set scl=auto:2-4
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
sign unplace *
normal! zM
call T()
only
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
4,9fold
call T()
set nonu
set nornu
sign unplace *
set fdc=2
sign place 1 line=2 name=a buffer=1
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
wincmd j
call T()
close
call T()
2,5fold
call T()
split
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
normal! zR
call T()
wincmd k
call T()
set scl=auto:2
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set nu
call T()
close
call T()
set nuw=6
call T()
sign place 2 line=2 name=b buffer=1
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
new
set fdc=auto:3
new
setlocal nu
call T()
set nuw=2
wincmd w
set scl=auto:2
set nonu
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set rnu
sign place 2 line=2 name=b buffer=1
call T()
normal! zM
call T()
close
call T()
sign unplace *
2,5fold
setlocal fdc=3
call T()
set scl=no
call T()
setlocal nu
set nuw=2
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set nuw=6
call T()
sign place 4 line=3 name=b group=g buffer=1
call T()
2,5fold
set nuw=2
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set fdc=auto:3
only
call T()
wincmd w
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set fdc=0
call T()
4,9fold
call T()
sign unplace *
call T()
sign place 3 line=9 name=a buffer=1
call T()
set scl=no
call T()
set scl=number
call T()
wincmd p
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
normal! zM
call T()
set nonu
only
set scl=auto
call T()
set nornu
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
setlocal nu
2,5fold
sign place 1 line=2 name=a buffer=1
call T()
1,29d
call T()
set nuw=2
set scl=auto:2-4
set scl=yes:3
call T()
only
wincmd k
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
normal! zM
normal! zM
set fdc=2
call T()
set scl=auto:2
edit f.zzz
call T()
set scl=auto:2
set fdc=2
call T()
1,29d
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
setlocal scl=yes:2
enew
sign place 2 line=2 name=b buffer=1
set fdc=auto:3
call T()
4,9fold
call T()
sign place 3 line=9 name=a buffer=1
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=auto:2
set nuw=6
call T()
sign place 2 line=2 name=b buffer=1
set nuw=6
sign place 2 line=2 name=b buffer=1
wincmd w
call T()
sign place 3 line=9 name=a buffer=1
call T()
set nuw=2
wincmd p
call T()
new
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set nornu
call T()
only
setlocal fdc=3
call T()
setlocal fdc=3
set nu
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
normal! u
call T()
split
call T()
set fdc=auto:3
call T()
sign place 4 line=3 name=b group=g buffer=1
split
call T()
vsplit
call T()
split
new
set nuw=2
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
new
set scl=yes
wincmd k
call T()
set rnu
call T()
normal! zM
sign unplace *
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set fdc=0
only
set scl=auto:2
call T()
set nuw=6
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=no
call T()
setlocal fdc=3
call T()
set fdc=auto:3
normal! zR
set scl=auto:2
vsplit
call T()
set scl=number
call T()
close
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set fdc=auto:3
call T()
1,29d
new
wincmd w
call T()
edit f.zzz
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
new
wincmd k
setlocal fdc=3
wincmd k
close
call T()
sign place 1 line=2 name=a buffer=1
call T()
wincmd p
call T()
set nuw=2
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
vsplit
set fdc=auto:3
set fdc=2
call T()
wincmd p
call T()
4,9fold
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=number
edit f.zzz
call T()
setlocal fdc=3
call T()
set scl=yes
call T()
set scl=yes:3
set fdc=2
set scl=auto:2
call T()
set scl=yes
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set nuw=2
call T()
set scl=number
wincmd j
call T()
close
wincmd j
call T()
set scl=yes
call T()
set nuw=6
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set fdc=auto:3
call T()
normal! u
wincmd w
wincmd j
set scl=auto:2-4
new
sign place 2 line=2 name=b buffer=1
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
sign place 4 line=3 name=b group=g buffer=1
edit f.zzz
call T()
sign place 3 line=9 name=a buffer=1
sign place 2 line=2 name=b buffer=1
normal! zM
call T()
only
set rnu
normal! zR
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set fdc=0
sign place 3 line=9 name=a buffer=1
set nuw=6
call T()
normal! zM
set nu
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=auto:2-4
call T()
set scl=yes
call T()
set nuw=2
call T()
normal! zM
call T()
sign place 1 line=2 name=a buffer=1
call T()
sign place 1 line=2 name=a buffer=1
call T()
set nonu
call T()
sign place 3 line=9 name=a buffer=1
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=yes:3
set nu
sign unplace *
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set fdc=auto:3
call T()
set nu
call T()
set fdc=0
call T()
normal! zM
call T()
set nornu
wincmd k
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
sign unplace *
set scl=no
set scl=yes
set scl=auto:2
call T()
set scl=yes:3
call T()
4,9fold
call T()
set fdc=auto:3
call T()
split
1,29d
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
setlocal fdc=3
sign place 2 line=2 name=b buffer=1
set scl=auto:2-4
call T()
set fdc=auto:3
set fdc=2
call T()
1,29d
set scl=auto:2
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set fdc=auto:3
setlocal nu
sign place 1 line=2 name=a buffer=1
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=yes
set rnu
set fdc=2
call T()
sign place 4 line=3 name=b group=g buffer=1
set nuw=2
normal! zM
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=no
setlocal scl=yes:2
sign unplace *
2,5fold
set rnu
call T()
set fdc=0
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set nonu
call T()
wincmd w
call T()
new
set scl=yes:3
call T()
set fdc=auto:3
normal! zR
wincmd p
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
wincmd j
call T()
sign place 1 line=2 name=a buffer=1
call T()
sign place 1 line=2 name=a buffer=1
wincmd w
call T()
set scl=no
call T()
wincmd k
set scl=auto:2-4
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
split
sign place 4 line=3 name=b group=g buffer=1
split
call T()
set nonu
call T()
vsplit
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
wincmd w
set nuw=6
call T()
set nonu
call T()
normal! u
call T()
set scl=yes
call T()
only
wincmd k
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set nuw=2
call T()
set scl=number
call T()
split
set scl=auto:2-4
call T()
wincmd w
new
set scl=number
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
setlocal nu
set fdc=auto:3
new
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
normal! zM
call T()
sign place 1 line=2 name=a buffer=1
setlocal fdc=3
call T()
set scl=auto:2-4
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
edit f.zzz
set nu
call T()
4,9fold
call T()
sign place 3 line=9 name=a buffer=1
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
sign place 3 line=9 name=a buffer=1
call T()
sign place 2 line=2 name=b buffer=1
normal! zM
set scl=auto:2-4
call T()
set nonu
call T()
set fdc=auto:3
set scl=auto:2
call T()
sign place 4 line=3 name=b group=g buffer=1
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
setlocal fdc=3
set fdc=2
sign place 4 line=3 name=b group=g buffer=1
call T()
set fdc=auto:3
call T()
set fdc=auto:3
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
sign place 1 line=2 name=a buffer=1
call T()
1,29d
call T()
wincmd w
set fdc=2
set fdc=2
wincmd p
call T()
wincmd k
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
setlocal fdc=3
set scl=yes
call T()
wincmd w
call T()
wincmd k
call T()
sign place 4 line=3 name=b group=g buffer=1
set nuw=6
sign place 3 line=9 name=a buffer=1
4,9fold
call T()
set scl=number
set scl=no
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
enew
wincmd p
setlocal fdc=3
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=number
set scl=auto:2-4
call T()
close
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=number
call T()
set scl=yes:3
call T()
new
call T()
setlocal scl=yes:2
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set nornu
sign unplace *
4,9fold
set fdc=auto:3
call T()
set fdc=auto:3
call T()
close
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
sign unplace *
4,9fold
normal! zR
call T()
edit f.zzz
wincmd p
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=auto
wincmd k
call T()
wincmd k
call T()
normal! zR
call T()
set scl=yes:3
call T()
setlocal scl=yes:2
wincmd p
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
new
set nonu
call T()
set nonu
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
normal! u
call T()
setlocal scl=yes:2
call T()
normal! zM
call T()
wincmd j
call T()
set scl=number
sign place 4 line=3 name=b group=g buffer=1
call T()
setlocal fdc=3
close
call T()
sign place 3 line=9 name=a buffer=1
set scl=number
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set fdc=0
call T()
normal! zM
normal! zM
call T()
only
call T()
close
1,29d
call T()
set scl=yes
call T()
set scl=auto
call T()
sign place 2 line=2 name=b buffer=1
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
2,5fold
call T()
vsplit
new
call T()
setlocal nu
set nu
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=auto:2
call T()
set fdc=0
call T()
close
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
new
call T()
vsplit
sign unplace *
new
set scl=number
call T()
set fdc=2
wincmd p
call T()
sign place 2 line=2 name=b buffer=1
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set nu
call T()
sign place 1 line=2 name=a buffer=1
wincmd j
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
wincmd k
set scl=auto:2
call T()
wincmd j
call T()
wincmd w
call T()
new
sign place 2 line=2 name=b buffer=1
call T()
setlocal scl=yes:2
call T()
set scl=auto:2
set scl=number
call T()
close
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=number
wincmd j
call T()
enew
call T()
new
enew
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set nu
call T()
sign place 1 line=2 name=a buffer=1
set scl=auto
edit f.zzz
sign place 2 line=2 name=b buffer=1
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=auto:2
set scl=auto:2
call T()
set nuw=2
call T()
wincmd k
call T()
set scl=auto
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set nu
call T()
set fdc=0
call T()
normal! u
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set fdc=0
call T()
normal! zM
call T()
normal! zM
set nuw=6
call T()
sign place 1 line=2 name=a buffer=1
sign unplace *
setlocal fdc=3
call T()
set nonu
1,29d
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set fdc=auto:3
call T()
split
call T()
set scl=yes:3
wincmd w
call T()
set nornu
call T()
set scl=auto:2-4
wincmd p
set fdc=2
set scl=yes
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set nonu
call T()
setlocal scl=yes:2
call T()
set nuw=6
wincmd j
call T()
set fdc=auto:3
set scl=yes:3
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set nonu
call T()
set scl=yes
sign place 4 line=3 name=b group=g buffer=1
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
sign place 2 line=2 name=b buffer=1
wincmd p
call T()
setlocal fdc=3
call T()
wincmd k
call T()
set fdc=0
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=yes
call T()
set scl=yes
normal! u
sign place 4 line=3 name=b group=g buffer=1
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
normal! u
set scl=auto:2-4
set nuw=2
4,9fold
call T()
set rnu
wincmd w
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
1,29d
call T()
set scl=auto
set fdc=0
set rnu
call T()
only
call T()
set scl=auto:2-4
wincmd j
set fdc=0
call T()
normal! u
set scl=auto
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
sign place 4 line=3 name=b group=g buffer=1
set fdc=auto:3
set scl=number
new
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=auto:2-4
call T()
set fdc=2
call T()
normal! u
call T()
setlocal nu
call T()
set scl=number
call T()
set scl=auto:2-4
call T()
set scl=no
set scl=no
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
split
normal! zM
call T()
4,9fold
call T()
set fdc=2
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
4,9fold
call T()
only
set scl=yes
call T()
setlocal scl=yes:2
normal! u
call T()
sign unplace *
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
split
sign place 2 line=2 name=b buffer=1
call T()
only
new
call T()
2,5fold
call T()
normal! u
call T()
4,9fold
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
sign place 4 line=3 name=b group=g buffer=1
call T()
set nu
call T()
2,5fold
normal! zM
sign place 3 line=9 name=a buffer=1
sign unplace *
set scl=no
close
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=auto:2
call T()
sign place 3 line=9 name=a buffer=1
sign place 3 line=9 name=a buffer=1
call T()
set scl=no
split
set scl=yes
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
close
set scl=auto:2-4
1,29d
call T()
1,29d
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
sign place 4 line=3 name=b group=g buffer=1
set scl=auto:2-4
new
set scl=yes:3
set scl=auto:2-4
setlocal nu
edit f.zzz
call T()
set nonu
new
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set nornu
set scl=yes:3
setlocal fdc=3
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
normal! zM
call T()
normal! zR
call T()
close
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
setlocal nu
setlocal nu
call T()
vsplit
call T()
set scl=auto:2-4
call T()
sign place 1 line=2 name=a buffer=1
call T()
setlocal fdc=3
call T()
set scl=auto
set nornu
call T()
set nuw=6
enew
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
close
call T()
normal! u
sign place 1 line=2 name=a buffer=1
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set fdc=2
set nuw=6
call T()
sign unplace *
sign unplace *
call T()
set nonu
call T()
set fdc=0
call T()
enew
call T()
wincmd p
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
only
wincmd k
2,5fold
call T()
set scl=auto:2
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
sign place 4 line=3 name=b group=g buffer=1
normal! u
call T()
set scl=number
set nornu
call T()
set scl=number
set scl=auto
set nu
call T()
set fdc=0
set scl=number
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=auto:2
normal! u
set scl=number
close
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=auto:2
call T()
setlocal fdc=3
call T()
set scl=auto:2-4
normal! u
call T()
close
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set rnu
set nuw=2
sign place 3 line=9 name=a buffer=1
edit f.zzz
setlocal fdc=3
wincmd j
call T()
edit f.zzz
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
sign place 4 line=3 name=b group=g buffer=1
call T()
edit f.zzz
call T()
wincmd j
set nuw=6
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
sign place 1 line=2 name=a buffer=1
call T()
only
call T()
close
set fdc=auto:3
call T()
set scl=yes:3
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
split
call T()
set scl=number
sign place 1 line=2 name=a buffer=1
set nu
set rnu
call T()
set scl=auto:2
call T()
normal! zR
set scl=auto:2-4
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set rnu
call T()
only
call T()
normal! u
4,9fold
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set nonu
call T()
set scl=yes:3
set nuw=2
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
sign unplace *
setlocal scl=yes:2
call T()
set scl=auto
split
call T()
edit f.zzz
call T()
set nonu
set fdc=2
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
normal! zM
call T()
enew
call T()
set scl=auto:2-4
wincmd w
set scl=number
setlocal scl=yes:2
set fdc=0
call T()
set scl=yes:3
call T()
setlocal scl=yes:2
set fdc=0
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
vsplit
call T()
enew
set scl=yes:3
normal! zR
call T()
new
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set nornu
call T()
4,9fold
call T()
set scl=number
2,5fold
set nornu
sign unplace *
setlocal scl=yes:2
call T()
setlocal fdc=3
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=number
set scl=no
set scl=number
set nonu
call T()
set fdc=auto:3
call T()
4,9fold
set rnu
set fdc=auto:3
set rnu
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set rnu
setlocal nu
set scl=auto
call T()
wincmd p
4,9fold
wincmd j
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
2,5fold
call T()
set nu
setlocal scl=yes:2
call T()
set scl=auto:2-4
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
sign place 1 line=2 name=a buffer=1
sign place 2 line=2 name=b buffer=1
call T()
set nonu
call T()
2,5fold
wincmd j
sign unplace *
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set fdc=2
call T()
sign unplace *
set scl=no
split
set scl=yes
set fdc=0
set nonu
call T()
set nornu
edit f.zzz
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
vsplit
edit f.zzz
set fdc=auto:3
call T()
set scl=number
call T()
wincmd w
set nornu
set scl=auto:2
set nornu
call T()
set nornu
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
new
set nornu
2,5fold
call T()
set scl=no
set scl=number
call T()
setlocal nu
call T()
setlocal scl=yes:2
call T()
set scl=auto:2
call T()
set nu
set nu
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
2,5fold
2,5fold
normal! u
call T()
set nu
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=no
wincmd p
call T()
set nuw=2
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
setlocal fdc=3
wincmd w
call T()
wincmd w
split
call T()
set scl=yes
call T()
sign place 2 line=2 name=b buffer=1
sign place 4 line=3 name=b group=g buffer=1
call T()
normal! u
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
4,9fold
set nuw=2
call T()
sign unplace *
call T()
vsplit
call T()
enew
call T()
2,5fold
call T()
wincmd j
setlocal scl=yes:2
sign place 1 line=2 name=a buffer=1
call T()
sign place 2 line=2 name=b buffer=1
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
wincmd k
call T()
set scl=yes:3
set nuw=2
call T()
setlocal nu
setlocal fdc=3
set rnu
split
call T()
set scl=number
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
sign place 3 line=9 name=a buffer=1
call T()
only
call T()
set nu
call T()
setlocal fdc=3
call T()
set nonu
call T()
vsplit
normal! u
call T()
wincmd w
enew
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set fdc=2
call T()
set fdc=0
call T()
set fdc=auto:3
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set rnu
2,5fold
wincmd w
call T()
normal! zR
sign place 4 line=3 name=b group=g buffer=1
normal! zM
call T()
setlocal scl=yes:2
set scl=auto:2-4
call T()
set scl=number
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
wincmd k
call T()
sign place 1 line=2 name=a buffer=1
only
call T()
sign unplace *
call T()
split
call T()
normal! u
wincmd k
call T()
set nuw=2
call T()
set scl=auto
set scl=no
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=yes:3
wincmd k
call T()
sign place 3 line=9 name=a buffer=1
call T()
normal! zR
call T()
set scl=yes
set scl=auto:2-4
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
sign place 1 line=2 name=a buffer=1
call T()
sign place 3 line=9 name=a buffer=1
call T()
set scl=yes
call T()
set nonu
sign unplace *
call T()
set scl=auto:2-4
sign unplace *
call T()
normal! zR
call T()
setlocal scl=yes:2
call T()
2,5fold
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=no
sign unplace *
normal! u
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
wincmd w
setlocal scl=yes:2
split
set scl=number
set nuw=6
call T()
sign place 4 line=3 name=b group=g buffer=1
sign place 2 line=2 name=b buffer=1
call T()
sign place 4 line=3 name=b group=g buffer=1
call T()
set nu
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=no
call T()
edit f.zzz
split
vsplit
call T()
wincmd k
call T()
sign unplace *
normal! zM
set nonu
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=auto
call T()
set fdc=0
call T()
wincmd w
call T()
split
call T()
setlocal scl=yes:2
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=yes:3
set scl=yes:3
call T()
set scl=number
wincmd k
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set fdc=auto:3
set nuw=2
call T()
set scl=yes:3
call T()
sign place 1 line=2 name=a buffer=1
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=auto
call T()
wincmd k
sign place 4 line=3 name=b group=g buffer=1
set nuw=2
call T()
sign place 4 line=3 name=b group=g buffer=1
call T()
1,29d
call T()
set scl=auto:2-4
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
4,9fold
call T()
split
4,9fold
wincmd k
call T()
set fdc=auto:3
wincmd w
enew
call T()
set scl=yes
new
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
2,5fold
only
set nuw=2
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
sign place 1 line=2 name=a buffer=1
set scl=auto
wincmd p
call T()
wincmd j
call T()
setlocal nu
1,29d
call T()
2,5fold
call T()
set fdc=auto:3
sign unplace *
set scl=yes:3
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
wincmd k
call T()
set rnu
call T()
set nuw=6
call T()
normal! zM
call T()
only
call T()
set nu
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
edit f.zzz
call T()
1,29d
call T()
set scl=yes
call T()
set scl=auto
call T()
set scl=yes:3
call T()
set rnu
wincmd w
call T()
sign place 4 line=3 name=b group=g buffer=1
call T()
set rnu
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=number
call T()
set scl=number
set scl=number
normal! zR
call T()
sign place 3 line=9 name=a buffer=1
call T()
sign place 2 line=2 name=b buffer=1
set rnu
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set nuw=2
call T()
sign place 1 line=2 name=a buffer=1
set nonu
set fdc=0
call T()
wincmd w
sign place 1 line=2 name=a buffer=1
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set nuw=6
sign place 3 line=9 name=a buffer=1
set scl=yes
call T()
normal! zR
vsplit
sign place 1 line=2 name=a buffer=1
call T()
split
call T()
wincmd j
call T()
sign place 2 line=2 name=b buffer=1
call T()
set nuw=6
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set fdc=0
call T()
split
set scl=auto:2
set scl=yes
call T()
wincmd k
set scl=yes
call T()
wincmd j
call T()
set nuw=6
call T()
set scl=number
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
enew
call T()
set rnu
call T()
set nuw=2
call T()
normal! zM
enew
call T()
set scl=number
call T()
setlocal nu
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=auto
normal! u
call T()
set nuw=2
call T()
split
set scl=auto:2
call T()
wincmd w
1,29d
call T()
set fdc=auto:3
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
setlocal fdc=3
sign place 3 line=9 name=a buffer=1
call T()
enew
sign place 4 line=3 name=b group=g buffer=1
setlocal scl=yes:2
call T()
setlocal nu
call T()
set nonu
set fdc=auto:3
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
sign place 3 line=9 name=a buffer=1
wincmd p
call T()
setlocal nu
call T()
set rnu
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set nuw=6
call T()
sign place 1 line=2 name=a buffer=1
call T()
set fdc=0
1,29d
sign unplace *
only
wincmd k
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set fdc=auto:3
call T()
set fdc=auto:3
call T()
sign place 2 line=2 name=b buffer=1
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
1,29d
set scl=number
sign unplace *
set nuw=6
split
set scl=yes
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=auto:2
setlocal fdc=3
call T()
set nuw=6
call T()
set nornu
call T()
setlocal scl=yes:2
set nornu
sign unplace *
call T()
normal! zR
wincmd k
wincmd p
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=auto:2-4
call T()
set nornu
call T()
set nonu
sign place 3 line=9 name=a buffer=1
call T()
set fdc=0
normal! zM
call T()
1,29d
normal! zR
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
vsplit
setlocal fdc=3
edit f.zzz
call T()
set scl=yes
1,29d
call T()
set nornu
call T()
vsplit
1,29d
call T()
1,29d
set scl=no
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
split
close
set nuw=6
setlocal nu
normal! zM
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
split
call T()
edit f.zzz
edit f.zzz
call T()
edit f.zzz
call T()
wincmd k
set rnu
enew
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
vsplit
call T()
normal! zM
setlocal fdc=3
normal! zM
call T()
close
call T()
set nu
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=number
call T()
set scl=yes:3
1,29d
call T()
wincmd j
wincmd j
call T()
new
set scl=yes
call T()
only
call T()
new
set nu
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set nornu
call T()
set scl=number
setlocal nu
call T()
set nu
wincmd w
call T()
setlocal fdc=3
only
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=auto:2-4
call T()
enew
call T()
sign unplace *
call T()
normal! zR
set scl=auto
call T()
sign place 1 line=2 name=a buffer=1
set nornu
set fdc=2
4,9fold
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
setlocal scl=yes:2
wincmd k
4,9fold
call T()
set fdc=0
set scl=yes:3
call T()
normal! zR
call T()
wincmd j
call T()
wincmd j
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
wincmd p
call T()
sign place 1 line=2 name=a buffer=1
only
call T()
set scl=yes:3
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
1,29d
call T()
enew
sign place 1 line=2 name=a buffer=1
close
call T()
set scl=yes:3
new
call T()
2,5fold
set scl=yes:3
sign place 3 line=9 name=a buffer=1
call T()
set fdc=auto:3
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
wincmd w
edit f.zzz
call T()
enew
set fdc=0
call T()
enew
call T()
setlocal scl=yes:2
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set fdc=0
vsplit
call T()
normal! u
call T()
setlocal nu
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
setlocal fdc=3
set scl=auto
set scl=yes:3
setlocal nu
enew
wincmd j
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set nonu
call T()
2,5fold
call T()
normal! zM
wincmd p
setlocal scl=yes:2
call T()
wincmd k
only
call T()
normal! zR
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
normal! zM
call T()
close
sign place 4 line=3 name=b group=g buffer=1
call T()
set scl=yes:3
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
normal! u
call T()
wincmd k
call T()
set nuw=6
set nuw=2
call T()
set scl=yes:3
sign place 3 line=9 name=a buffer=1
wincmd p
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set nuw=2
call T()
set scl=auto:2-4
setlocal scl=yes:2
call T()
2,5fold
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=number
call T()
new
set scl=yes:3
call T()
new
setlocal scl=yes:2
new
only
call T()
set fdc=2
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set fdc=0
set fdc=2
sign place 2 line=2 name=b buffer=1
call T()
set scl=number
call T()
close
wincmd p
set nu
setlocal fdc=3
set scl=yes:3
set scl=auto
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
sign place 1 line=2 name=a buffer=1
normal! u
call T()
set scl=auto
set scl=no
call T()
set scl=auto:2
call T()
set nuw=2
call T()
set fdc=auto:3
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
edit f.zzz
new
set scl=yes
set fdc=0
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=auto
wincmd p
call T()
wincmd w
call T()
set nuw=2
set fdc=0
normal! zR
set scl=number
call T()
setlocal scl=yes:2
call T()
only
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set nuw=6
call T()
sign place 2 line=2 name=b buffer=1
setlocal nu
4,9fold
call T()
setlocal scl=yes:2
setlocal nu
call T()
normal! u
call T()
wincmd j
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=yes:3
edit f.zzz
call T()
vsplit
call T()
sign unplace *
call T()
set fdc=0
call T()
set scl=number
call T()
enew
set nuw=2
call T()
set scl=yes
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
2,5fold
normal! u
call T()
sign place 4 line=3 name=b group=g buffer=1
call T()
4,9fold
call T()
set nuw=6
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=no
set scl=number
wincmd w
wincmd k
set scl=number
wincmd p
sign place 2 line=2 name=b buffer=1
set nu
sign unplace *
set nornu
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
sign place 4 line=3 name=b group=g buffer=1
call T()
set nornu
call T()
set nuw=2
call T()
edit f.zzz
call T()
set fdc=2
set scl=number
enew
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
sign place 4 line=3 name=b group=g buffer=1
sign place 4 line=3 name=b group=g buffer=1
call T()
normal! u
set scl=auto
1,29d
call T()
wincmd k
call T()
edit f.zzz
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
split
wincmd p
call T()
enew
call T()
edit f.zzz
call T()
sign unplace *
1,29d
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
sign place 2 line=2 name=b buffer=1
wincmd w
setlocal fdc=3
sign place 4 line=3 name=b group=g buffer=1
close
call T()
4,9fold
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
setlocal nu
call T()
new
set nu
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
sign place 2 line=2 name=b buffer=1
set scl=auto
call T()
only
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
1,29d
call T()
set scl=number
call T()
set scl=auto:2
set scl=auto:2-4
split
sign place 4 line=3 name=b group=g buffer=1
call T()
edit f.zzz
set scl=yes
set nu
normal! zM
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
wincmd p
close
set nornu
setlocal nu
wincmd k
1,29d
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=auto
call T()
1,29d
set scl=yes
wincmd k
call T()
normal! zM
setlocal scl=yes:2
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=auto:2
call T()
set nuw=6
call T()
set fdc=0
call T()
wincmd p
2,5fold
call T()
set nu
call T()
sign place 2 line=2 name=b buffer=1
set nuw=2
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
setlocal fdc=3
call T()
set fdc=2
sign unplace *
normal! u
call T()
set scl=number
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
normal! u
call T()
2,5fold
call T()
set scl=auto
set fdc=2
set nu
call T()
new
call T()
normal! zM
call T()
split
call T()
set scl=yes:3
call T()
set scl=yes:3
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
sign unplace *
call T()
enew
call T()
sign unplace *
sign place 2 line=2 name=b buffer=1
set fdc=auto:3
call T()
set scl=auto:2-4
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
normal! u
call T()
sign place 1 line=2 name=a buffer=1
call T()
vsplit
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
edit f.zzz
1,29d
wincmd w
call T()
new
call T()
normal! zR
call T()
vsplit
call T()
set fdc=2
wincmd j
set fdc=0
call T()
vsplit
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=no
set fdc=2
call T()
edit f.zzz
split
setlocal fdc=3
only
normal! u
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
wincmd k
call T()
sign place 3 line=9 name=a buffer=1
vsplit
set fdc=0
set scl=auto:2
call T()
1,29d
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
wincmd k
call T()
setlocal fdc=3
call T()
wincmd k
call T()
set nonu
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=number
call T()
wincmd k
wincmd p
edit f.zzz
setlocal scl=yes:2
call T()
setlocal scl=yes:2
vsplit
call T()
set scl=yes:3
call T()
normal! u
set fdc=2
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set nonu
sign place 2 line=2 name=b buffer=1
call T()
set rnu
set nonu
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
sign place 4 line=3 name=b group=g buffer=1
sign place 3 line=9 name=a buffer=1
call T()
sign place 1 line=2 name=a buffer=1
call T()
1,29d
call T()
normal! u
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
wincmd w
new
4,9fold
4,9fold
call T()
set scl=number
call T()
setlocal fdc=3
set nu
call T()
sign place 1 line=2 name=a buffer=1
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set fdc=0
wincmd p
sign place 3 line=9 name=a buffer=1
call T()
wincmd p
call T()
set fdc=auto:3
wincmd j
call T()
sign place 1 line=2 name=a buffer=1
call T()
setlocal fdc=3
call T()
setlocal fdc=3
set scl=auto
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=no
set nuw=2
set nu
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set rnu
call T()
set fdc=2
call T()
wincmd w
call T()
set fdc=0
set fdc=0
call T()
sign place 2 line=2 name=b buffer=1
sign place 1 line=2 name=a buffer=1
setlocal fdc=3
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=auto:2-4
call T()
set rnu
wincmd p
call T()
normal! zM
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
sign place 2 line=2 name=b buffer=1
call T()
set scl=auto
call T()
1,29d
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=number
set nuw=2
sign place 2 line=2 name=b buffer=1
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
setlocal scl=yes:2
setlocal scl=yes:2
4,9fold
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
sign place 4 line=3 name=b group=g buffer=1
wincmd j
set fdc=0
call T()
set rnu
enew
setlocal fdc=3
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
sign place 4 line=3 name=b group=g buffer=1
call T()
edit f.zzz
set nonu
set nu
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
sign place 3 line=9 name=a buffer=1
call T()
only
setlocal nu
call T()
sign place 2 line=2 name=b buffer=1
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
2,5fold
set scl=number
call T()
set fdc=0
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=yes
call T()
set rnu
call T()
normal! zM
sign place 2 line=2 name=b buffer=1
call T()
set nu
call T()
edit f.zzz
set scl=auto:2
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
sign place 4 line=3 name=b group=g buffer=1
call T()
set scl=auto:2-4
call T()
vsplit
split
call T()
only
set fdc=auto:3
call T()
vsplit
call T()
sign place 2 line=2 name=b buffer=1
split
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set nuw=2
set fdc=0
call T()
sign place 4 line=3 name=b group=g buffer=1
call T()
new
wincmd k
call T()
enew
only
set nuw=6
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=yes:3
sign place 2 line=2 name=b buffer=1
enew
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
close
close
wincmd w
set fdc=auto:3
call T()
set scl=yes:3
set nu
2,5fold
set nuw=6
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
normal! u
call T()
setlocal fdc=3
wincmd p
split
2,5fold
call T()
set nuw=6
call T()
set nuw=6
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
sign place 4 line=3 name=b group=g buffer=1
normal! zR
call T()
close
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set nonu
call T()
set scl=yes
call T()
set rnu
sign place 3 line=9 name=a buffer=1
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
normal! zR
only
set scl=auto:2
call T()
edit f.zzz
sign place 2 line=2 name=b buffer=1
call T()
sign place 4 line=3 name=b group=g buffer=1
call T()
normal! zR
call T()
set nonu
normal! zR
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
1,29d
call T()
setlocal scl=yes:2
split
call T()
set nuw=6
call T()
set scl=auto
call T()
4,9fold
call T()
setlocal nu
call T()
setlocal nu
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=auto
call T()
set fdc=0
call T()
normal! zR
call T()
wincmd w
call T()
normal! zM
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
setlocal nu
call T()
setlocal fdc=3
call T()
set scl=auto:2-4
split
call T()
sign place 1 line=2 name=a buffer=1
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=number
call T()
4,9fold
call T()
setlocal scl=yes:2
call T()
set fdc=0
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
setlocal fdc=3
normal! zR
call T()
set nuw=2
set scl=auto
close
set scl=auto:2
enew
sign place 1 line=2 name=a buffer=1
call T()
set nuw=2
wincmd j
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
enew
call T()
set scl=auto
call T()
sign place 2 line=2 name=b buffer=1
call T()
close
wincmd k
call T()
sign place 1 line=2 name=a buffer=1
setlocal fdc=3
sign place 3 line=9 name=a buffer=1
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=auto:2
call T()
set nonu
split
set fdc=2
set scl=auto:2-4
call T()
setlocal fdc=3
call T()
only
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
split
setlocal scl=yes:2
set rnu
set scl=auto:2-4
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
sign place 2 line=2 name=b buffer=1
sign unplace *
call T()
sign place 4 line=3 name=b group=g buffer=1
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=auto
call T()
set fdc=auto:3
call T()
close
sign place 4 line=3 name=b group=g buffer=1
set fdc=2
vsplit
sign place 3 line=9 name=a buffer=1
call T()
only
call T()
wincmd k
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set nu
call T()
set nuw=2
set scl=auto:2-4
call T()
set scl=yes:3
call T()
new
setlocal scl=yes:2
call T()
set scl=yes:3
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=number
call T()
set nu
sign place 3 line=9 name=a buffer=1
wincmd j
wincmd w
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
split
call T()
sign place 2 line=2 name=b buffer=1
call T()
normal! zM
set fdc=0
call T()
4,9fold
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
1,29d
set scl=auto
sign place 3 line=9 name=a buffer=1
setlocal nu
set scl=yes
setlocal nu
call T()
set nuw=6
normal! zR
call T()
normal! zM
call T()
1,29d
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
4,9fold
call T()
sign place 1 line=2 name=a buffer=1
set scl=number
wincmd j
set nonu
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
setlocal scl=yes:2
call T()
setlocal fdc=3
edit f.zzz
call T()
set scl=yes
set scl=yes:3
split
setlocal nu
wincmd w
sign place 3 line=9 name=a buffer=1
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
normal! zM
call T()
enew
call T()
normal! zM
call T()
wincmd j
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set nuw=6
call T()
set scl=auto
call T()
wincmd w
set nornu
call T()
set scl=auto:2
call T()
edit f.zzz
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
only
call T()
split
wincmd p
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
4,9fold
call T()
set rnu
call T()
sign place 3 line=9 name=a buffer=1
call T()
set nonu
call T()
wincmd k
2,5fold
call T()
edit f.zzz
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=yes
close
call T()
close
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
setlocal fdc=3
call T()
close
normal! u
set fdc=2
call T()
set scl=number
wincmd j
new
call T()
set nuw=2
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
sign place 1 line=2 name=a buffer=1
call T()
sign place 1 line=2 name=a buffer=1
call T()
wincmd j
call T()
set scl=auto
call T()
wincmd k
set scl=auto
set nuw=2
vsplit
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
normal! zR
setlocal nu
call T()
set scl=auto:2
new
set rnu
set fdc=2
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
normal! u
set nuw=2
call T()
sign place 2 line=2 name=b buffer=1
call T()
set scl=auto:2
call T()
1,29d
call T()
set nuw=2
setlocal nu
wincmd j
set fdc=0
call T()
set rnu
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
only
normal! u
call T()
2,5fold
call T()
only
normal! zR
1,29d
call T()
set fdc=2
call T()
wincmd k
call T()
set scl=auto:2-4
enew
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
wincmd j
call T()
setlocal fdc=3
call T()
wincmd j
normal! zM
call T()
set scl=yes:3
1,29d
set nu
call T()
sign place 4 line=3 name=b group=g buffer=1
call T()
normal! zR
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set rnu
call T()
set scl=auto:2
call T()
wincmd k
sign place 2 line=2 name=b buffer=1
call T()
set scl=auto
set fdc=0
setlocal scl=yes:2
1,29d
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
setlocal nu
set scl=auto:2-4
4,9fold
call T()
set fdc=2
set nonu
call T()
set scl=auto:2-4
call T()
new
call T()
normal! zR
call T()
set scl=number
wincmd k
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
sign place 4 line=3 name=b group=g buffer=1
set scl=yes:3
set fdc=0
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=auto:2
call T()
wincmd k
wincmd p
call T()
split
set nornu
call T()
normal! zM
call T()
wincmd k
call T()
normal! zR
sign place 4 line=3 name=b group=g buffer=1
call T()
normal! zR
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
normal! u
call T()
set scl=auto:2
call T()
vsplit
call T()
set scl=yes:3
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set fdc=2
sign place 2 line=2 name=b buffer=1
call T()
1,29d
normal! u
call T()
set scl=auto
call T()
1,29d
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=no
call T()
set nonu
call T()
sign place 1 line=2 name=a buffer=1
call T()
set nuw=6
set fdc=0
set nuw=6
call T()
new
call T()
normal! zM
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
normal! zR
set fdc=0
call T()
set fdc=2
normal! u
call T()
sign unplace *
set nuw=2
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
wincmd k
call T()
setlocal fdc=3
call T()
set nonu
call T()
edit f.zzz
set scl=yes:3
call T()
normal! zM
call T()
only
set fdc=0
set fdc=auto:3
call T()
set rnu
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
split
set scl=number
4,9fold
call T()
only
set fdc=auto:3
setlocal scl=yes:2
setlocal scl=yes:2
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set nonu
set fdc=0
call T()
setlocal nu
new
edit f.zzz
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=auto:2
setlocal scl=yes:2
set scl=number
call T()
vsplit
call T()
normal! zR
call T()
sign place 4 line=3 name=b group=g buffer=1
vsplit
new
set fdc=0
call T()
set nuw=2
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
close
call T()
normal! u
set nonu
split
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
sign place 2 line=2 name=b buffer=1
set nonu
set rnu
call T()
close
call T()
set scl=no
call T()
set scl=no
vsplit
set nuw=6
only
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set fdc=auto:3
set nornu
close
sign place 4 line=3 name=b group=g buffer=1
call T()
set nornu
set rnu
enew
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
sign place 4 line=3 name=b group=g buffer=1
set nornu
call T()
sign unplace *
2,5fold
set scl=yes:3
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=number
setlocal fdc=3
sign place 1 line=2 name=a buffer=1
call T()
setlocal nu
set fdc=auto:3
1,29d
call T()
sign place 2 line=2 name=b buffer=1
close
wincmd w
call T()
sign place 2 line=2 name=b buffer=1
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
wincmd k
set scl=auto:2-4
set nornu
call T()
set fdc=0
2,5fold
call T()
set nonu
call T()
set nuw=2
call T()
sign place 1 line=2 name=a buffer=1
call T()
wincmd p
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
setlocal fdc=3
call T()
vsplit
set nu
call T()
vsplit
only
setlocal fdc=3
call T()
set fdc=0
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
setlocal fdc=3
call T()
set nuw=6
call T()
set fdc=0
sign unplace *
set nuw=2
wincmd w
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
setlocal nu
call T()
set scl=yes:3
call T()
set scl=auto:2-4
set fdc=0
2,5fold
call T()
close
setlocal scl=yes:2
call T()
normal! u
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set rnu
call T()
set scl=auto
set nornu
call T()
sign place 2 line=2 name=b buffer=1
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set nu
call T()
normal! zR
set scl=auto:2
call T()
new
set fdc=auto:3
call T()
edit f.zzz
call T()
set scl=auto
sign place 2 line=2 name=b buffer=1
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
enew
4,9fold
call T()
normal! zR
wincmd k
call T()
set nu
call T()
set fdc=auto:3
call T()
set scl=yes
split
call T()
set scl=auto:2-4
call T()
set fdc=0
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
sign place 1 line=2 name=a buffer=1
call T()
new
setlocal fdc=3
new
sign place 4 line=3 name=b group=g buffer=1
setlocal scl=yes:2
set fdc=auto:3
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
edit f.zzz
set fdc=2
sign place 4 line=3 name=b group=g buffer=1
sign unplace *
call T()
normal! u
call T()
set fdc=0
sign place 3 line=9 name=a buffer=1
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
sign place 4 line=3 name=b group=g buffer=1
setlocal nu
set nuw=6
set fdc=0
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
sign place 2 line=2 name=b buffer=1
set nu
set nuw=2
set scl=number
call T()
set scl=yes:3
normal! u
edit f.zzz
only
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
wincmd w
sign place 2 line=2 name=b buffer=1
set scl=number
setlocal scl=yes:2
call T()
1,29d
call T()
sign place 4 line=3 name=b group=g buffer=1
close
set nuw=6
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set fdc=2
call T()
normal! zM
call T()
2,5fold
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
wincmd w
call T()
wincmd p
call T()
set fdc=2
only
set scl=yes:3
call T()
sign place 3 line=9 name=a buffer=1
call T()
wincmd p
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=yes
set fdc=auto:3
call T()
vsplit
call T()
set scl=auto:2
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
sign place 3 line=9 name=a buffer=1
call T()
wincmd p
new
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set fdc=auto:3
setlocal fdc=3
set scl=yes:3
call T()
setlocal scl=yes:2
set scl=auto:2-4
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
sign unplace *
wincmd j
wincmd p
call T()
setlocal fdc=3
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set fdc=0
set scl=auto:2
set scl=yes
setlocal nu
call T()
edit f.zzz
call T()
sign place 4 line=3 name=b group=g buffer=1
set nonu
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set nuw=2
call T()
close
call T()
close
wincmd k
call T()
sign place 2 line=2 name=b buffer=1
set scl=yes:3
wincmd j
call T()
setlocal fdc=3
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=yes
set nornu
call T()
set nuw=2
set nornu
call T()
split
call T()
setlocal fdc=3
call T()
sign place 1 line=2 name=a buffer=1
call T()
setlocal scl=yes:2
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
wincmd k
only
wincmd j
call T()
wincmd p
set rnu
set fdc=auto:3
call T()
4,9fold
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
setlocal nu
set scl=auto:2-4
call T()
wincmd w
call T()
edit f.zzz
set scl=auto:2-4
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set scl=auto:2-4
set fdc=0
setlocal nu
enew
set scl=yes:3
sign place 1 line=2 name=a buffer=1
call T()
new
call T()
set nuw=6
call T()
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set fdc=2
call T()
only
call T()
set rnu
call T()
wincmd k
setlocal nu
call T()
set scl=yes:3
call T()
set nuw=2
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set fdc=auto:3
wincmd p
set scl=auto
call T()
2,5fold
wincmd j
call T()
set scl=auto:2-4
call T()
"---
call writefile(map(range(1, 30), '"line " . v:val'), 'f.zzz')
edit f.zzz
sign define a text=A
sign define b text=BB
function! T() abort
  echo map(getwininfo(), {_, w -> [w.winnr, w.textoff, w.botline, w.height, w.width]})
endfunction
set rnu
call T()
split
call T()
set nu
call T()
call T()
