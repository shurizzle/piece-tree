set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
echo &aw &awa &write &cf &wa
set aw awa nowrite cf wa
echo &aw &awa &write &cf &wa
set all&
echo &aw &awa &write &cf &wa
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
setlocal aw
echo &aw
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
e a.x
call setline(1, 'changed')
e b.x
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set aw
e a.x
call setline(1, 'changed')
e b.x
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set awa
e a.x
call setline(1, 'changed')
e b.x
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set aw nowrite
e a.x
call setline(1, 'changed')
e b.x
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set aw
e a.x
call setline(1, 'changed')
setlocal ro
e b.x
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set aw
e a.x
call setline(1, 'changed')
setlocal bt=nowrite
e b.x
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set aw
enew
call setline(1, 'changed')
e b.x
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set aw
e a.x
call setline(1, 'changed')
e! b.x
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set aw
e a.x
call setline(1, 'changed')
split
e b.x
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set aw
e a.x
call setline(1, 'changed')
e
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set awa
e a.x
call setline(1, 'changed')
e
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set awa
e a.x
call setline(1, 'changed')
e!
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set aw
e a.x
call setline(1, 'changed')
enew
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set awa
e a.x
call setline(1, 'changed')
enew
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set aw hidden
e a.x
call setline(1, 'changed')
e b.x
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set aw
args a.x b.x c.x
call setline(1, 'changed')
next
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set aw
args a.x b.x c.x
call setline(1, 'changed')
next!
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set awa
args a.x b.x c.x
call setline(1, 'changed')
last
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
args a.x b.x c.x
call setline(1, 'changed')
next
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set aw
args a.x b.x c.x
call setline(1, 'changed')
argument 3
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set aw
args a.x b.x c.x
last
call setline(1, 'changed')
rewind
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set aw
args a.x b.x c.x
call setline(1, 'changed')
snext
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set aw
args a.x b.x c.x
call setline(1, 'changed')
next b.x c.x
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set aw
args a.x b.x c.x
argdo call setline(1, 'all')
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
args a.x b.x c.x
argdo call setline(1, 'all')
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set aw
args a.x b.x c.x
split
split
call setline(1, 'changed')
wincmd w
call setline(1, 'changed')
all
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
args a.x b.x c.x
call setline(1, 'changed')
wnext
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
args a.x b.x c.x
call setline(1, 'changed')
2wnext
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
args a.x b.x c.x
last
call setline(1, 'changed')
wNext
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
args a.x b.x c.x
last
call setline(1, 'changed')
wprevious
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
args a.x b.x c.x
call setline(1, 'changed')
wnext d.x
echo readfile('d.x')
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
args a.x b.x c.x
call setline(1, 'changed')
wnext b.x
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
args a.x b.x c.x
call setline(1, 'changed')
wnext! b.x
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
args a.x b.x c.x
call setline(1, 'changed')
setlocal ro
wnext
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
args a.x b.x c.x
call setline(1, 'changed')
setlocal ro
confirm wnext
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set nowrite
args a.x b.x c.x
call setline(1, 'changed')
wnext
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
args a.x b.x c.x
last
call setline(1, 'changed')
wnext
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
args a.x b.x c.x
wn
wN
wp
echo argidx()
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
drop b.x
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
e a.x
call setline(1, 'changed')
drop b.x
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set aw
e a.x
call setline(1, 'changed')
drop b.x
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
e a.x
call setline(1, 'changed')
split b.x
wincmd w
drop b.x c.x
echo argv() winnr()
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
e a.x
call setline(1, 'changed')
drop! b.x
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
drop b.x c.x
echo argv() argidx()
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
drop +2 b.x
echo line('.')
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
e a.x
tab drop b.x c.x
echo argv()
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
tab drop b.x
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
e b.x
tabnew a.x
tab drop b.x c.x
echo tabpagenr()
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set hidden
e a.x
call setline(1, 'changed')
drop b.x
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
drop
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set aw
e b.x
e a.x
call setline(1, 'changed')
b b.x
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set aw
e b.x
e a.x
call setline(1, 'changed')
bnext
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set aw
e b.x
e a.x
call setline(1, 'changed')
sbuffer b.x
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set aw
e b.x
e a.x
call setline(1, 'changed')
exe "normal! \<C-^>"
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
e b.x
e a.x
call setline(1, 'changed')
exe "normal! \<C-^>"
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set aw
e b.x
e a.x
call setline(1, 'changed')
bdelete
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set awa
e b.x
call setline(1, 'changed')
e a.x
bdelete b.x
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set aw
e b.x
e a.x
call setline(1, 'changed')
setlocal ro
b b.x
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set aw
e b.x
e a.x
call setline(1, 'changed')
b! b.x
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set aw
e a.x
call setline(1, 'b.x')
normal! gf
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
e a.x
call setline(1, 'b.x')
normal! gf
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set aw
call writefile(['foo	b.x	2'], 'tags')
e a.x
call setline(1, 'changed')
tag foo
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
call writefile(['foo	b.x	2'], 'tags')
e a.x
call setline(1, 'changed')
tag foo
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set aw
e a.x
call setline(1, 'changed')
split b.x
call setline(1, 'changed')
wincmd w
only
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set awa
e a.x
call setline(1, 'changed')
split b.x
only
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
e a.x
call setline(1, 'changed')
split b.x
only
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set aw
e a.x
call setline(1, 'changed')
split b.x
wincmd w
close
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set awa
e a.x
call setline(1, 'changed')
split b.x
wincmd w
quit
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set aw
e a.x
call setline(1, 'changed')
split b.x
wincmd w
quit
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
e a.x
call setline(1, 'changed')
split b.x
wincmd w
quit
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set awa
e a.x
call setline(1, 'changed')
setlocal ro
split b.x
wincmd w
quit
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set awa
e a.x
call setline(1, 'changed')
setlocal ro
qall
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set aw
e a.x
call setline(1, 'changed')
qall
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
e a.x
call setline(1, 'changed')
e! b.x
call setline(1, 'changed')
e! c.x
qall
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set awa
e b.x
call setline(1, 'changed')
setlocal ro
e! a.x
split c.x
call setline(1, 'changed')
setlocal ro
qall
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set aw makeprg=true makeef=mk.err
e a.x
call setline(1, 'changed')
silent make
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set awa makeprg=true makeef=mk.err
e a.x
call setline(1, 'changed')
setlocal ro
silent make
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set aw makeprg=true makeef=mk.err
e b.x
call setline(1, 'changed')
e! a.x
call setline(1, 'changed')
silent make
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set nowrite
e a.x
call setline(1, 'changed')
w
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set nowrite
e a.x
call setline(1, 'changed')
w d.x
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set nowrite
e a.x
call setline(1, 'changed')
wall
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set nowrite
e a.x
call setline(1, 'changed')
update
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set nowrite
e a.x
call setline(1, 'changed')
wq
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set nowrite cf
e a.x
call setline(1, 'changed')
e b.x
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
e a.x
call setline(1, 'changed')
w b.x
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set wa
e a.x
call setline(1, 'changed')
w b.x
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
e a.x
call setline(1, 'changed')
1,2w
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set wa
e a.x
call setline(1, 'changed')
1,2w
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set wa
e a.x
call setline(1, 'changed')
file b.x
w
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
e a.x
call setline(1, 'changed')
file b.x
w
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
e a.x
call setline(1, 'changed')
call setfperm('a.x', 'r--r--r--')
w
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
e a.x
call setline(1, 'changed')
call setfperm('a.x', 'r--r--r--')
w!
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
e a.x
call setline(1, 'changed')
setlocal ro
w
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
e a.x
call setline(1, 'changed')
setlocal ro
wall
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set cf
e a.x
call setline(1, 'changed')
e b.x
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
e a.x
call setline(1, 'changed')
confirm e b.x
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
e a.x
call setline(1, 'changed')
confirm e
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set cf
enew
call setline(1, 'changed')
e b.x
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set cf
e a.x
call setline(1, 'changed')
setlocal ro
e b.x
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set cf
e a.x
call setline(1, 'changed')
b b.x
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set cf
e b.x
e a.x
call setline(1, 'changed')
exe "normal! \<C-^>"
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set cf
e b.x
e a.x
call setline(1, 'changed')
bdelete
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
e a.x
call setline(1, 'changed')
e! b.x
confirm bdelete a.x
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
e a.x
call setline(1, 'changed')
split b.x
wincmd w
confirm close
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
e a.x
call setline(1, 'changed')
split b.x
wincmd w
confirm quit
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
e a.x
call setline(1, 'changed')
split b.x
call setline(1, 'changed')
confirm only
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set cf
args a.x b.x c.x
call setline(1, 'changed')
next
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
args a.x b.x c.x
confirm qall
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
e a.x
call setline(1, 'changed')
confirm w b.x
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
e a.x
call setline(1, 'changed')
confirm 1,2w
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
e a.x
call setline(1, 'changed')
setlocal ro
confirm w
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
e a.x
call setline(1, 'changed')
call setfperm('a.x', 'r--r--r--')
confirm w
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
e a.x
call setline(1, 'changed')
file b.x
confirm w
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
e a.x
call setline(1, 'changed')
setlocal ro
confirm wall
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
e a.x
call setline(1, 'changed')
tabnew b.x
call setline(1, 'changed')
tabprevious
confirm tabclose 2
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
e a.x
call setline(1, 'changed')
tabnew b.x
call setline(1, 'changed')
tabprevious
tabclose 2
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set cf
e a.x
call setline(1, 'changed')
argdo echo 1
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set cf
call writefile(['foo	b.x	2'], 'tags')
e a.x
call setline(1, 'changed')
tag foo
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
e a.x
call setline(1, 'changed')
confirm tag foo
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
"---
set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor
set cf
e a.x
call setline(1, 'b.x')
normal! gf
echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]}) map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')
