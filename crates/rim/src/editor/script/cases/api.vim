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
"---
call nvim_set_hl(0, 'SetA', {'fg': '#ff0000', 'bg': 'Blue', 'sp': 255, 'bold': v:true, 'underdouble': 1, 'blend': 40, 'ctermfg': 'Red', 'ctermbg': 4, 'fg_indexed': v:true})
echo nvim_get_hl(0, {'name': 'SetA'})
hi SetA
call nvim_set_hl(0, 'SetA', {'italic': v:true, 'underdouble': v:false, 'update': v:true})
echo nvim_get_hl(0, {'name': 'SetA'})
hi SetA
call nvim_set_hl(0, 'SetA', {'foreground': 'Green', 'special': 'Red', 'background': 3, 'update': v:true})
echo nvim_get_hl(0, {'name': 'SetA'})
call nvim_set_hl(0, 'SetA', {})
echo nvim_get_hl(0, {'name': 'SetA'})
hi SetA
"---
call nvim_set_hl(0, 'SetB', {'bold': 1, 'cterm': {'italic': v:true, 'underline': 1, 'undercurl': 1, 'nocombine': 1}})
echo nvim_get_hl(0, {'name': 'SetB'})
call nvim_set_hl(0, 'SetC', {'link': 'SetB'})
echo nvim_get_hl(0, {'name': 'SetC'}) nvim_get_hl(0, {'name': 'SetC', 'link': v:false})
hi SetC
call nvim_set_hl(0, 'SetC', {'link': 'Comment', 'default': v:true})
echo nvim_get_hl(0, {'name': 'SetC'})
call nvim_set_hl(0, 'SetC', {'link': 'Comment', 'default': v:true, 'force': v:true})
echo nvim_get_hl(0, {'name': 'SetC'})
hi SetC
hi clear SetC
echo nvim_get_hl(0, {'name': 'SetC'})
call nvim_set_hl(0, 'SetD', {'default': v:true, 'fg': 10})
echo nvim_get_hl(0, {'name': 'SetD'})
hi SetD
hi SetD ctermfg=3
echo nvim_get_hl(0, {'name': 'SetD'})
call nvim_set_hl(0, 'SetE', {'link': 'NewTarget'})
echo hlexists('NewTarget') nvim_get_hl(0, {'name': 'SetE'})
call nvim_set_hl(0, 'SetF', {'link_global': 'SetB', 'bold': v:true})
echo nvim_get_hl(0, {'name': 'SetF'})
call nvim_set_hl(0, 'SetG', {'link': hlID('SetB'), 'dim': 1, 'blink': 1, 'conceal': 1, 'overline': 1, 'altfont': 1, 'standout': 1, 'strikethrough': 1, 'reverse': 1, 'bg_indexed': 1})
echo nvim_get_hl(0, {'name': 'SetG'})
call nvim_set_hl(0, 'SetG', {'dim': 1, 'blink': 1, 'conceal': 1, 'overline': 1, 'altfont': 1, 'standout': 1, 'strikethrough': 1, 'reverse': 1, 'bg_indexed': 1, 'underdashed': 1, 'fallback': 0, 'font': 'NONE'})
echo nvim_get_hl(0, {'name': 'SetG'})
hi SetG
"---
let ns = nvim_create_namespace('hlns')
call nvim_set_hl(ns, 'NsA', {'fg': 1, 'italic': v:true})
call nvim_set_hl(ns, 'NsB', {'link': 'NsA'})
call nvim_set_hl(ns, 'Normal', {'bg': 2, 'default': v:true})
call nvim_set_hl(ns, 'NsC', {'bg': 3, 'default': v:true})
call nvim_set_hl(ns, 'NsC', {'bg': 4, 'default': v:true})
call nvim_set_hl(ns, 'NsD', {})
echo nvim_get_hl(ns, {})
echo nvim_get_hl(ns, {'name': 'NsA'}) nvim_get_hl(ns, {'name': 'NsB'}) nvim_get_hl(0, {'name': 'NsA'})
call nvim_set_hl(ns, 'NsA', {'bold': v:true, 'update': v:true})
echo nvim_get_hl(ns, {'name': 'NsA'})
hi NsC ctermfg=1
echo nvim_get_hl(ns, {'name': 'NsC'})
call nvim_set_hl(99, 'NsA', {'link_global': 'Comment'})
echo nvim_get_hl(99, {})
"---
try | echo nvim_set_hl(0, 'ErrA', {'fg': 'nosuchcolor'}) | catch | echo v:exception | endtry
try | echo nvim_set_hl(0, 'ErrA', {'fg': v:true}) | catch | echo v:exception | endtry
try | echo nvim_set_hl(0, 'ErrA', {'ctermfg': 'fg'}) | catch | echo v:exception | endtry
try | echo nvim_set_hl(0, 'ErrA', {'blend': 101}) | catch | echo v:exception | endtry
try | echo nvim_set_hl(0, 'ErrA', {'blend': 'x'}) | catch | echo v:exception | endtry
try | echo nvim_set_hl(0, 'ErrA', {'url': 'x'}) | catch | echo v:exception | endtry
try | echo nvim_set_hl(0, 'ErrA', {'nope': 1}) | catch | echo v:exception | endtry
try | echo nvim_set_hl(0, 'ErrA', {'cterm': 1}) | catch | echo v:exception | endtry
try | echo nvim_set_hl(0, 'ErrA', {'cterm': {'nope': 1}}) | catch | echo v:exception | endtry
try | echo nvim_set_hl(0, 'ErrA', {'link': 1.5}) | catch | echo v:exception | endtry
try | echo nvim_set_hl(0, 'a b', {}) | catch | echo v:exception | endtry
try | echo nvim_set_hl(0, '', {}) | catch | echo v:exception | endtry
try | echo nvim_set_hl('x', 'ErrA', {}) | catch | echo v:exception | endtry
try | echo nvim_set_hl(0, 'ErrA', 1) | catch | echo v:exception | endtry
try | echo nvim_set_hl(0, 'ErrA', {'bold': 'x'}) | catch | echo v:exception | endtry
call nvim_set_hl(0, 'ErrB', {'fg': 'NONE', 'bg': '', 'ctermfg': 'none', 'cterm': [], 'link': ''})
echo nvim_get_hl(0, {'name': 'ErrB'}) hlexists('ErrA')
call nvim_set_hl(0, 'Normal', {'fg': '#123456', 'bg': '#000000', 'ctermbg': 0, 'ctermfg': 300})
call nvim_set_hl(0, 'ErrC', {'fg': 'bg', 'bg': 'fg'})
echo nvim_get_hl(0, {'name': 'ErrC'}) nvim_get_hl(0, {'name': 'Normal'})
hi ErrC
"---
let g:oi = nvim_get_all_options_info()
echo len(g:oi) g:oi.tabstop g:oi.shortmess
echo map(copy(g:oi), {k, v -> [v.shortname, v.scope, v.global_local, v.commalist, v.flaglist, v.allows_duplicates, v.type, v.was_set, v.last_set_sid]})
"---
let g:oi = nvim_get_all_options_info()
echo filter(map(copy(g:oi), {k, v -> v.default}), {k -> index(['backupdir', 'backupskip', 'directory', 'helpfile', 'packlockfile', 'packpath', 'runtimepath', 'shell', 'undodir', 'viewdir'], k) < 0})
"---
set ts=4
setlocal sw=3
setglobal sts=2
echo nvim_get_option_info2('ts', {})
echo nvim_get_option_info2('sw', {'scope': 'local'}) nvim_get_option_info2('sw', {'scope': 'global'}) nvim_get_option_info2('sw', {})
echo nvim_get_option_info2('sts', {'scope': 'local'}) nvim_get_option_info2('sts', {'scope': 'global'}) nvim_get_option_info2('sts', {})
echo nvim_get_option_info('sw') nvim_get_option_info2('wrap', {'win': 0}) nvim_get_option_info2('et', {'buf': 0})
echo nvim_get_option_info2('statusline', {'win': 0}) nvim_get_option_info2('undolevels', {'buf': 0, 'scope': 'local'})
"---
try | echo nvim_get_option_info2('nosuch', {}) | catch | echo v:exception | endtry
try | echo nvim_get_option_info('nosuch') | catch | echo v:exception | endtry
try | echo nvim_get_option_info2('ts', {'scope': 'x'}) | catch | echo v:exception | endtry
try | echo nvim_get_option_info2('ts', {'tab': 0}) | catch | echo v:exception | endtry
try | echo nvim_get_option_info2('ts', {'filetype': 'c', 'buf': 0}) | catch | echo v:exception | endtry
try | echo nvim_get_option_info2('ts', {'buf': 0, 'win': 0}) | catch | echo v:exception | endtry
try | echo nvim_get_option_info2('ts', {'buf': 0, 'scope': 'global'}) | catch | echo v:exception | endtry
try | echo nvim_get_option_info2('ts', {'win': 0}) | catch | echo v:exception | endtry
try | echo nvim_get_option_info2('wrap', {'buf': 0}) | catch | echo v:exception | endtry
try | echo nvim_get_option_info2('hidden', {'win': 0}) | catch | echo v:exception | endtry
try | echo nvim_get_option_info2('ts', {'win': 9999}) | catch | echo v:exception | endtry
try | echo nvim_get_option_info2('ts', {'buf': 9999}) | catch | echo v:exception | endtry
try | echo nvim_get_option_info2('ts', {'win': 'x'}) | catch | echo v:exception | endtry
try | echo nvim_get_option_info2('ts', {'nope': 1}) | catch | echo v:exception | endtry
try | echo nvim_get_option_info2(1, {}) | catch | echo v:exception | endtry
try | echo nvim_get_option_info2('ts', {'filetype': 'c'}) | catch | echo v:exception | endtry
"---
call setline(1, ['a', 'b', 'c', 'd'])
echo nvim_parse_cmd('echo "foo"', {})
echo nvim_parse_cmd('2,3d x', {})
echo nvim_parse_cmd('4,s/a/b/g', {})
echo nvim_parse_cmd('silent! vertical 3tab split foo bar', {})
echo nvim_parse_cmd('botright 2verbose filter! /x/ ls! | echo 1', {})
echo nvim_parse_cmd('map  a  b  c', {})
echo nvim_parse_cmd('sandbox keepalt keepjumps keepmarks keeppatterns lockmarks noswapfile noautocmd hide confirm browse unsilent horizontal aboveleft wincmd p', {})
echo nvim_parse_cmd('2', {})
echo nvim_parse_cmd('aboveleft', {})
echo nvim_parse_cmd('put a', {})
echo nvim_parse_cmd('5bnext', {})
echo nvim_parse_cmd('sleep 3', {})
echo nvim_parse_cmd('!ls -l', {})
echo nvim_parse_cmd('edit ++ff=dos +1 file', {})
"---
command! -nargs=* -range -count=4 -bang -register -addr=buffers Foo echo <q-args>
command! -nargs=? Bar echo <q-args>
command! -nargs=1 -complete=file Baz echo <q-args>
echo nvim_parse_cmd('Foo! a b', {})
echo nvim_parse_cmd('3Foo x', {})
echo nvim_parse_cmd('Bar a b', {})
echo nvim_parse_cmd('Baz a b', {})
try | echo nvim_parse_cmd('', {}) | catch | echo v:exception | endtry
try | echo nvim_parse_cmd('" x', {}) | catch | echo v:exception | endtry
try | echo nvim_parse_cmd('nosuchcmd', {}) | catch | echo v:exception | endtry
try | echo nvim_parse_cmd('echo! x', {}) | catch | echo v:exception | endtry
try | echo nvim_parse_cmd('2echo x', {}) | catch | echo v:exception | endtry
try | echo nvim_parse_cmd('sleep 0', {}) | catch | echo v:exception | endtry
try | echo nvim_parse_cmd('Fo', {}) | catch | echo v:exception | endtry
try | echo nvim_parse_cmd('echo', {'x': 1}) | catch | echo v:exception | endtry
"---
call setline(1, ['a', 'b', 'c', 'd'])
echo nvim_cmd({'cmd': 'echo', 'args': ['"x"', '1']}, {'output': v:true})
call nvim_cmd({'cmd': 'delete', 'range': [2, 3]}, {})
echo getline(1, '$')
call nvim_cmd({'cmd': 'normal', 'args': ['Ax'], 'bang': v:true}, {})
echo getline(1, '$')
echo nvim_cmd({'cmd': 'ls', 'mods': {'silent': v:true}}, {'output': v:true}) == ''
echo nvim_cmd({'cmd': 'echo', 'args': ['1'], 'mods': {'unsilent': v:true}}, {'output': v:true})
call nvim_cmd({'cmd': 'yank', 'reg': 'q', 'range': [1]}, {})
echo getreg('q')
call nvim_cmd({'cmd': 'put', 'reg': 'q'}, {})
echo getline(1, '$')
call nvim_cmd({'cmd': 'split', 'mods': {'vertical': v:true}}, {})
echo winlayout()[0] winnr('$')
call nvim_cmd({'cmd': 'only'}, {})
call nvim_cmd({'cmd': '', 'range': [2]}, {})
echo line('.')
echo nvim_cmd({'cmd': 'echo', 'args': [1, v:true, 'a|b']}, {'output': v:true})
echo nvim_cmd({'cmd': 'let', 'args': ['g:zz', '=', '3']}, {}) g:zz
echo nvim_cmd({'cmd': 'aboveleft'}, {})
"---
call setline(1, ['a', 'b', 'c', 'd'])
try | echo nvim_cmd({}, {}) | catch | echo v:exception | endtry
try | echo nvim_cmd({'cmd': ''}, {}) | catch | echo v:exception | endtry
try | echo nvim_cmd({'cmd': 'nosuch'}, {}) | catch | echo v:exception | endtry
try | echo nvim_cmd({'cmd': 'ech'}, {}) | catch | echo v:exception | endtry
try | echo nvim_cmd({'cmd': 'echo', 'range': [1]}, {}) | catch | echo v:exception | endtry
try | echo nvim_cmd({'cmd': 'delete', 'range': [1, 2, 3]}, {}) | catch | echo v:exception | endtry
try | echo nvim_cmd({'cmd': 'delete', 'range': [-1]}, {}) | catch | echo v:exception | endtry
try | echo nvim_cmd({'cmd': 'echo', 'bang': v:true}, {}) | catch | echo v:exception | endtry
try | echo nvim_cmd({'cmd': 'echo', 'count': 1}, {}) | catch | echo v:exception | endtry
try | echo nvim_cmd({'cmd': 'delete', 'count': -1}, {}) | catch | echo v:exception | endtry
try | echo nvim_cmd({'cmd': 'delete', 'reg': 'ab'}, {}) | catch | echo v:exception | endtry
try | echo nvim_cmd({'cmd': 'delete', 'reg': '='}, {}) | catch | echo v:exception | endtry
try | echo nvim_cmd({'cmd': 'delete', 'reg': '%'}, {}) | catch | echo v:exception | endtry
try | echo nvim_cmd({'cmd': 'echo', 'reg': 'a'}, {}) | catch | echo v:exception | endtry
try | echo nvim_cmd({'cmd': 'only', 'args': ['x']}, {}) | catch | echo v:exception | endtry
try | echo nvim_cmd({'cmd': 'echo', 'args': [' ']}, {}) | catch | echo v:exception | endtry
try | echo nvim_cmd({'cmd': 'echo', 'args': [[1]]}, {}) | catch | echo v:exception | endtry
try | echo nvim_cmd({'cmd': 'echo', 'mods': {'split': 'x'}}, {}) | catch | echo v:exception | endtry
try | echo nvim_cmd({'cmd': 'normal', 'mods': {'sandbox': v:true}, 'args': ['x']}, {}) | catch | echo v:exception | endtry
try | echo nvim_cmd({'cmd': 'echo', 'nope': 1}, {}) | catch | echo v:exception | endtry
try | echo nvim_cmd({'cmd': 'echo'}, {'nope': 1}) | catch | echo v:exception | endtry
try | echo nvim_cmd({'cmd': 'delete', 'count': 2, 'args': ['3']}, {}) | catch | echo v:exception | endtry
try | echo nvim_cmd({'cmd': 'echo', 'args': ['nosuchvar']}, {}) | catch | echo v:exception | endtry
call nvim_cmd({'cmd': 'delete', 'args': ['2']}, {})
echo getline(1, '$')
"---
command! -bar -nargs=* Qb echo <q-args>
command! -nargs=1 -complete=file Fx echo <q-args>
command! -register -nargs=* Rg echo '[' .. <q-reg> .. ']' <q-args>
file foo.txt
echo nvim_cmd({'cmd': 'Qb', 'args': ['a|b', 'c']}, {'output': v:true})
echo nvim_cmd({'cmd': 'Qb', 'args': ['a|b'], 'magic': {'bar': v:false}}, {'output': v:true})
echo nvim_cmd({'cmd': 'Fx', 'args': ['%']}, {'output': v:true})
echo nvim_cmd({'cmd': 'Fx', 'args': ['%'], 'magic': {'file': v:false}}, {'output': v:true})
echo nvim_cmd({'cmd': 'Qb', 'args': ['%'], 'magic': {'file': v:true}}, {'output': v:true})
echo nvim_cmd({'cmd': 'Rg', 'args': ['a', 'b']}, {'output': v:true})
echo nvim_cmd({'cmd': 'Rg', 'reg': 'x', 'args': ['a']}, {'output': v:true})
autocmd CmdUndefined Zz command! Zz echo 'zz'
echo nvim_cmd({'cmd': 'Zz'}, {'output': v:true})
try | echo nvim_cmd({'cmd': 'Zy'}, {}) | catch | echo v:exception | endtry
"---
command! -nargs=_ -complete=file Us echo <q-args>
echo nvim_parse_cmd('Us a  b', {})
echo nvim_get_commands({}).Us.nargs
command Us
call nvim_create_user_command('Ut', 'echo <q-args>', {'nargs': '_'})
echo nvim_get_commands({}).Ut.nargs
Us x  y
echo getcompletion('Us a b', 'cmdline')
"---
let f = tempname() | call writefile(0z61FF62C3A9800A00FE, f)
let l = readfile(f)
echo len(l) msgpackdump(l, 'B')
let g = tempname() | call writefile(l, g, 'b')
echo readblob(g)
echo msgpackdump(msgpackparse(msgpackdump(l)), 'B')
echo readblob(f) == readblob(g)
"---
let l = msgpackdump([0z80FF00])
echo msgpackparse(l)
echo msgpackparse(msgpackdump([0zC0FF, 0zC3]))
echo msgpackdump(msgpackdump([0zC0FF]), 'B')
"---
function E(l)
  let p = msgpackparse(a:l)
  return map(range(0, len(p) - 1, 4), {_, i -> [p[i], p[i + 2], p[i + 3]]})
endfunction
let @a = 'hello' | let @b = "x\xffy" | call setreg('c', ['l1', 'l2'], 'l')
let c = nvim_get_context({'types': ['regs']})
echo keys(c) c.funcs c.jumps c.bufs c.gvars
echo E(c.regs)
let @a = 'other' | let @d = 'dd'
echo nvim_load_context(c)
echo @a @b getreg('c', 1, 1) getregtype('c') @d
"---
function E(l)
  let p = msgpackparse(a:l)
  return map(range(0, len(p) - 1, 4), {_, i -> [p[i], p[i + 2], p[i + 3]]})
endfunction
let g:x = 1 | let g:Y = [1, 'a', {'k': 0z01}] | let g:F = function('tr') | let g:s = "\xc3\xa9\x80"
let c = nvim_get_context({'types': ['gvars']})
echo E(c.gvars)
unlet g:x g:Y g:s
echo nvim_load_context(c)
echo g:x g:Y g:s exists('g:F')
"---
function Foo(a)
  return a:a * 2
endfunction
function s:Bar()
  return 'bar'
endfunction
echo nvim_get_context({'types': ['sfuncs']}).funcs
let c = nvim_get_context({'types': ['funcs']})
echo filter(copy(c.funcs), 'v:val =~ "Foo"')
delfunction Foo
echo nvim_load_context(c)
echo Foo(3)
"---
echo sort(keys(nvim_get_context({})))
echo len(msgpackparse(nvim_get_context({'types': ['bufs']}).bufs))
echo nvim_get_context({'types': ['jumps']}).jumps
try | echo nvim_get_context({'types': ['x']}) | catch | echo v:exception | endtry
try | echo nvim_get_context({'types': 'x'}) | catch | echo v:exception | endtry
try | echo nvim_get_context({'foo': 1}) | catch | echo v:exception | endtry
try | echo nvim_get_context(1) | catch | echo v:exception | endtry
try | echo nvim_get_context({'types': [1]}).regs | catch | echo v:exception | endtry
let @a = 'kept'
try | echo nvim_load_context({'regs': 1}) | catch | echo v:exception | endtry
echo @a
try | echo nvim_load_context({'regs': [1]}) | catch | echo v:exception | endtry
try | echo nvim_load_context(1) | catch | echo v:exception | endtry
try | echo nvim_load_context({'gvars': ['a']}) | catch | echo v:exception | endtry
echo nvim_load_context({})
"---
echo getmousepos()
"---
set laststatus=0
echo getmousepos()
"---
echo 1 getmousepos()
"---
silent echo 1
echo getmousepos().winid
"---
echo ""
echo getmousepos().winid
"---
set cmdheight=3
echo getmousepos().winid
"---
set cmdheight=1
echo getmousepos().winid
"---
redraw
echo getmousepos().winid
"---
call feedkeys(":\<Esc>", 'x')
echo getmousepos().winid
"---
split
vsplit
echo getmousepos()
"---
set display=lastline
echo getmousepos().winid
"---
echomsg 'x'
echo getmousepos().winid
"---
echo nvim_get_hl_ns({})
echo nvim_get_hl_ns({'winid': win_getid()})
try | echo nvim_get_hl_ns({'winid': 9999}) | catch | echo v:exception | endtry
try | echo nvim_get_hl_ns({'x': 1}) | catch | echo v:exception | endtry
"---
let ns = nvim_create_namespace('a')
call nvim_set_hl_ns(ns)
echo nvim_get_hl_ns({}) nvim_get_hl_ns({'winid': win_getid()})
try | call nvim_set_hl_ns(-1) | catch | echo v:exception | endtry
try | call nvim_set_hl_ns('x') | catch | echo v:exception | endtry
call nvim_set_hl_ns(0)
echo nvim_get_hl_ns({})
"---
let ns = nvim_create_namespace('b')
call nvim_win_set_hl_ns(0, ns)
echo nvim_get_hl_ns({'winid': win_getid()}) nvim_get_hl_ns({})
split
echo nvim_get_hl_ns({'winid': win_getid()})
try | call nvim_win_set_hl_ns(0, -2) | catch | echo v:exception | endtry
try | call nvim_win_set_hl_ns(9999, 1) | catch | echo v:exception | endtry
call nvim_win_set_hl_ns(0, -1)
echo nvim_get_hl_ns({'winid': win_getid()})
"---
setlocal winhighlight=Normal:Search
let a = nvim_get_hl_ns({'winid': win_getid()})
echo a > 0 nvim_create_namespace('') - a
setlocal winhighlight=
echo nvim_get_hl_ns({'winid': win_getid()})
setlocal winhighlight=Normal:Search
echo nvim_get_hl_ns({'winid': win_getid()}) == a
"---
let ns = nvim_create_namespace('c')
call nvim_win_set_hl_ns(0, ns)
setlocal winhighlight=Normal:Search
echo nvim_get_hl_ns({'winid': win_getid()}) == ns
setlocal winhighlight=
echo nvim_get_hl_ns({'winid': win_getid()}) == ns
"---
let ns = nvim_create_namespace('d')
call nvim_set_hl(ns, 'Visual', {'fg': '#ff0000'})
call nvim_win_set_hl_ns(0, ns)
echo nvim_get_hl(ns, {'name': 'Visual'})
"---
set winhighlight=Normal:Search
split
let a = nvim_get_hl_ns({'winid': win_getid()})
wincmd w
echo a > 0 nvim_get_hl_ns({'winid': win_getid()}) > 0 a != nvim_get_hl_ns({'winid': win_getid()})
"---
call nvim_echo([['a', 'ErrorMsg'], ['b'], ['c', 'Title']], 1, {})
messages
echo execute('messages')
"---
echo nvim_echo([['x']], 0, {})
echo nvim_echo([['y']], 1, {})
echo nvim_echo([['z']], 0, {'id': 'my.id'})
echo nvim_echo([['w']], 0, {'id': 1})
messages
echo nvim_echo([['v']], 0, {})
"---
try | call nvim_echo([['w']], 0, {'id': 99}) | catch | echo v:exception | endtry
"---
call nvim_echo('x', 0, {})
"---
call nvim_echo(['x'], 0, {})
"---
call nvim_echo([[]], 0, {})
"---
call nvim_echo([['a', 'b', 'c']], 0, {})
"---
call nvim_echo([[1]], 0, {})
"---
call nvim_echo([['a', []]], 0, {})
"---
call nvim_echo([['a']], [], {})
"---
call nvim_echo([['a']], 0, [])
"---
call nvim_echo([['a']], 0, {'foo': 1})
"---
call nvim_echo([['a']], 0, {'err': 'x'})
"---
call nvim_echo([['a']], 0, {'kind': 1})
"---
call nvim_echo([['a']], 0, {'title': 't'})
"---
call nvim_echo([['a']], 0, {'kind': 'progress', 'status': 'x', 'source': 's'})
"---
call nvim_echo([['a']], 0, {'kind': 'progress', 'percent': 101, 'source': 's'})
"---
call nvim_echo([['a']], 0, {'kind': 'progress'})
"---
call nvim_echo([['a']], 0, {'kind': 'progress', 'source': 'nvim'})
"---
call nvim_echo([['a']], 0, {'id': []})
"---
call nvim_echo([['a', 9999]], 0, {})
call nvim_echo([['b', 0]], 1, {})
call nvim_echo([['c', '']], 1, {})
call nvim_echo([['d', 'NoSuchGroupX']], 1, {})
echo hlexists('NoSuchGroupX')
messages
"---
call nvim_echo([['a']], 2, {})
call nvim_echo([['b']], 1, {'err': 0, 'verbose': 0})
messages
"---
try | call nvim_echo([['e1'], ['e2', 'Title']], 1, {'err': 1}) | catch | echo v:exception | endtry
"---
echoerr 'x' | call nvim_echo([['e3'], ['e4', 'Title']], 1, {'err': v:true})
echo v:errmsg
messages
"---
call nvim_echo([['e5']], 0, {'err': 1})
call nvim_echo([['e6', 'Title']], 0, {'err': 1})
echo v:errmsg
messages
"---
func F()
  call nvim_echo([['e7']], 1, {'err': 1})
  echo 'after'
endfunc
call F()
silent! call nvim_echo([['e8']], 1, {'err': 1})
echo v:errmsg
messages
"---
autocmd Progress * echo 'P' v:event expand('<amatch>')
echo nvim_echo([['m1']], 1, {'kind': 'progress', 'source': 'src', 'status': 'running', 'percent': 5, 'title': 'T', 'data': {'k': 1}})
echo nvim_echo([['m2']], 1, {'kind': 'progress', 'source': 'src', 'status': 'success'})
echo nvim_echo([['m3']], 1, {'kind': 'progress', 'source': 'src', 'status': 'failed', 'title': 'U'})
echo nvim_echo([['m4']], 1, {'kind': 'progress', 'source': 'src', 'status': 'cancel', 'title': 'V', 'percent': 0})
echo nvim_echo([['m5']], 1, {'kind': 'progress', 'source': 'src', 'title': 'W'})
messages
"---
call nvim_echo([['k1']], 1, {})
autocmd Progress * echo 'P'
call nvim_echo([['m1']], 1, {'kind': 'progress', 'source': 'src', 'percent': 50})
call nvim_echo([['k2']], 1, {})
set messagesopt=hit-enter,history:500
call nvim_echo([['m2']], 1, {'kind': 'progress', 'source': 'src'})
echo 'sep'
messages
"---
call nvim_echo([["l1\nl2\tt\x01"]], 1, {})
call nvim_echo([["\nlead\n"]], 1, {})
call nvim_echo([], 1, {})
call nvim_echo([['']], 1, {})
call nvim_echo([['end']], 1, {})
messages
"---
set verbose=0
call nvim_echo([['v1']], 1, {'verbose': 1})
set verbose=1
call nvim_echo([['v2']], 1, {'verbose': 1})
call nvim_echo([['k']], 1, {'kind': 'mykind'})
messages
"---
silent call nvim_echo([['s1']], 1, {})
redir => g:r
call nvim_echo([['r1'], ["r2\n"]], 0, {})
redir END
echo string(g:r)
messages
"---
call nvim_echo([['t1']], 1, {'_truncate': 1})
filter /zzz/ call nvim_echo([['t2']], 1, {})
messages
"---
echo nvim_echo([['a']], 0, {})
marks
echo nvim_echo([['b']], 0, {})
marks x
echo nvim_echo([['c']], 0, {})
oldfiles
echo nvim_echo([['d']], 0, {})
silent marks
echo nvim_echo([['f']], 0, {})
let m = execute('marks')
echo nvim_echo([['g']], 0, {})
"---
let vf = tempname() | exe 'set verbosefile=' .. vf
call nvim_echo([['v1']], 1, {'verbose': 1})
echo 'after'
call nvim_echo([['v2'], ['v3']], 0, {'verbose': 1, 'kind': 'k'})
echomsg 'more'
call nvim_echo([['v4']], 1, {})
set verbosefile=
echo readfile(vf)
messages
"---
let vd = tempname() | call mkdir(vd) | exe 'set verbosefile=' .. vd .. '/f'
call nvim_echo([['w1']], 1, {'verbose': 1})
call delete(vd, 'rf')
try | echomsg 'x' | catch | echo v:exception->split(vd, 1) | endtry
echomsg 'y'
set verbosefile=
echo 'z'
"---
set winhighlight=Normal:Search
let a = nvim_get_hl_ns({'winid': win_getid()})
split
let b = nvim_get_hl_ns({'winid': win_getid()})
let c = nvim_create_namespace('')
echo b - a c - a
vsplit
echo nvim_get_hl_ns({'winid': win_getid()}) - a
"---
let ns = nvim_create_namespace('l')
call nvim_set_hl(ns, 'La', {'fg': 1})
call nvim_set_hl(ns, 'Lb', {'link': 'La'})
call nvim_set_hl(ns, 'Lc', {'link': 'Lb'})
echo nvim_get_hl(ns, {'name': 'Lc'}) nvim_get_hl(ns, {'name': 'Lc', 'link': v:false})
echo nvim_get_hl(ns, {'id': hlID('Lb'), 'link': v:false}) nvim_get_hl(ns, {'id': hlID('Lb')})
echo nvim_get_hl(ns, {'link': v:false})
echo nvim_get_hl(ns, {})
hi link Lg Comment
call nvim_set_hl(ns, 'Ld', {'link': 'Lg'})
echo nvim_get_hl(ns, {'name': 'Ld', 'link': v:false}) nvim_get_hl(ns, {'name': 'Ld'})
call nvim_set_hl(ns, 'Le', {'link': 'Missing'})
echo nvim_get_hl(ns, {'name': 'Le'}) nvim_get_hl(ns, {'name': 'Missing'})
echo nvim_get_hl(ns, {'name': 'Lz'}) nvim_get_hl(ns, {'name': 'Lz', 'create': v:false})
"---
let ns = nvim_create_namespace('f')
call nvim_set_hl_ns_fast(ns)
echo nvim_get_hl_ns({}) == ns nvim_get_hl_ns({'winid': win_getid()})
call nvim_set_hl_ns(ns)
call nvim_set_hl_ns_fast(0)
echo nvim_get_hl_ns({}) == ns
call nvim_set_hl_ns_fast(-1)
echo nvim_get_hl_ns({}) == ns
try | call nvim_set_hl_ns_fast(-2) | catch | echo v:exception | endtry
try | call nvim_set_hl_ns_fast(9999) | catch | echo v:exception | endtry
try | call nvim_set_hl_ns_fast('x') | catch | echo v:exception | endtry
"---
let ns = nvim_create_namespace('u')
call nvim_set_hl(ns, 'Ua', {'fg': 1, 'italic': v:true})
call nvim_set_hl(ns, 'Ub', {'link': 'Ua'})
call nvim_set_hl(ns, 'Ub', {'bold': v:true, 'update': v:true})
echo nvim_get_hl(ns, {'name': 'Ub'})
hi Ug guifg=Red gui=underline
call nvim_set_hl(ns, 'Uc', {'link': 'Ug'})
call nvim_set_hl(ns, 'Uc', {'bold': v:true, 'update': v:true})
echo nvim_get_hl(ns, {'name': 'Uc'})
hi Uh guibg=Blue
call nvim_set_hl(ns, 'Uh', {'italic': v:true, 'update': v:true})
echo nvim_get_hl(ns, {'name': 'Uh'})
hi link Ui Ug
call nvim_set_hl(ns, 'Ui', {'sp': 2, 'update': v:true})
echo nvim_get_hl(ns, {'name': 'Ui'})
call nvim_set_hl(ns, 'Ud', {'link': 'Ue'})
call nvim_set_hl(ns, 'Ud', {'bold': v:true, 'update': v:true})
echo nvim_get_hl(ns, {'name': 'Ud'})
