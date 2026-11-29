call setline(1, ["a","b"])
try | execute "normal! dp" | catch | echo v:exception | endtry
try | execute "normal! 2do" | catch | echo v:exception | endtry
try | execute "normal! dpx" | catch | echo v:exception | endtry
echo getline(1,'$')
"---
call setline(1, ["a","b"])
try | execute "normal! cp" | catch | echo v:exception | endtry
try | execute "normal! yo" | catch | echo v:exception | endtry
echo getline(1,'$')
