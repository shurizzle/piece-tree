set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 25\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! j"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 10\<C-E>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=11
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 30\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-Y>"
echo line("w0") line("w$") line(".") col(".") winline()