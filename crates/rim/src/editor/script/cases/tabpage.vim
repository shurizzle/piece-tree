for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
tabnew
tabnew
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabedit b.x
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabedit
echo bufname() &modified
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabfind c.x
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabfind nosuch.x
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
tabnew
tabfirst
tabnew a.x
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
tabnew
0tabnew a.x
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
tabnew
1tabnew a.x
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
tabnew
$tabnew a.x
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
tabnew
tabfirst
.tabnew a.x
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
tabnew
tabfirst
+tabnew a.x
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
tabnew
-tabnew a.x
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
9tabnew a.x
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew +2 a.x
echo line('.')
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
e a.x
tabnew b.x
tabprevious
echo bufname('#')
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
e a.x
tabnew b.x
echo bufname('#')
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
e a.x
call setline(1, 'changed')
tabnew b.x
tabnew
echo &modified
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tab split
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
e a.x
tab split b.x
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tab new
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
tabnew
tabfirst
0tab split
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
tabnew
tabfirst
tab split
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
tabnew
tabfirst
$tab split
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
tabnew
tabfirst
2tab split
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
9tab split
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tab sbuffer 1
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
e a.x
tab vsplit
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tab echo 'x'
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tab
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
tabnew
tabnext
echo tabpagenr()
tabnext
echo tabpagenr()
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
tabnew
tabnext 1
echo tabpagenr()
tabnext $
echo tabpagenr()
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
tabnew
2tabnext
echo tabpagenr()
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
tabnew
tabnext +1
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
tabnew
tabnext -1
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
tabnew
tabnext -2
echo tabpagenr()
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
tabnew
tabnext +5
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
tabnext 0
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
tabnext 9
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
tabnext x
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
tabnext 1x
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
tabnext --1
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
0tabnext
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
tabnext #
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnext #
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
tabnew
tabprevious
echo tabpagenr()
tabprevious 2
echo tabpagenr()
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
tabnew
2tabprevious
echo tabpagenr()
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
tabnew
tabNext 3
echo tabpagenr()
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
tabprevious 0
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
tabprevious x
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
0tabprevious
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
.tabprevious
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
tabnew
tabfirst
echo tabpagenr()
tablast
echo tabpagenr()
tabrewind
echo tabpagenr()
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnext
tabprevious
tablast
echo tabpagenr()
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
tabnew b.x
tabmove 0
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
tabnew b.x
tabmove 1
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
tabnew b.x
tabfirst
tabmove
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
tabnew b.x
tabfirst
tabmove $
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
tabnew b.x
tabmove -1
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
tabnew b.x
tabfirst
tabmove +1
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
tabnew b.x
tabfirst
tabmove +2
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
tabnew b.x
tabfirst
tabmove +3
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
tabnew b.x
tabmove -3
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
tabnew b.x
0tabmove
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
tabnew b.x
1tabmove
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
tabnew b.x
-tabmove
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
tabnew b.x
tabfirst
+tabmove
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
tabnew b.x
-2tabmove
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
tabnew b.x
tabmove #
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
tabnew b.x
tabmove 5
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabmove 0
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabclose
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
tabclose
echo tabpagenr('$')
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
tabnew b.x
tabclose 1
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
tabnew b.x
1tabclose
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
tabnew b.x
tabclose $
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
tabnew b.x
tabclose +1
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
tabnew b.x
tabclose -1
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
tabnew b.x
tabclose 5
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
tabnew b.x
0tabclose
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
tabnew b.x
tabfirst
tabclose
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
tabnew b.x
tabnext 2
tabclose
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
tabnew b.x
tabnext 2
set tabclose=left
tabclose
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
tabnew b.x
tabnew c.x
tabnext 2
tabnext 4
set tabclose=uselast
tabclose
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
tabnew b.x
tabnew c.x
tabnext 2
tabnext 4
set tabclose=uselast,left
tabclose
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
call setline(1, 'changed')
tabclose
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
call setline(1, 'changed')
tabclose!
echo bufloaded('a.x') getbufvar('a.x', '&modified')
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
call setline(1, 'changed')
tabprevious
tabclose 2
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
call setline(1, 'changed')
tabprevious
tabclose! 2
echo bufloaded('a.x')
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set hidden
tabnew a.x
call setline(1, 'changed')
tabclose
echo bufloaded('a.x')
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
split b.x
vsplit c.x
tabclose
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
split b.x
tabprevious
tabclose 2
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
tabnew b.x
tabonly
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
tabnew b.x
tabonly 1
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
tabnew b.x
2tabonly
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
tabnew b.x
tabonly +5
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabonly
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
call setline(1, 'changed')
tabnew b.x
tabonly
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
call setline(1, 'changed')
tabnew b.x
tabonly!
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabclose x
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
close
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
quit
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
tabnew b.x
tabprevious
close
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
call setline(1, 'changed')
quit
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
call setline(1, 'changed')
quit!
echo bufloaded('a.x')
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
hide
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
only
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
split
close
close
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
bwipe
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
tabprevious
bwipe a.x
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
tabnew a.x
tabprevious
bwipe a.x
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
let w = nvim_open_win(bufadd('b.x'), 0, {'relative': 'editor', 'row': 1, 'col': 1, 'width': 10, 'height': 2})
close
echo win_gettype(w)
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
tabclose
close
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
split b.x
tabnew c.x
tabs
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
call setline(1, 'changed')
tabprevious
tabs
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
tabprevious
tabnext
tabs
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
tabnew b.x
tabdo echo tabpagenr() bufname()
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
tabnew b.x
2tabdo echo tabpagenr() bufname()
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
tabnew b.x
2,3tabdo echo tabpagenr() bufname()
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
tabnew b.x
tabdo tabclose
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
tabnew b.x
tabdo let t:n = tabpagenr()
echo map(range(1, 3), {_, t -> gettabvar(t, 'n')})
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
tabnew b.x
tabdo if tabpagenr() == 2 | tabnew c.x | endif
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
tabnew
normal gt
echo tabpagenr()
normal gt
echo tabpagenr()
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
tabnew
normal 2gt
echo tabpagenr()
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
tabnew
normal 5gt
echo tabpagenr()
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
tabnew
normal gT
echo tabpagenr()
normal 2gT
echo tabpagenr()
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
tabnew
normal 4gT
echo tabpagenr()
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
tabnew
normal 1gt
exe "normal g\<Tab>"
echo tabpagenr()
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
exe "normal g\<Tab>"
echo tabpagenr()
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
tabnew
exe "normal \<C-PageDown>"
echo tabpagenr()
exe "normal \<C-PageUp>"
echo tabpagenr()
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
tabnew
exe "normal 2\<C-PageUp>"
echo tabpagenr()
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
tabnew
exe "normal \<C-W>gt"
echo tabpagenr()
exe "normal \<C-W>gT"
echo tabpagenr()
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
tabnew
wincmd gt
echo tabpagenr()
2wincmd gT
echo tabpagenr()
wincmd g	
echo tabpagenr()
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
e a.x
split b.x
exe "normal \<C-W>T"
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
e a.x
split b.x
tabnew
tabprevious
exe "normal 1\<C-W>T"
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
e a.x
exe "normal \<C-W>T"
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
call setline(1, 'b.x')
exe "normal \<C-W>gf"
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
call setline(1, 'b.x:2')
exe "normal \<C-W>gF"
echo line('.')
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
call setline(1, 'nosuch.x')
exe "normal \<C-W>gf"
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
normal dgt
echo tabpagenr()
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
split b.x
tabnew c.x
echo gettabinfo()->map({_, t -> [t.tabnr, len(t.windows)]})
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
echo gettabinfo(1)->map({_, t -> [t.tabnr, len(t.windows)]}) gettabinfo(0)->map({_, t -> t.tabnr}) gettabinfo(5)
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
let t:x = 1
tabnew
let t:x = 2
echo gettabvar(1, 'x') gettabvar(2, 'x') gettabvar(3, 'x', 'def') gettabvar(0, 'x')
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
call settabvar(1, 'y', 5)
tabprevious
echo t:y tabpagenr('#')
call settabvar(9, 'y', 1)
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
split b.x
let w:v = 'w2'
tabprevious
echo gettabwinvar(2, 1, 'v', 'none') gettabwinvar(2, 2, 'v', 'none') gettabwinvar(9, 1, 'v', 'none')
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
tabprevious
call settabwinvar(2, 1, 'q', 7)
echo gettabwinvar(2, 1, 'q')
tabnext
echo w:q
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
tabprevious
call settabwinvar(2, 1, '&list', 1)
echo &list gettabwinvar(2, 1, '&list')
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
split b.x
echo gettabwinvar(2, 1, '&')->type()
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
split b.x
tabprevious
echo tabpagewinnr(2) tabpagewinnr(2, '$') tabpagewinnr(2, '#') tabpagewinnr(3)
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
split b.x
wincmd j
tabprevious
echo tabpagewinnr(2) tabpagewinnr(2, 'k') tabpagewinnr(2, 'x')
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
split b.x
tabprevious
echo tabpagebuflist(2)->map({_, b -> bufname(b)}) tabpagebuflist(3) tabpagebuflist()->len()
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
let w = win_getid()
tabprevious
echo win_id2tabwin(w) win_id2win(w) win_getid(1, 2) == w win_getid(1, 3) win_getid(2, 2)
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
let w = win_getid()
tabprevious
echo win_gotoid(w) tabpagenr() bufname()
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
e a.x
tabnew a.x
echo win_findbuf(bufnr('a.x'))->len()
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
let w = win_getid()
tabprevious
echo win_execute(w, 'echo tabpagenr() bufname() winnr("$")')
echo tabpagenr() bufname()
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
let w = win_getid()
tabprevious
call win_execute(w, 'let w:z = 3')
echo getwinvar(win_id2tabwin(w)[1], 'z', 'none') gettabwinvar(2, 1, 'z')
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
split b.x
echo getwininfo()->map({_, w -> [w.tabnr, w.winnr, bufname(w.bufnr), w.winrow, w.height]})
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
let w = win_getid()
tabprevious
echo getwininfo(w)->map({_, w -> [w.tabnr, w.winnr, bufname(w.bufnr)]})
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tcd ..
tabnew
echo haslocaldir(0, 0) haslocaldir(-1, 0) haslocaldir(-1, 1) haslocaldir(-1, 2)
tcd -
echo haslocaldir(-1, 0)
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
tcd ..
tabprevious
echo getcwd(-1, 2) == getcwd(-1, 0) getcwd(-1, 3)
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
lcd ..
tabprevious
echo getcwd(1, 2) == getcwd() haslocaldir(1, 2) haslocaldir(1, 1)
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
tcd ..
echo getcwd() == getcwd(-1, -1)
tabprevious
echo getcwd() == getcwd(-1, -1)
tabnext
echo getcwd() == getcwd(-1, -1)
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
echo arglistid(1, 2) arglistid(1, 5)
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set showtabline=0
tabnew
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set showtabline=2
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
set showtabline=0
set showtabline=2
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set showtabline=2
tabnew
tabclose
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
split
tabnew
tabprevious
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
split
tabnew
set showtabline=0
tabprevious
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
set cmdheight=3
tabprevious
echo &cmdheight
tabnext
echo &cmdheight
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
set laststatus=0
tabprevious
echo &laststatus
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
set lines=20
tabprevious
set lines=24
tabnext
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set showtabline=x
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set tabclose=x
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set tabpagemax=3
echo &tpm
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
e a.x
tabnew b.x
set switchbuf=usetab
sbuffer a.x
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
e a.x
tabnew b.x
set switchbuf=useopen
sbuffer a.x
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
e a.x
tabnew b.x
set switchbuf=newtab
sbuffer a.x
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
e a.x
tabnew b.x
set switchbuf=usetab
call setline(1, 'a.x')
exe "normal \<C-W>f"
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
e a.x
tabnew b.x
set switchbuf=usetab
call setline(1, 'a.x')
exe "normal \<C-W>gf"
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
for ev in ['TabNew', 'TabEnter', 'TabLeave', 'TabClosed', 'TabNewEntered', 'TabClosedPre', 'WinNew', 'WinEnter', 'WinLeave', 'WinClosed', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave'] | exe 'au' ev '* echo "' ev '" tabpagenr() winnr() expand("<afile>")' | endfor
tabnew a.x
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
for ev in ['TabNew', 'TabEnter', 'TabLeave', 'TabClosed', 'TabNewEntered', 'TabClosedPre', 'WinNew', 'WinEnter', 'WinLeave', 'WinClosed', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave'] | exe 'au' ev '* echo "' ev '" tabpagenr() winnr() expand("<afile>")' | endfor
tabnew
tabprevious
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
for ev in ['TabNew', 'TabEnter', 'TabLeave', 'TabClosed', 'TabNewEntered', 'TabClosedPre', 'WinNew', 'WinEnter', 'WinLeave', 'WinClosed', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave'] | exe 'au' ev '* echo "' ev '" tabpagenr() winnr() expand("<afile>")' | endfor
tabnew a.x
tabclose
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
for ev in ['TabNew', 'TabEnter', 'TabLeave', 'TabClosed', 'TabNewEntered', 'TabClosedPre', 'WinNew', 'WinEnter', 'WinLeave', 'WinClosed', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave'] | exe 'au' ev '* echo "' ev '" tabpagenr() winnr() expand("<afile>")' | endfor
tabnew a.x
tabprevious
tabclose 2
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
for ev in ['TabNew', 'TabEnter', 'TabLeave', 'TabClosed', 'TabNewEntered', 'TabClosedPre', 'WinNew', 'WinEnter', 'WinLeave', 'WinClosed', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave'] | exe 'au' ev '* echo "' ev '" tabpagenr() winnr() expand("<afile>")' | endfor
tabnew a.x
close
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
for ev in ['TabNew', 'TabEnter', 'TabLeave', 'TabClosed', 'TabNewEntered', 'TabClosedPre', 'WinNew', 'WinEnter', 'WinLeave', 'WinClosed', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave'] | exe 'au' ev '* echo "' ev '" tabpagenr() winnr() expand("<afile>")' | endfor
tab split
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
for ev in ['TabNew', 'TabEnter', 'TabLeave', 'TabClosed', 'TabNewEntered', 'TabClosedPre', 'WinNew', 'WinEnter', 'WinLeave', 'WinClosed', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave'] | exe 'au' ev '* echo "' ev '" tabpagenr() winnr() expand("<afile>")' | endfor
e a.x
split b.x
exe "normal \<C-W>T"
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
for ev in ['TabNew', 'TabEnter', 'TabLeave', 'TabClosed', 'TabNewEntered', 'TabClosedPre', 'WinNew', 'WinEnter', 'WinLeave', 'WinClosed', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave'] | exe 'au' ev '* echo "' ev '" tabpagenr() winnr() expand("<afile>")' | endfor
tabnew a.x
tabnew b.x
tabonly
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
for ev in ['TabNew', 'TabEnter', 'TabLeave', 'TabClosed', 'TabNewEntered', 'TabClosedPre', 'WinNew', 'WinEnter', 'WinLeave', 'WinClosed', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave'] | exe 'au' ev '* echo "' ev '" tabpagenr() winnr() expand("<afile>")' | endfor
tabnew a.x
tabmove 0
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
for ev in ['TabNew', 'TabEnter', 'TabLeave', 'TabClosed', 'TabNewEntered', 'TabClosedPre', 'WinNew', 'WinEnter', 'WinLeave', 'WinClosed', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave'] | exe 'au' ev '* echo "' ev '" tabpagenr() winnr() expand("<afile>")' | endfor
tabnew a.x
normal gt
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
au TabClosed * echo 'closed' expand('<afile>') tabpagenr()
tabnew
tabnew
tabnext 2
tabclose
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
au TabEnter * tabclose
tabnew
tabnew
tabprevious
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
au TabLeave * tabnext
tabnew
tabnew
tabfirst
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
au TabNew * echo 'new' bufname() winnr('$')
tabnew a.x
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
au TabClosedPre * echo 'pre' tabpagenr() winnr('$')
tabnew
split
tabclose
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
au TabClosedPre * split
tabnew
tabclose
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
au TabLeave * let g:l = get(g:, 'l', []) + [tabpagenr()]
tabnew
tabnew
tabclose
tabclose
echo g:l
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
tab all
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
tab sall
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
tab all 2
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
set tabpagemax=2
tab all
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x
tabnew c.x
tabnew a.x
tab all
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x
tabnew c.x
split d.x
tabfirst
tab all
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x
tabnew b.x
tabfirst
all
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x
e c.x
call setline(1, 'x')
tabnew d.x
tab all
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
for ev in ['TabNew', 'TabEnter', 'TabLeave', 'TabClosed', 'TabNewEntered', 'TabClosedPre', 'WinNew', 'WinEnter', 'WinLeave', 'WinClosed', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave'] | exe 'au' ev '* echo "' ev '" tabpagenr() winnr() expand("<afile>")' | endfor
args a.x b.x
tab all
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
tab argument 2
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
tab 2argument
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
0tab argument 3
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
cexpr ['a.x:1:x']
copen
wincmd p
tab copen
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
cexpr ['a.x:1:x']
tab copen
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
command! -nargs=0 M echo <q-mods>
tab M
0tab M
2tab M
tabnew
tab M
1tab M
2tab M
tabfirst
tab M
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
echo nvim_list_tabpages() nvim_get_current_tabpage() nvim_tabpage_get_number(0) nvim_tabpage_is_valid(0) nvim_tabpage_is_valid(9)
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
tabnew
2tabclose
tabnew
echo nvim_list_tabpages() nvim_get_current_tabpage() map(nvim_list_tabpages(), 'nvim_tabpage_get_number(v:val)')
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
split
tabnew
echo nvim_tabpage_list_wins(1) nvim_tabpage_list_wins(0) nvim_tabpage_get_win(1) nvim_win_get_tabpage(1000) nvim_win_get_tabpage(0)
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
for ev in ['TabNew', 'TabEnter', 'TabLeave', 'TabClosed', 'TabNewEntered', 'TabClosedPre', 'WinNew', 'WinEnter', 'WinLeave', 'WinClosed', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave'] | exe 'au' ev '* echo "' ev '" tabpagenr() winnr() expand("<afile>")' | endfor
tabnew
call nvim_set_current_tabpage(1)
echo tabpagenr() tabpagenr('#')
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
call nvim_set_current_tabpage(9)
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
call nvim_set_current_tabpage('x')
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
split
tabnew
call nvim_tabpage_set_win(1, 1000)
echo nvim_tabpage_get_win(1)
tabprevious
echo winnr() win_getid() tabpagenr('#')
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
split
tabnew
call nvim_tabpage_set_win(0, 1000)
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
split
call nvim_tabpage_set_win(0, 1000)
echo win_getid() winnr('#')
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
call nvim_tabpage_set_var(0, 'x', 1)
echo t:x nvim_tabpage_get_var(0, 'x')
call nvim_tabpage_del_var(0, 'x')
echo exists('t:x')
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
call nvim_tabpage_set_var(1, 'y', [1, {'a': function('tr')}])
tabfirst
echo t:y
echo nvim_tabpage_get_var(1, 'y')
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
call nvim_tabpage_get_var(0, 'nope')
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
call nvim_tabpage_del_var(0, 'nope')
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
let t:l = 1
lockvar t:l
call nvim_tabpage_set_var(0, 'l', 2)
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
call nvim_tabpage_set_var(0, 1, 2)
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
let t:b = 0z0102
echo nvim_tabpage_get_var(0, 'b')
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
for ev in ['TabNew', 'TabEnter', 'TabLeave', 'TabClosed', 'TabNewEntered', 'TabClosedPre', 'WinNew', 'WinEnter', 'WinLeave', 'WinClosed', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave'] | exe 'au' ev '* echo "' ev '" tabpagenr() winnr() expand("<afile>")' | endfor
echo nvim_open_tabpage(0, 0, {})
echo tabpagenr() bufname()
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
for ev in ['TabNew', 'TabEnter', 'TabLeave', 'TabClosed', 'TabNewEntered', 'TabClosedPre', 'WinNew', 'WinEnter', 'WinLeave', 'WinClosed', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave'] | exe 'au' ev '* echo "' ev '" tabpagenr() winnr() expand("<afile>")' | endfor
e a.x
echo nvim_open_tabpage(0, 1, {})
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
for ev in ['TabNew', 'TabEnter', 'TabLeave', 'TabClosed', 'TabNewEntered', 'TabClosedPre', 'WinNew', 'WinEnter', 'WinLeave', 'WinClosed', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave'] | exe 'au' ev '* echo "' ev '" tabpagenr() winnr() expand("<afile>")' | endfor
e a.x
let b = bufadd('b.x')
echo nvim_open_tabpage(b, 0, {})
echo map(nvim_list_tabpages(), 'bufname(winbufnr(nvim_tabpage_get_win(v:val)))')
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
for ev in ['TabNew', 'TabEnter', 'TabLeave', 'TabClosed', 'TabNewEntered', 'TabClosedPre', 'WinNew', 'WinEnter', 'WinLeave', 'WinClosed', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave'] | exe 'au' ev '* echo "' ev '" tabpagenr() winnr() expand("<afile>")' | endfor
e a.x
let b = bufadd('b.x')
echo nvim_open_tabpage(b, 1, {})
echo bufname() line('$')
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
tabnew
echo nvim_open_tabpage(0, 0, {'after': 0}) nvim_open_tabpage(0, 0, {'after': 2}) nvim_open_tabpage(0, 0, {'after': 99})
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
call nvim_open_tabpage(0, 0, {'after': 'x'})
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
call nvim_open_tabpage(0, 0, {'bogus': 1})
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
call nvim_open_tabpage(0, 0, 5)
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
call nvim_open_tabpage(99, 0, {})
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
call nvim_open_tabpage(0, -1, {})
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set showtabline=1
echo winheight(0)
call nvim_open_tabpage(0, 0, {})
echo winheight(0) tabpagenr('$')
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
au TabNew * close
call nvim_open_tabpage(0, 0, {})
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
au TabNew * tabclose
call nvim_open_tabpage(0, 1, {})
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
pedit a.x
tabnew
pedit b.x
echo map(gettabinfo(), 'len(v:val.windows)')
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
setlocal previewwindow
tabnew
setlocal previewwindow
echo &pvw
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
split
setlocal previewwindow
wincmd w
setlocal previewwindow
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
e a.x
call setline(1, 'changed')
tabnew b.x
qall
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
e a.x
split
call setline(1, 'changed')
tabnew b.x
split c.x
qall
echo tabpagenr() winnr() bufname()
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
e a.x
tabnew b.x
call setline(1, 'changed')
tabfirst
set hidden
e c.x
qall
echo tabpagenr() bufname()
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
e a.x
tabnew b.x
echo getbufinfo(bufnr('a.x'))[0].windows getbufinfo(bufnr('b.x'))[0].windows
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
e a.x
split
tabnew b.x
split a.x
echo getbufinfo(bufnr('a.x'))[0].windows
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
e a.x
sign define S text=>>
sign place 3 line=2 name=S file=a.x
tabnew b.x
sign jump 3 file=a.x
echo tabpagenr() bufname() line('.')
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
e a.x
tabnew b.x
split
wincmd p
e a.x
sign define S text=>>
sign place 3 line=3 name=S buffer=1
wincmd p
sign jump 3 buffer=1
echo tabpagenr() winnr() line('.')
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
e a.x
tabnew b.x
call setbufline(bufnr('a.x'), 1, 'new')
tabfirst
echo getline(1) line('.')
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
e a.x
normal! G
tabnew b.x
call deletebufline(bufnr('a.x'), 2, 3)
tabfirst
echo getline(1, '$') line('.')
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
e a.x
tabnew b.x
au BufRead * echo 'read' bufname() winnr() tabpagenr()
doautoall BufRead
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
e a.x
tabnew b.x
au User X echo bufname() winnr('$') tabpagenr()
doautoall User X
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
cexpr ['a.x:1:x']
copen
tabnew
copen
tabfirst
cexpr ['b.x:2:y']
tabnext
echo w:quickfix_title line('$')
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
cexpr ['a.x:1:x']
copen
tabnew
cexpr ['b.x:2:y', 'c.x:1:z']
tabfirst
echo w:quickfix_title line('$') getline(1, '$')
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
cexpr ['a.x:1:x']
copen
let b = bufnr()
tab split
close
echo buflisted(b)
tabclose
echo buflisted(b)
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
e a.x
tabnew a.x
normal! G
tabfirst
1,2d
tabnext
echo line('.') getline(1, '$')
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tab split
exe "normal \<C-W>T"
quit
exe "normal \<C-W>T"
normal gt
normal 2gt
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit c.x
tabnew a.x
quit
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set showtabline=0
normal 3gt
tabmove +1
normal gT
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set showtabline=0
tabonly 2
tabmove -1
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set tabclose=uselast
split d.x
tablast
bwipe a.x
exe "normal g\<Tab>"
only
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
let t:v = 1
set tabclose=uselast
3tab split a.x
tabonly
close
exe "normal g\<Tab>"
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set tabclose=left
let t:v = 1
split b.x
bwipe a.x
tabnext
split c.x
tabmove +1
tabnew
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set showtabline=0
split d.x
3tabnew c.x
tabnext
exe "normal \<C-W>T"
tabmove +1
normal gT
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabonly 0
tabedit a.x
tabnew a.x
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
split d.x
tabclose 4
tabmove +1
tabonly
tabdo echo tabpagenr()
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
let t:v = 1
vsplit
tabmove 3
tabclose 0
quit
tabnext
4tabprevious
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
call setline(1, 'changed')
tabnew b.x
tabedit d.x
bwipe b.x
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
let t:v = 1
set showtabline=0
4tabnext
split c.x
normal gt
1tabclose
tabmove
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
vsplit
only
0tabclose
tabnext 4
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
bwipe d.x
tabnext
tabnext 4
tabnext
quit
tabnew d.x
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnext
tabmove -1
tabfirst
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit c.x
set tabclose=uselast
exe "normal \<C-W>T"
tab split
1tabclose
tabnext 2
bwipe c.x
tabmove -1
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
split d.x
exe "normal \<C-W>T"
tabmove 0
tab split
2tabclose
quit
2tab split c.x
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set tabclose=left
tabclose 3
tabclose
tabnew
3tab split a.x
tabedit b.x
only
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set hidden
tabonly
quit
3tabprevious
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabmove 0
tabnew
normal 3gt
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabmove 4
tabclose 2
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set showtabline=0
set showtabline=2
1tabprevious
tabmove
close
3tab split a.x
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set tabclose=left
set tabclose=uselast
3tabnext
tabedit b.x
tabmove 4
tabprevious
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set tabclose=left
let t:v = 1
1tab split b.x
tabnew d.x
tab split
tab split
tablast
exe "normal g\<Tab>"
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit c.x
tabonly 1
tabclose!
tabclose
1tabclose
tabedit b.x
tabonly 2
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set hidden
0tabprevious
normal gt
normal 4gt
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabmove -1
exe "normal \<C-W>T"
tabnew c.x
4tabclose
2tabclose
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set tabclose=left
tabonly 4
3tabnext
tabonly 4
bwipe b.x
tabprevious
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set showtabline=2
split d.x
tabmove -1
0tabnext
bwipe b.x
bwipe c.x
tabmove
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
0tab split d.x
tabonly 1
normal gt
exe "normal \<C-W>T"
quit
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
let t:v = 1
2tab split a.x
tabfirst
3tab split b.x
quit
tabonly
4tabclose
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
normal gt
tabclose 2
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
tabnew b.x
1tabprevious
tablast
tabfirst
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set showtabline=2
set hidden
tabmove +1
tabclose 1
tabnext 2
tabnew a.x
tablast
bwipe c.x
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set showtabline=0
tabdo echo tabpagenr()
tabclose 3
tabmove +1
tabmove -1
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
quit
tabfirst
normal gT
tabmove
tabdo echo tabpagenr()
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set tabclose=uselast
normal gt
tab split
tablast
tabclose!
tabonly 0
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
vsplit
tabmove
3tabprevious
normal gT
tabfirst
normal gt
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew b.x
3tab split c.x
tabmove
tabprevious
tab split
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set showtabline=0
1tabnew c.x
tabfirst
split d.x
tabonly 3
tabmove -1
tabprevious
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
call setline(1, 'changed')
tabfirst
tabonly
tabclose!
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set showtabline=0
1tabclose
close
tabprevious
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set tabclose=uselast
vsplit
tabclose
tabmove 3
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
4tabnew a.x
tabnext 0
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set showtabline=0
set tabclose=left
tabmove -1
tabonly 0
split d.x
normal 3gt
1tabnext
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set showtabline=0
quit
2tabprevious
tabclose 1
tabedit a.x
exe "normal g\<Tab>"
tablast
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew d.x
tabclose!
quit
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabmove
4tabnew b.x
tabedit a.x
normal gt
tabnew b.x
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
vsplit
set tabclose=uselast
normal 3gt
tabfirst
tabprevious
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
call setline(1, 'changed')
tabdo echo tabpagenr()
only
normal gt
tab split
tabclose
tabnext 3
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
bwipe c.x
tabclose
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabedit b.x
split a.x
tabdo echo tabpagenr()
2tabprevious
tabmove
2tabnew c.x
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set hidden
vsplit
tabclose 2
normal gt
tabmove -1
exe "normal g\<Tab>"
normal 4gt
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
let t:v = 1
tabnext
tabdo echo tabpagenr()
only
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabmove 3
tabmove 2
tabmove 4
tabdo echo tabpagenr()
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
let t:v = 1
tabmove 4
normal 2gt
normal gT
4tab split a.x
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabdo echo tabpagenr()
tabprevious
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set tabclose=uselast
split d.x
tabmove -1
tabnew c.x
4tabnext
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
only
tabclose
tabclose
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabdo echo tabpagenr()
tabnext 1
tabnew c.x
exe "normal \<C-W>T"
tabnext
tabprevious
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit c.x
set showtabline=0
exe "normal g\<Tab>"
only
quit
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
bwipe d.x
tabedit d.x
tabnew
tabnew
tabmove
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set tabclose=uselast
set tabclose=left
tablast
tabdo echo tabpagenr()
normal 2gt
bwipe b.x
tabonly
normal gt
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
call setline(1, 'changed')
tablast
0tab split d.x
tabfirst
close
quit
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit c.x
only
tabonly 2
4tabclose
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
vsplit
tablast
normal gt
tabnext 3
normal gt
1tabclose
0tabnext
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set hidden
tabclose
tabnew
4tabnew b.x
normal gt
tabclose
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
let t:v = 1
tabfirst
1tabnew a.x
quit
tablast
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
exe "normal g\<Tab>"
quit
tabonly
only
exe "normal \<C-W>T"
tabmove -1
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabfirst
tabmove
bwipe c.x
tabprevious
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnext
bwipe d.x
tabfirst
tabmove
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
close
tabprevious
tabonly 4
tabclose!
tabdo echo tabpagenr()
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set tabclose=left
exe "normal g\<Tab>"
1tabclose
0tabnext
tabonly 0
tabnext
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit c.x
tabnew b.x
1tab split c.x
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set tabclose=uselast
edit c.x
tabdo echo tabpagenr()
tabclose 2
0tabclose
tabclose!
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabclose
tabprevious
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
3tabclose
tabprevious
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabmove 0
4tabclose
split d.x
only
tabmove
0tabclose
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnext 3
tabnew c.x
tabdo echo tabpagenr()
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabclose
close
tabmove
tabclose!
tabnext 3
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
vsplit
tabclose!
split b.x
tabfirst
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set tabclose=uselast
quit
normal gT
normal gt
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
call setline(1, 'changed')
normal gT
exe "normal g\<Tab>"
tabedit b.x
tabdo echo tabpagenr()
tabfirst
exe "normal g\<Tab>"
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabmove +1
tabedit d.x
tabmove +1
normal gt
tabmove +1
normal 1gt
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabclose 4
exe "normal \<C-W>T"
tabnew b.x
quit
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
split d.x
tabmove -1
normal gT
exe "normal \<C-W>T"
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
call setline(1, 'changed')
tabclose 4
tabfirst
tabnew
tabclose
tabonly 3
bwipe b.x
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabclose
normal gT
split b.x
normal gt
tabmove -1
tabonly
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set showtabline=0
normal gt
tabdo echo tabpagenr()
tabprevious
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
3tabnew a.x
tabclose
tabdo echo tabpagenr()
tabnew d.x
tabfirst
4tabclose
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set tabclose=uselast
set showtabline=2
only
split b.x
exe "normal \<C-W>T"
tabclose!
tabonly 4
close
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
vsplit
tabmove +1
normal gT
2tabclose
tabnext
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
call setline(1, 'changed')
split d.x
4tabclose
split a.x
tab split
tabnew d.x
only
tab split
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnext
tabonly 1
tabclose!
tablast
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew a.x
close
0tabnew c.x
tabonly
tabclose 3
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
split d.x
set showtabline=0
split b.x
quit
0tabprevious
tabnext
exe "normal g\<Tab>"
tabfirst
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set tabclose=uselast
set showtabline=0
3tabnext
only
exe "normal \<C-W>T"
tabonly 4
normal gT
tabnext 3
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tab split
normal 1gt
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set showtabline=0
split d.x
quit
tabnext
tab split
normal gT
tabclose!
tabedit a.x
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
call setline(1, 'changed')
bwipe c.x
split c.x
exe "normal g\<Tab>"
tabnew c.x
tabmove 1
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
close
tabdo echo tabpagenr()
tabedit a.x
tabclose
close
close
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set tabclose=uselast
normal 2gt
tabonly
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabclose!
split d.x
close
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit c.x
tabprevious
tablast
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabfirst
2tabclose
tabprevious
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
let t:v = 1
4tabnew c.x
tabnext 4
tabmove 2
tabdo echo tabpagenr()
normal 2gt
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
only
tabdo echo tabpagenr()
tabnext
4tabclose
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
vsplit
set showtabline=2
2tabnew d.x
tabmove -1
0tabnext
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
4tabprevious
tabnew
tabdo echo tabpagenr()
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
split d.x
let t:v = 1
tablast
bwipe c.x
split b.x
tabonly 1
normal gt
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew d.x
tabmove -1
only
bwipe d.x
exe "normal g\<Tab>"
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set showtabline=0
vsplit
split c.x
2tabprevious
tabedit d.x
tabmove +1
tabnext 3
tabclose!
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabmove +1
2tabnew d.x
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabmove -1
tabnext 0
tabclose 0
tablast
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabonly 4
tabmove
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set showtabline=0
tab split
4tabnext
tabprevious
split b.x
tabclose!
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
normal 3gt
tabclose!
normal gt
bwipe c.x
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set tabclose=left
tabfirst
tabmove
tabclose 4
3tabprevious
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabclose
2tabclose
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
tabnew a.x
tabnew
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabnew
exe "normal g\<Tab>"
tablast
1tabnext
split b.x
normal 0gt
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
call setline(1, 'changed')
tabnew b.x
bwipe b.x
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabonly 2
2tabnew b.x
tab split
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tablast
3tab split b.x
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabclose 0
0tabnew a.x
2tabnext
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
call setline(1, 'changed')
split d.x
1tabprevious
tabmove +1
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set tabclose=left
call setline(1, 'changed')
3tab split b.x
exe "normal \<C-W>T"
tabclose 1
normal gt
tabmove -1
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit c.x
tabmove 3
bwipe c.x
2tabclose
tabmove
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
let t:v = 1
set hidden
normal gT
tabonly
tabprevious
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
exe "normal g\<Tab>"
normal gt
normal 0gt
tabmove 0
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set showtabline=0
tabedit c.x
close
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set tabclose=uselast
let t:v = 1
tabmove -1
quit
tabnext 0
tabmove
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
1tabnew c.x
tabnew
1tabclose
bwipe b.x
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tab split
normal 4gt
tabonly 4
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tab split
1tabnext
tabnext 0
exe "normal \<C-W>T"
2tabnew a.x
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
split d.x
set tabclose=uselast
3tab split b.x
tabmove -1
tabnext 2
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
let t:v = 1
exe "normal \<C-W>T"
3tabclose
bwipe c.x
tabmove 4
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit c.x
tab split
tabmove 0
tabmove 1
2tabprevious
exe "normal \<C-W>T"
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set hidden
0tabnew d.x
normal gt
tabfirst
tablast
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set hidden
edit c.x
tabmove +1
tabmove +1
split b.x
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
let t:v = 1
tabedit a.x
tab split
exe "normal g\<Tab>"
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
let t:v = 1
set showtabline=2
tabnew
tabonly
2tabnew c.x
normal 1gt
3tab split c.x
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
3tabclose
close
tabonly 4
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
4tabnext
normal 1gt
split a.x
tabmove 2
tabonly
tabonly 4
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
normal gt
bwipe c.x
tabonly
tabnext 2
tabnew
normal gt
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set showtabline=2
let t:v = 1
normal 2gt
0tabnew a.x
tabclose
3tabclose
tabonly 3
tabdo echo tabpagenr()
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
split d.x
set tabclose=left
exe "normal \<C-W>T"
tabmove +1
tabonly 0
tab split
normal 2gt
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
let t:v = 1
quit
tabfirst
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
"---
for f in ["a.x", "b.x", "c.x", "d.x"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set showtabline=0
tabonly
exe "normal g\<Tab>"
echo tabpagenr() tabpagenr('$') tabpagenr('#') map(range(1, tabpagenr('$')), {_, t -> [tabpagewinnr(t), tabpagewinnr(t, '$'), map(tabpagebuflist(t), {_, b -> bufname(b)})]}) winnr() bufname() win_id2tabwin(win_getid()) map(range(1, winnr('$')), {_, w -> [winheight(w), winwidth(w), win_screenpos(w)]})
echo execute('tabs')
