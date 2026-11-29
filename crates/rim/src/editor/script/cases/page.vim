set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 2\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
redraw
execute "normal! 10G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 5\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 30G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 3
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, repeat([repeat("xy", 100)], 30))
vs
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 8
redraw
execute "normal! 3G"
execute "normal! 150|"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 100)], 30))
sp | resize 3
redraw
execute "normal! 5G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
sp | resize 8
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 4\<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 100\<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=5
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! 20G"
execute "normal! $"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! 3\<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
redraw
execute "normal! 30G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
sp | resize 8
redraw
execute "normal! 50G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" some text\""))
vs
redraw
execute "normal! 7G"
execute "normal! 5l"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
"---
set ts=8 sw=8 noet so=2
call setline(1, map(range(1, 60), "repeat(\"y\", (v:val * 37) % 300)"))
vs
redraw
execute "normal! G"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-F>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-D>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-U>"
echo line("w0") line("w$") line(".") col(".") winline()
execute "normal! \<C-B>"
echo line("w0") line("w$") line(".") col(".") winline()