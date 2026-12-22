set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=3 sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=3 sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 55G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=3 sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 10k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=3 sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 50G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=3 sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-F>\<C-F>\<C-F>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=3 sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-E>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-Y>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=3 sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zb"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zt"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=3 sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 58Gzz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! gg"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=3 sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=3 sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 55G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=3 sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 10k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=3 sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 50G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=3 sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-F>\<C-F>\<C-F>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=3 sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-E>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-Y>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=3 sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zb"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zt"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=3 sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 58Gzz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! gg"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=999 sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=999 sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 55G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=999 sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 10k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=999 sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 50G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=999 sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-F>\<C-F>\<C-F>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=999 sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-E>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-Y>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=999 sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zb"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zt"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=999 sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 58Gzz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! gg"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=999 sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=999 sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 55G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=999 sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 10k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=999 sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 50G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=999 sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-F>\<C-F>\<C-F>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=999 sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-E>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-Y>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=999 sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zb"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zt"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=999 sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 58Gzz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! gg"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=5 sop=0
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=5 sop=0
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 55G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=5 sop=0
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 10k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=5 sop=0
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 50G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=5 sop=0
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-F>\<C-F>\<C-F>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=5 sop=0
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-E>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-Y>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=5 sop=0
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zb"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zt"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=5 sop=0
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 58Gzz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! gg"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=5 sop=0
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=5 sop=0
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 55G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=5 sop=0
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 10k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=5 sop=0
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 50G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=5 sop=0
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-F>\<C-F>\<C-F>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=5 sop=0
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-E>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-Y>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=5 sop=0
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zb"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zt"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=5 sop=0
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 58Gzz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! gg"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=0 sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=0 sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 55G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=0 sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 10k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=0 sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 50G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=0 sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-F>\<C-F>\<C-F>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=0 sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-E>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-Y>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=0 sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zb"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zt"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=0 sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 58Gzz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! gg"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=0 sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=0 sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 55G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=0 sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 10k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=0 sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 50G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=0 sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-F>\<C-F>\<C-F>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=0 sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-E>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-Y>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=0 sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zb"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zt"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=0 sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 58Gzz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! gg"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=5 | setlocal sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=5 | setlocal sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 55G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=5 | setlocal sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 10k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=5 | setlocal sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 50G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=5 | setlocal sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-F>\<C-F>\<C-F>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=5 | setlocal sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-E>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-Y>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=5 | setlocal sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zb"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zt"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=5 | setlocal sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 58Gzz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! gg"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=5 | setlocal sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=5 | setlocal sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 55G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=5 | setlocal sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 10k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=5 | setlocal sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 50G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=5 | setlocal sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-F>\<C-F>\<C-F>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=5 | setlocal sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-E>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-Y>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=5 | setlocal sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zb"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zt"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=5 | setlocal sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 58Gzz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! gg"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=5 sop=1 | setlocal sop=0
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=5 sop=1 | setlocal sop=0
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 55G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=5 sop=1 | setlocal sop=0
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 10k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=5 sop=1 | setlocal sop=0
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 50G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=5 sop=1 | setlocal sop=0
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-F>\<C-F>\<C-F>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=5 sop=1 | setlocal sop=0
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-E>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-Y>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=5 sop=1 | setlocal sop=0
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zb"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zt"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=5 sop=1 | setlocal sop=0
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 58Gzz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! gg"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=5 sop=1 | setlocal sop=0
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=5 sop=1 | setlocal sop=0
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 55G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=5 sop=1 | setlocal sop=0
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 10k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=5 sop=1 | setlocal sop=0
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 50G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=5 sop=1 | setlocal sop=0
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-F>\<C-F>\<C-F>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=5 sop=1 | setlocal sop=0
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-E>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-Y>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=5 sop=1 | setlocal sop=0
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zb"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zt"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=5 sop=1 | setlocal sop=0
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 58Gzz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! gg"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set sop=1 | setlocal so=4
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set sop=1 | setlocal so=4
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 55G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set sop=1 | setlocal so=4
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 10k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set sop=1 | setlocal so=4
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 50G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set sop=1 | setlocal so=4
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-F>\<C-F>\<C-F>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set sop=1 | setlocal so=4
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-E>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-Y>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set sop=1 | setlocal so=4
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zb"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zt"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set sop=1 | setlocal so=4
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 58Gzz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! gg"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set sop=1 | setlocal so=4
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set sop=1 | setlocal so=4
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 55G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set sop=1 | setlocal so=4
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 10k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set sop=1 | setlocal so=4
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 50G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set sop=1 | setlocal so=4
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-F>\<C-F>\<C-F>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set sop=1 | setlocal so=4
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-E>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-Y>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set sop=1 | setlocal so=4
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zb"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zt"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set sop=1 | setlocal so=4
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 58Gzz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! gg"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=4 sop=1 | setlocal sop=-1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=4 sop=1 | setlocal sop=-1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 55G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=4 sop=1 | setlocal sop=-1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 10k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=4 sop=1 | setlocal sop=-1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 50G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=4 sop=1 | setlocal sop=-1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-F>\<C-F>\<C-F>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=4 sop=1 | setlocal sop=-1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-E>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-Y>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=4 sop=1 | setlocal sop=-1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zb"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zt"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=4 sop=1 | setlocal sop=-1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 58Gzz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! gg"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=4 sop=1 | setlocal sop=-1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=4 sop=1 | setlocal sop=-1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 55G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=4 sop=1 | setlocal sop=-1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 10k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=4 sop=1 | setlocal sop=-1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 50G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=4 sop=1 | setlocal sop=-1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-F>\<C-F>\<C-F>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=4 sop=1 | setlocal sop=-1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-E>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-Y>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=4 sop=1 | setlocal sop=-1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zb"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zt"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=4 sop=1 | setlocal sop=-1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 58Gzz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! gg"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=3 sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=3 sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 55G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=3 sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 10k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=3 sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 50G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=3 sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-F>\<C-F>\<C-F>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=3 sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-E>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-Y>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=3 sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zb"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zt"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=3 sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 58Gzz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! gg"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=3 sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=3 sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 55G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=3 sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 10k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=3 sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 50G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=3 sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-F>\<C-F>\<C-F>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=3 sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-E>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-Y>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=3 sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zb"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zt"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=3 sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 58Gzz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! gg"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=999 sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=999 sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 55G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=999 sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 10k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=999 sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 50G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=999 sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-F>\<C-F>\<C-F>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=999 sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-E>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-Y>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=999 sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zb"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zt"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=999 sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 58Gzz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! gg"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=999 sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=999 sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 55G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=999 sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 10k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=999 sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 50G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=999 sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-F>\<C-F>\<C-F>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=999 sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-E>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-Y>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=999 sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zb"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zt"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=999 sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 58Gzz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! gg"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=5 sop=0
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=5 sop=0
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 55G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=5 sop=0
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 10k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=5 sop=0
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 50G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=5 sop=0
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-F>\<C-F>\<C-F>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=5 sop=0
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-E>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-Y>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=5 sop=0
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zb"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zt"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=5 sop=0
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 58Gzz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! gg"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=5 sop=0
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=5 sop=0
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 55G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=5 sop=0
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 10k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=5 sop=0
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 50G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=5 sop=0
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-F>\<C-F>\<C-F>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=5 sop=0
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-E>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-Y>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=5 sop=0
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zb"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zt"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=5 sop=0
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 58Gzz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! gg"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=0 sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=0 sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 55G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=0 sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 10k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=0 sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 50G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=0 sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-F>\<C-F>\<C-F>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=0 sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-E>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-Y>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=0 sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zb"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zt"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=0 sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 58Gzz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! gg"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=0 sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=0 sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 55G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=0 sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 10k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=0 sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 50G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=0 sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-F>\<C-F>\<C-F>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=0 sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-E>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-Y>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=0 sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zb"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zt"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=0 sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 58Gzz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! gg"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=5 | setlocal sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=5 | setlocal sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 55G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=5 | setlocal sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 10k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=5 | setlocal sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 50G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=5 | setlocal sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-F>\<C-F>\<C-F>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=5 | setlocal sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-E>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-Y>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=5 | setlocal sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zb"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zt"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=5 | setlocal sop=1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 58Gzz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! gg"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=5 | setlocal sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=5 | setlocal sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 55G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=5 | setlocal sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 10k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=5 | setlocal sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 50G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=5 | setlocal sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-F>\<C-F>\<C-F>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=5 | setlocal sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-E>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-Y>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=5 | setlocal sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zb"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zt"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=5 | setlocal sop=1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 58Gzz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! gg"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=5 sop=1 | setlocal sop=0
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=5 sop=1 | setlocal sop=0
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 55G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=5 sop=1 | setlocal sop=0
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 10k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=5 sop=1 | setlocal sop=0
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 50G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=5 sop=1 | setlocal sop=0
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-F>\<C-F>\<C-F>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=5 sop=1 | setlocal sop=0
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-E>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-Y>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=5 sop=1 | setlocal sop=0
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zb"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zt"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=5 sop=1 | setlocal sop=0
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 58Gzz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! gg"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=5 sop=1 | setlocal sop=0
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=5 sop=1 | setlocal sop=0
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 55G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=5 sop=1 | setlocal sop=0
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 10k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=5 sop=1 | setlocal sop=0
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 50G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=5 sop=1 | setlocal sop=0
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-F>\<C-F>\<C-F>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=5 sop=1 | setlocal sop=0
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-E>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-Y>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=5 sop=1 | setlocal sop=0
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zb"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zt"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=5 sop=1 | setlocal sop=0
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 58Gzz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! gg"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set sop=1 | setlocal so=4
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set sop=1 | setlocal so=4
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 55G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set sop=1 | setlocal so=4
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 10k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set sop=1 | setlocal so=4
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 50G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set sop=1 | setlocal so=4
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-F>\<C-F>\<C-F>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set sop=1 | setlocal so=4
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-E>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-Y>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set sop=1 | setlocal so=4
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zb"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zt"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set sop=1 | setlocal so=4
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 58Gzz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! gg"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set sop=1 | setlocal so=4
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set sop=1 | setlocal so=4
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 55G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set sop=1 | setlocal so=4
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 10k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set sop=1 | setlocal so=4
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 50G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set sop=1 | setlocal so=4
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-F>\<C-F>\<C-F>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set sop=1 | setlocal so=4
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-E>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-Y>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set sop=1 | setlocal so=4
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zb"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zt"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set sop=1 | setlocal so=4
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 58Gzz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! gg"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=4 sop=1 | setlocal sop=-1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=4 sop=1 | setlocal sop=-1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 55G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=4 sop=1 | setlocal sop=-1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 10k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=4 sop=1 | setlocal sop=-1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 50G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=4 sop=1 | setlocal sop=-1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-F>\<C-F>\<C-F>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=4 sop=1 | setlocal sop=-1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-E>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-Y>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=4 sop=1 | setlocal sop=-1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zb"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zt"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=4 sop=1 | setlocal sop=-1
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 58Gzz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! gg"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=4 sop=1 | setlocal sop=-1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=4 sop=1 | setlocal sop=-1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 55G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=4 sop=1 | setlocal sop=-1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 10k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=4 sop=1 | setlocal sop=-1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 50G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=4 sop=1 | setlocal sop=-1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-F>\<C-F>\<C-F>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=4 sop=1 | setlocal sop=-1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-E>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-Y>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=4 sop=1 | setlocal sop=-1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zb"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zt"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! zz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "repeat(\"w\", (v:val * 37) % 200 + 1)"))
set so=4 sop=1 | setlocal sop=-1
sp | resize 9
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 58Gzz"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! gg"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=5 sop=1
set fdm=manual | 40,50fold
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=5 sop=1
set fdm=manual | 40,50fold
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 55G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! j"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=5 sop=1
set fdm=manual | 40,50fold
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 10k"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set ts=8 sw=8 noet
call setline(1, map(range(1, 60), "\"l\" . v:val"))
set so=5 sop=1
set fdm=manual | 40,50fold
redraw
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! 50G"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
execute "normal! \<C-D>"
echo line("w0") line("w$") winline() line(".") &l:so &l:sop
"---
set sop=-1
echo &sop &g:sop &l:sop
setlocal sop=-2
setlocal sop=2
echo &sop &g:sop &l:sop
setlocal sop?
set sop?
setlocal sop<
echo &sop &g:sop &l:sop
setlocal sop=-1
echo &sop &g:sop &l:sop
setglobal sop=3
split
echo &sop &g:sop &l:sop
