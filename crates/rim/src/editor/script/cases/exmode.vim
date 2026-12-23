call setline(1, ['one', 'two', 'three', 'four'])
call feedkeys("1q:echo 'hi'\r2\r\rs/t/T/\rfoo\recho 1 | bar | echo 2\r$\r\r\e", "xt!")
echo bufname() winnr('$') mode() line('.') col('.') &buftype &bufhidden &filetype &l:statuscolumn
echo getline(1, '$')
echo getbufline(1, 1, '$') getcurpos(win_getid(1))
echo histnr(':') histget(':', -1) histget(':', -2) histget(':', 1)
"---
call setline(1, ['a', 'b'])
call feedkeys("1q:append\rx\ry\r.\r1,2p\r=\r\e", "xt!")
echo getline(1, '$')
echo getbufline(1, 1, '$')
"---
call feedkeys(":exmode\rfunction F()\rreturn 7\rendfunction\recho F()\rif 1\recho 'y'\relse\recho 'n'\rendif\r\e", "xt!")
echo getline(1, '$')
echo exists('*F') histget(':', -1)
"---
call setline(1, ['a', 'b'])
call feedkeys("1q:echo \"x\\ny\"\rvisual\r", "xt!")
echo bufname() winnr('$') mode() line('.') histget(':', -1) bufexists('[Ex mode]')
"---
call feedkeys("q:", "xt!")
call feedkeys("1q:\e", "xt!")
echo bufname() winnr('$')
"---
normal 1q:
echo winnr('$') mode()
exe "normal 1q:echo 1\r"
echo winnr('$') mode()
"---
call setline(1, ['x', 'y'])
g/x/exmode
echo winnr('$') mode()
"---
new
call setline(1, ['p', 'q'])
call feedkeys("1q:close\r$\r\e", "xt!")
echo winnr('$') bufname() getline(1, '$')
"---
call feedkeys("1q:\e", "xt!")
imap <buffer>
nmap <buffer>
echo maparg('<CR>', 'i') maparg('<NL>', 'n')
"---
augroup T | au CmdwinEnter * echo 'enter' expand('<afile>') | au CmdwinLeave * echo 'leave' | augroup END
call feedkeys("1q:visual\r", "xt!")
echo winnr('$')
"---
call setline(1, ['a', 'b', 'c'])
call feedkeys("1q:2\rd\r\r\e", "xt!")
echo getline(1, '$')
echo getbufline(1, 1, '$')
