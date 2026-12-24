mapclear | mapclear! | tmapclear
nnoremap <silent> zq :echo 1<CR>
nmap <expr> zw '<lt>Esc>'
echo nvim_get_keymap('n')
"---
mapclear | mapclear! | tmapclear
noremap <script> z1 <Nop>
xmap z2 a<bar>b\c
omap <nowait> z3 <C-W>x
echo nvim_get_keymap('')
echo nvim_get_keymap('x')
echo nvim_get_keymap('m')
"---
mapclear | mapclear! | tmapclear
inoremap <buffer> <lt>a <Tab><Space>
cmap <M-x> <S-F1>
imap <C-a> x
echo nvim_get_keymap('i')
echo nvim_get_keymap('!')
echo nvim_get_keymap('c')
echo nvim_buf_get_keymap(0, 'i')
"---
mapclear | mapclear! | tmapclear | abclear
iabbrev teh the
cabbrev <buffer> W w
noreabbrev foo bar
echo nvim_get_keymap('ia')
echo nvim_get_keymap('ca')
echo nvim_get_keymap('!a')
echo nvim_buf_get_keymap(0, '!a')
echo nvim_get_keymap('a')
"---
mapclear | mapclear! | tmapclear
nmap <buffer> za zb
new
nmap <buffer> zc zd
echo nvim_buf_get_keymap(1, 'n')
echo nvim_buf_get_keymap(0, 'n')
echo nvim_buf_get_keymap(bufnr(), 'n')
echo nvim_get_keymap('n')
"---
try | echo nvim_get_keymap(1) | catch | echo v:exception | endtry
try | echo nvim_buf_get_keymap('x', 'n') | catch | echo v:exception | endtry
try | echo nvim_buf_get_keymap(99, 'n') | catch | echo v:exception | endtry
try | echo nvim_buf_get_keymap(0, 1) | catch | echo v:exception | endtry
call nvim_get_keymap([])
"---
mapclear | mapclear! | tmapclear
tnoremap z1 z2
lmap z3 z4
snoremap z5 z6
echo nvim_get_keymap('t') nvim_get_keymap('l') nvim_get_keymap('s') nvim_get_keymap('v') nvim_get_keymap('o')
echo nvim_get_keymap('no') nvim_get_keymap('xyz')
"---
echo nvim_get_mode()
echo nvim_get_mode().mode type(nvim_get_mode().blocking)
nnoremap zm :let g:m = nvim_get_mode()<CR>
exe "normal zm"
echo g:m
call feedkeys(":let g:c = nvim_get_mode()\r", 'x')
echo g:c
"---
call feedkeys("i\<C-R>=string(nvim_get_mode())\<CR>\<Esc>", 'x')
echo getline(1)
call feedkeys("v\<Cmd>let g:v = nvim_get_mode()\<CR>\<Esc>", 'x')
echo g:v
call feedkeys("d\<Cmd>let g:o = nvim_get_mode()\<CR>\<Esc>", 'x')
echo g:o
"---
echo nvim_exec2('echo 1', {})
echo nvim_exec2('echo 1', {'output': v:true})
echo nvim_exec2("echo 1\necho 2", {'output': 1})
echo nvim_exec2('let g:x = 5', {'output': v:false})
echo g:x
echo nvim_exec2('echon "a"', {'output': v:true})
echo nvim_exec2('', {'output': v:true})
"---
try | call nvim_exec2('foo', {}) | catch | echo v:exception | endtry
try | call nvim_exec2('echo 1', {'output': 'x'}) | catch | echo v:exception | endtry
try | call nvim_exec2('echo 1', {'outpu': 1}) | catch | echo v:exception | endtry
try | call nvim_exec2('echo 1', 1) | catch | echo v:exception | endtry
try | call nvim_exec2(1, {}) | catch | echo v:exception | endtry
try | call nvim_exec2("echo 1\nthrow 'x'", {'output': v:true}) | catch | echo v:exception | endtry
call nvim_exec2('bogus', {})
echo v:errmsg
"---
echo nvim_exec2("function! F()\nreturn 7\nendfunction", {'output': v:true})
echo F()
echo nvim_exec2('echo expand("<sfile>")', {'output': v:true})
echo nvim_exec2("let s:a = 3\necho s:a", {'output': v:true})
echo nvim_exec2("echo 1 | echoerr 'boom'", {'output': v:true})
"---
echo nvim_exec2('silent echo 3', {'output': v:true})
redir => g:r
echo nvim_exec2('echo 4', {'output': v:true})
echo nvim_exec2('echo 5', {})
redir END
echo g:r
echo nvim_exec2('echo execute("echo 6")', {'output': v:true})
echo nvim_exec2("echo 'a'\necho\necho 'b'", {'output': v:true})
"---
echo nvim_get_commands(1)
echo nvim_buf_get_commands(99, {})
echo nvim_create_augroup(1, {})
echo nvim_create_namespace(1)
echo nvim_get_autocmds(1)
echo nvim_del_autocmd('x')
echo nvim_win_get_config(999)
echo nvim_eval_statusline(1, {})
echo nvim_buf_set_extmark(0, 0, 0, 0, 1)
echo nvim_list_tabpages() == [1]
echo nvim_tabpage_get_number(99)
echo nvim_create_user_command(1, 'x', {})
echo nvim_exec_autocmds('Foo', {})
"---
hi clear
hi TestA ctermfg=1 ctermbg=12 cterm=bold,underline guifg=#ff0000 guibg=Blue guisp=Red gui=italic,undercurl blend=30
hi link TestB TestA
hi TestC cterm=reverse,strikethrough gui=nocombine,underdashed
echo nvim_get_hl(0, {'name': 'TestA'})
echo nvim_get_hl(0, {'name': 'TestB'})
echo nvim_get_hl(0, {'name': 'TestB', 'link': v:false})
echo nvim_get_hl(0, {'name': 'TestC'})
echo nvim_get_hl(0, {'id': hlID('TestA')})
echo nvim_get_hl(0, {'name': 'TestD', 'create': v:false})
echo nvim_get_hl(0, {'name': 'TestE'}) hlexists('TestE')
echo nvim_get_hl(0, {'name': 'Normal'}) nvim_get_hl(0, {'name': 'Visual'}) nvim_get_hl(0, {'name': 'ErrorMsg'})
echo nvim_get_hl(0, {'name': 'Comment'}) nvim_get_hl(0, {'name': 'DiffAdd'}) nvim_get_hl(0, {'name': 'NormalFloat'})
echo nvim_get_hl(1, {'name': 'TestA'})
"---
let g:all = nvim_get_hl(0, {})
echo len(g:all) has_key(g:all, 'Normal') g:all['Search'] g:all['IncSearch'] g:all['@comment']
let g:nl = nvim_get_hl(0, {'link': v:false})
echo len(g:nl) get(g:nl, 'Search', 'none') get(g:nl, '@comment', 'none')
echo keys(nvim_get_hl(0, {}))[:20]
echo nvim_get_hl(5, {})
"---
try | echo nvim_get_hl(0, {'id': 0}) | catch | echo v:exception | endtry
try | echo nvim_get_hl(0, {'id': 99999}) | catch | echo v:exception | endtry
try | echo nvim_get_hl(0, {'id': 'x'}) | catch | echo v:exception | endtry
try | echo nvim_get_hl(0, {'name': 1}) | catch | echo v:exception | endtry
try | echo nvim_get_hl(0, {'nam': 'x'}) | catch | echo v:exception | endtry
try | echo nvim_get_hl('x', {}) | catch | echo v:exception | endtry
try | echo nvim_get_hl(0, 1) | catch | echo v:exception | endtry
try | echo nvim_get_hl(0, {'name': 'a b'}) | catch | echo v:exception | endtry
try | echo nvim_get_hl(0, {'name': ''}) | catch | echo v:exception | endtry
