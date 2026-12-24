echo {"zeta":1,"alpha":2,"mid":3,"b":4}
"---
echo {"b":4,"mid":3,"alpha":2,"zeta":1}
"---
let d = {"zeta":1,"alpha":2,"mid":3,"b":4}
echo keys(d)
echo values(d)
echo items(d)
echo string(d)
"---
let d = {}
for i in range(40)
  let d['k' .. i] = i
endfor
echo keys(d)
"---
let d = {}
for i in range(40)
  let d['k' .. i] = i
endfor
for i in range(0, 39, 3)
  call remove(d, 'k' .. i)
endfor
echo keys(d)
let d.new1 = 1
let d.zz = 2
echo keys(d)
"---
let d = {}
for i in range(200)
  let d[string(i * 7)] = i
endfor
for i in range(190)
  unlet d[string(i * 7)]
endfor
echo d
let d.x = 1
echo d
"---
let d = {}
for i in range(30)
  let d['v' .. i] = i
endfor
call filter(d, 'v:val % 4 == 0')
echo d
let d.after = 1
echo keys(d)
"---
let d = {}
for i in range(30)
  let d['v' .. i] = i
endfor
for i in range(30)
  if i % 4 != 0
    unlet d['v' .. i]
  endif
endfor
echo d
let d.after = 1
echo keys(d)
"---
let d = {}
for i in range(25)
  let d['a' .. i] = i
endfor
for i in range(20)
  unlet d['a' .. i]
endfor
echo d
echo copy(d)
echo deepcopy(d)
"---
let d = {'ab': 1, 'ba': 2, 'Ab': 3, 'bA': 4, 'a': 5, 'b': 6, 'c': 7}
echo d
echo json_encode(d)
echo map(copy(d), 'v:key')
echo mapnew(d, 'v:val * 2')
"---
let d = {'x': 1, 'y': 2}
call extend(d, {'q': 3, 'p': 4, 'zz': 5, 'aa': 6})
echo d
for [k, v] in items(d)
  echon k v ' '
endfor
"---
let g:Zeta = 1
let g:alpha = 2
let g:mid = 3
let g:b = 4
echo filter(copy(g:), 'index(["Zeta", "alpha", "mid", "b"], v:key) >= 0')
"---
let b:one = 1
let b:two = 2
let b:three = 3
let b:four = 4
echo keys(filter(copy(b:), 'v:key !~ "^changedtick$"'))
let w:p = 1
let w:q = 2
let w:longer = 3
echo w:
let t:m = 1
let t:n = 2
let t:o = 3
echo t:
"---
function F(...)
  let l:zeta = 1
  let l:alpha = 2
  echo l:
  echo a:
endfunction
call F(1, 2, 3)
"---
let d = {}
for w in split('the quick brown fox jumps over the lazy dog and keeps running far away from here')
  let d[w] = len(w)
endfor
echo d
echo json_decode(json_encode(d))
echo msgpackparse(msgpackdump([d], 'B'))
"---
let d = json_decode('{"zeta":1,"alpha":2,"mid":3,"b":4,"c":5}')
echo d
"---
let d = {}
for i in range(1100)
  let d[i] = i
endfor
for i in range(1050)
  unlet d[i]
endfor
echo keys(d)
"---
let b:zeta = 1
let b:alpha = 2
let d = getbufinfo(bufnr())[0]
call remove(d, 'lastused')
echo d
"---
echo getwininfo(win_getid())
"---
let t:x = 1
echo gettabinfo()
"---
call setqflist([{'filename': 'a.txt', 'lnum': 3, 'col': 2, 'text': 'hello', 'type': 'E'}], 'r')
echo getqflist({'all': 1})
"---
call setqflist([{'bufnr': bufnr(), 'lnum': 1, 'text': 'x'}], 'r')
echo getqflist()
"---
call setloclist(0, [{'bufnr': bufnr(), 'lnum': 1, 'text': 'x'}], 'r')
echo getloclist(0, {'all': 1})
"---
call setreg('a', ['one', 'two'], 'l')
echo getreginfo('a')
echo getreginfo('"')
"---
echo complete_info()
echo complete_info(['mode', 'items', 'selected', 'pum_visible'])
"---
nnoremap <buffer> <silent> <nowait> <expr> zq 'x'
let d = maparg('zq', 'n', 0, 1)
call remove(d, 'sid')
call remove(d, 'lnum')
echo d
"---
nnoremap zw x
let l = maplist()->filter({_, v -> v.lhs ==# 'zw'})
call remove(l[0], 'sid')
call remove(l[0], 'lnum')
echo l
"---
function TimerCb(t)
endfunction
let t = timer_start(100000, 'TimerCb', {'repeat': 3})
let d = timer_info(t)[0]
call remove(d, 'id')
call timer_stop(t)
echo d
"---
call setline(1, ['abc abc abc'])
normal! fb
echo getcharsearch()
"---
call setline(1, ['abc abc abc', 'abc'])
let @/ = 'abc'
echo searchcount()
"---
call setline(1, range(1, 50))
normal! 20G
echo winsaveview()
"---
echo nvim_win_get_config(0)
"---
let w = nvim_open_win(bufnr(), v:false, {'relative': 'editor', 'row': 1, 'col': 1, 'width': 5, 'height': 2, 'border': 'single', 'title': 'x'})
echo nvim_win_get_config(w)
call nvim_win_close(w, 1)
"---
echo nvim_eval_statusline('%f %l', {})
"---
let ns = nvim_create_namespace('dictord')
call setline(1, ['abcdef'])
let id = nvim_buf_set_extmark(0, ns, 0, 1, {'end_col': 3, 'hl_group': 'Error', 'virt_text': [['x', 'Comment']], 'priority': 10, 'right_gravity': v:false})
echo nvim_buf_get_extmark_by_id(0, ns, id, {'details': v:true})
echo nvim_buf_get_extmarks(0, ns, 0, -1, {'details': v:true})
"---
command! -nargs=* -bang -complete=file DictOrdCmd echo 1
echo nvim_get_commands({})['DictOrdCmd']
"---
augroup DictOrd
  autocmd BufEnter *.dictord echo 1
augroup END
let l = nvim_get_autocmds({'group': 'DictOrd'})
echo l
"---
call setline(1, ['one', 'two'])
normal! ma
let l = getmarklist(bufnr())
echo l
"---
call setline(1, range(1, 20))
normal! 10Gx5Gx
echo getchangelist()
echo getjumplist()
"---
call matchadd('Error', 'abc', 20, 77)
echo getmatches()
"---
call setline(1, ['a'])
normal! xu
let d = undotree()
call remove(d, 'time_cur')
call remove(d.entries[0], 'time')
echo d
"---
call setline(1, ['one two', 'three'])
echo wordcount()
"---
let d = getwinvar(0, '&')
echo d
"---
let d = getbufvar(bufnr(), '&')
echo d
"---
augroup DictOrd2
  autocmd TextYankPost * let g:ev = copy(v:event)
augroup END
call setline(1, ['one two'])
normal! yiw
echo g:ev
"---
augroup DictOrd3
  autocmd ModeChanged * let g:ev = copy(v:event)
augroup END
normal! v
exe "normal! \<Esc>"
echo g:ev
"---
sign define DictOrd text=>> texthl=Error linehl=Search numhl=Search
echo sign_getdefined('DictOrd')
call setline(1, ['a'])
call sign_place(5, 'grp', 'DictOrd', bufnr(), {'lnum': 1, 'priority': 20})
echo sign_getplaced(bufnr(), {'group': '*'})
"---
call settagstack(win_getid(), {'items': [{'bufnr': bufnr(), 'from': [bufnr(), 1, 1, 0], 'tagname': 'x', 'matchnr': 1}]})
echo gettagstack()
"---
menu DictOrd.Item :echo 1<CR>
echo menu_info('DictOrd.Item')
echo menu_get('DictOrd')
"---
call setline(1, ['abc'])
echo getcurpos()
echo getpos('.')
echo getwinvar(0, '')
"---
augroup DictOrd5
  autocmd CmdlineLeave * let g:ev = copy(v:event)
augroup END
call feedkeys(":let x = 1\<CR>", 'xt')
echo g:ev
"---
set shortmess+=c noshowmode
call setline(1, ['alpha', 'alphabet', ''])
augroup DictOrd7
  autocmd CompleteDone * let g:ev = copy(v:event) | let g:ci = copy(v:completed_item)
  autocmd CompleteChanged * let g:cc = copy(v:event)
augroup END
call feedkeys("3GAal\<C-n>\<C-r>=string(complete_info())\<CR>\<Esc>", 'xt')
echo getline(3)
echo g:ev
echo g:ci
echo g:cc
"---
hi DictOrdS ctermfg=1
echo nvim_eval_statusline('%#DictOrdS#ab%*cd', {'highlights': v:true})
"---
command! -buffer -nargs=1 -range=% -count -addr=lines DictOrdBuf echo 1
echo nvim_buf_get_commands(0, {})
"---
autocmd RecordingLeave * echo v:event
normal! qaxq
"---
autocmd RecordingLeave * echo v:event
call feedkeys('qaxq', 'x')
"---
autocmd RecordingLeave * echo v:event
call feedkeys('qbq', 'x')
echo 'after'
