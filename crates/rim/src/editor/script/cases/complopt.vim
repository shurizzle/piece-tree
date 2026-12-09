let g:r = []
try | let &cpt = '.' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &l:cpt = '.' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &g:cpt = '.' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &cpt = '.,w' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &l:cpt = '.,w' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &g:cpt = '.,w' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &cpt = 'w,b,u' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &l:cpt = 'w,b,u' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &g:cpt = 'w,b,u' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &cpt = 'k' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &l:cpt = 'k' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &g:cpt = 'k' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &cpt = 'kspell' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &l:cpt = 'kspell' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &g:cpt = 'kspell' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &cpt = 'k/tmp/x' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &l:cpt = 'k/tmp/x' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &g:cpt = 'k/tmp/x' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &cpt = 's' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &l:cpt = 's' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &g:cpt = 's' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &cpt = 's/tmp/y' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &l:cpt = 's/tmp/y' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &g:cpt = 's/tmp/y' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &cpt = 'i' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &l:cpt = 'i' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &g:cpt = 'i' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &cpt = 'd' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &l:cpt = 'd' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &g:cpt = 'd' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &cpt = ']' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &l:cpt = ']' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &g:cpt = ']' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &cpt = 't' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &l:cpt = 't' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &g:cpt = 't' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &cpt = 'U' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &l:cpt = 'U' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &g:cpt = 'U' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &cpt = 'f' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &l:cpt = 'f' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &g:cpt = 'f' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &cpt = 'F' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &l:cpt = 'F' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &g:cpt = 'F' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &cpt = 'Ffoo' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &l:cpt = 'Ffoo' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &g:cpt = 'Ffoo' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &cpt = 'Fa\\,b' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &l:cpt = 'Fa\\,b' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &g:cpt = 'Fa\\,b' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &cpt = 'o' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &l:cpt = 'o' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &g:cpt = 'o' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &cpt = '.^5' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &l:cpt = '.^5' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &g:cpt = '.^5' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &cpt = '.^' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &l:cpt = '.^' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &g:cpt = '.^' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &cpt = '.^a' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &l:cpt = '.^a' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &g:cpt = '.^a' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &cpt = 'w^3,b' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &l:cpt = 'w^3,b' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &g:cpt = 'w^3,b' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &cpt = 'a' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &l:cpt = 'a' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &g:cpt = 'a' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &cpt = '.a' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &l:cpt = '.a' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &g:cpt = '.a' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &cpt = '.,,w' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &l:cpt = '.,,w' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &g:cpt = '.,,w' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &cpt = '. ,w' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &l:cpt = '. ,w' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &g:cpt = '. ,w' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &cpt = '.,' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &l:cpt = '.,' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &g:cpt = '.,' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &cpt = ',.' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &l:cpt = ',.' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &g:cpt = ',.' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &cpt = ' .' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &l:cpt = ' .' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &g:cpt = ' .' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &cpt = '.\\,w' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &l:cpt = '.\\,w' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &g:cpt = '.\\,w' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &cpt = 'k^3' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &l:cpt = 'k^3' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &g:cpt = 'k^3' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &cpt = 'k^' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &l:cpt = 'k^' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &g:cpt = 'k^' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &cpt = 'x' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &l:cpt = 'x' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &g:cpt = 'x' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &cpt = '' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &l:cpt = '' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &g:cpt = '' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &cpt = 'kspell,.' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &l:cpt = 'kspell,.' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &g:cpt = 'kspell,.' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &cpt = '.,.' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &l:cpt = '.,.' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &g:cpt = '.,.' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &cpt = '.^5,w^7,b^1' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &l:cpt = '.^5,w^7,b^1' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &g:cpt = '.^5,w^7,b^1' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &cpt = 'u^12' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &l:cpt = 'u^12' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &g:cpt = 'u^12' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &cpt = 't^' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &l:cpt = 't^' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &g:cpt = 't^' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &cpt = ']^2' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &l:cpt = ']^2' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &g:cpt = ']^2' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &cpt = 'foo' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &l:cpt = 'foo' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &g:cpt = 'foo' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &cpt = 'F^1' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &l:cpt = 'F^1' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &g:cpt = 'F^1' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &cpt = 'Ffoo^3' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &l:cpt = 'Ffoo^3' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &g:cpt = 'Ffoo^3' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &cpt = '.,w,b,u,t,k,s,i,d,],U,f,F,o' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &l:cpt = '.,w,b,u,t,k,s,i,d,],U,f,F,o' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
try | let &g:cpt = '.,w,b,u,t,k,s,i,d,],U,f,F,o' | catch | call add(g:r, v:exception) | endtry
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
silent! set cpt+=k
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
set cpt=.,k
silent! setlocal cpt+=k
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
set cpt=.,k
silent! setglobal cpt+=k
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
silent! set cpt+=.
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
set cpt=.,k
silent! setlocal cpt+=.
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
set cpt=.,k
silent! setglobal cpt+=.
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
silent! set cpt-=w
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
set cpt=.,k
silent! setlocal cpt-=w
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
set cpt=.,k
silent! setglobal cpt-=w
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
silent! set cpt^=k
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
set cpt=.,k
silent! setlocal cpt^=k
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
set cpt=.,k
silent! setglobal cpt^=k
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
silent! set cpt&
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
set cpt=.,k
silent! setlocal cpt&
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
set cpt=.,k
silent! setglobal cpt&
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
silent! set cpt<
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
set cpt=.,k
silent! setlocal cpt<
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
set cpt=.,k
silent! setglobal cpt<
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
silent! set cpt+=x
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
set cpt=.,k
silent! setlocal cpt+=x
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
set cpt=.,k
silent! setglobal cpt+=x
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
silent! set cpt-=.,w
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
set cpt=.,k
silent! setlocal cpt-=.,w
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
set cpt=.,k
silent! setglobal cpt-=.,w
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
silent! set cpt+=,
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
set cpt=.,k
silent! setlocal cpt+=,
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
set cpt=.,k
silent! setglobal cpt+=,
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
silent! set cpt+=w,k
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
set cpt=.,k
silent! setlocal cpt+=w,k
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
set cpt=.,k
silent! setglobal cpt+=w,k
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
silent! set cpt=.,w
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
set cpt=.,k
silent! setlocal cpt=.,w
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
set cpt=.,k
silent! setglobal cpt=.,w
echo &cpt &l:cpt &g:cpt string(g:r)
"---
let g:r = []
set cpt=.,k
enew
echo &cpt &l:cpt &g:cpt
setlocal cpt=w
bprevious
echo &cpt
bnext
echo &cpt &g:cpt
"---
let g:r = []
setlocal cpt=w
enew
echo &cpt &g:cpt
bprevious
echo &cpt
"---
set cpt?
setlocal cpt?
setglobal cpt?
set complete?
echo getbufvar('%','&cpt') getbufvar('%','&')['complete']
"---
let g:r = []
try | let &cot = 'menu' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &l:cot = 'menu' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &g:cot = 'menu' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &cot = 'menuone' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &l:cot = 'menuone' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &g:cot = 'menuone' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &cot = 'menu,menuone' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &l:cot = 'menu,menuone' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &g:cot = 'menu,menuone' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &cot = 'longest' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &l:cot = 'longest' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &g:cot = 'longest' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &cot = 'preview' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &l:cot = 'preview' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &g:cot = 'preview' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &cot = 'popup' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &l:cot = 'popup' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &g:cot = 'popup' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &cot = 'noinsert' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &l:cot = 'noinsert' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &g:cot = 'noinsert' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &cot = 'noselect' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &l:cot = 'noselect' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &g:cot = 'noselect' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &cot = 'fuzzy' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &l:cot = 'fuzzy' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &g:cot = 'fuzzy' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &cot = 'nosort' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &l:cot = 'nosort' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &g:cot = 'nosort' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &cot = 'preinsert' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &l:cot = 'preinsert' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &g:cot = 'preinsert' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &cot = 'nearest' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &l:cot = 'nearest' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &g:cot = 'nearest' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &cot = 'menu,menu' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &l:cot = 'menu,menu' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &g:cot = 'menu,menu' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &cot = 'foo' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &l:cot = 'foo' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &g:cot = 'foo' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &cot = 'menu,foo' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &l:cot = 'menu,foo' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &g:cot = 'menu,foo' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &cot = '' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &l:cot = '' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &g:cot = '' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &cot = 'menu,' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &l:cot = 'menu,' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &g:cot = 'menu,' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &cot = ',menu' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &l:cot = ',menu' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &g:cot = ',menu' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &cot = 'menuone,noselect' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &l:cot = 'menuone,noselect' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &g:cot = 'menuone,noselect' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &cot = 'menu,menuone,noinsert,noselect,longest' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &l:cot = 'menu,menuone,noinsert,noselect,longest' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &g:cot = 'menu,menuone,noinsert,noselect,longest' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &cot = 'popup,preview' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &l:cot = 'popup,preview' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &g:cot = 'popup,preview' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &cot = 'MENU' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &l:cot = 'MENU' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &g:cot = 'MENU' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &cot = 'menu menuone' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &l:cot = 'menu menuone' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &g:cot = 'menu menuone' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &cot = 'menuone,' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &l:cot = 'menuone,' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &g:cot = 'menuone,' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &cot = 'noselect,noinsert,fuzzy,nosort,preinsert,nearest' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &l:cot = 'noselect,noinsert,fuzzy,nosort,preinsert,nearest' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &g:cot = 'noselect,noinsert,fuzzy,nosort,preinsert,nearest' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &cot = 'menu,,menuone' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &l:cot = 'menu,,menuone' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &g:cot = 'menu,,menuone' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &cot = 'longest,menu' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &l:cot = 'longest,menu' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
try | let &g:cot = 'longest,menu' | catch | call add(g:r, v:exception) | endtry
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
silent! set cot+=longest
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
set cot=menu,longest
silent! setlocal cot+=longest
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
set cot=menu,longest
silent! setglobal cot+=longest
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
setlocal cot=noinsert
silent! set cot+=longest
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
setlocal cot=noinsert
silent! setglobal cot+=longest
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
silent! set cot+=menu
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
set cot=menu,longest
silent! setlocal cot+=menu
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
set cot=menu,longest
silent! setglobal cot+=menu
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
setlocal cot=noinsert
silent! set cot+=menu
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
setlocal cot=noinsert
silent! setglobal cot+=menu
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
silent! set cot-=menu
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
set cot=menu,longest
silent! setlocal cot-=menu
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
set cot=menu,longest
silent! setglobal cot-=menu
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
setlocal cot=noinsert
silent! set cot-=menu
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
setlocal cot=noinsert
silent! setglobal cot-=menu
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
silent! set cot^=longest
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
set cot=menu,longest
silent! setlocal cot^=longest
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
set cot=menu,longest
silent! setglobal cot^=longest
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
setlocal cot=noinsert
silent! set cot^=longest
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
setlocal cot=noinsert
silent! setglobal cot^=longest
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
silent! set cot&
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
set cot=menu,longest
silent! setlocal cot&
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
set cot=menu,longest
silent! setglobal cot&
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
setlocal cot=noinsert
silent! set cot&
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
setlocal cot=noinsert
silent! setglobal cot&
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
silent! set cot<
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
set cot=menu,longest
silent! setlocal cot<
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
set cot=menu,longest
silent! setglobal cot<
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
setlocal cot=noinsert
silent! set cot<
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
setlocal cot=noinsert
silent! setglobal cot<
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
silent! set cot+=foo
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
set cot=menu,longest
silent! setlocal cot+=foo
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
set cot=menu,longest
silent! setglobal cot+=foo
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
setlocal cot=noinsert
silent! set cot+=foo
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
setlocal cot=noinsert
silent! setglobal cot+=foo
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
silent! set cot-=menu,popup
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
set cot=menu,longest
silent! setlocal cot-=menu,popup
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
set cot=menu,longest
silent! setglobal cot-=menu,popup
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
setlocal cot=noinsert
silent! set cot-=menu,popup
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
setlocal cot=noinsert
silent! setglobal cot-=menu,popup
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
silent! set cot+=menuone,noselect
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
set cot=menu,longest
silent! setlocal cot+=menuone,noselect
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
set cot=menu,longest
silent! setglobal cot+=menuone,noselect
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
setlocal cot=noinsert
silent! set cot+=menuone,noselect
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
setlocal cot=noinsert
silent! setglobal cot+=menuone,noselect
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
silent! set cot=menu
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
set cot=menu,longest
silent! setlocal cot=menu
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
set cot=menu,longest
silent! setglobal cot=menu
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
setlocal cot=noinsert
silent! set cot=menu
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
setlocal cot=noinsert
silent! setglobal cot=menu
echo &cot &l:cot &g:cot string(g:r)
"---
let g:r = []
set cot=menu,longest
enew
echo &cot &l:cot &g:cot
setlocal cot=noselect
bprevious
echo &cot &l:cot
bnext
echo &cot &l:cot &g:cot
set cot=popup
echo &cot &l:cot &g:cot
bprevious
echo &cot &l:cot &g:cot
"---
let g:r = []
setlocal cot=noselect
echo &cot &l:cot &g:cot
setlocal cot<
echo &cot &l:cot &g:cot
"---
set cot?
setlocal cot?
setglobal cot?
setlocal cot=noinsert
set cot?
setlocal cot?
setglobal cot?
echo getbufvar('%','&cot') getbufvar('%','&')['completeopt']
"---
let g:r = []

echo &inf &l:inf &g:inf
enew
echo &inf &l:inf &g:inf
bprevious
echo &inf
"---
let g:r = []
set inf
echo &inf &l:inf &g:inf
enew
echo &inf &l:inf &g:inf
bprevious
echo &inf
"---
let g:r = []
setlocal inf
echo &inf &l:inf &g:inf
enew
echo &inf &l:inf &g:inf
bprevious
echo &inf
"---
let g:r = []
setglobal inf
echo &inf &l:inf &g:inf
enew
echo &inf &l:inf &g:inf
bprevious
echo &inf
"---
let g:r = []
set noinf
echo &inf &l:inf &g:inf
enew
echo &inf &l:inf &g:inf
bprevious
echo &inf
"---
let g:r = []
set inf!
echo &inf &l:inf &g:inf
enew
echo &inf &l:inf &g:inf
bprevious
echo &inf
"---
let g:r = []
set invinf
echo &inf &l:inf &g:inf
enew
echo &inf &l:inf &g:inf
bprevious
echo &inf
"---
let g:r = []
set inf&
echo &inf &l:inf &g:inf
enew
echo &inf &l:inf &g:inf
bprevious
echo &inf
"---
let g:r = []
setlocal inf&
echo &inf &l:inf &g:inf
enew
echo &inf &l:inf &g:inf
bprevious
echo &inf
"---
let g:r = []
set inf?
echo &inf &l:inf &g:inf
enew
echo &inf &l:inf &g:inf
bprevious
echo &inf
"---
set inf
setlocal noinf
echo &inf &l:inf &g:inf
set inf?
setlocal inf?
setglobal inf?
set noinf?
"---
let &inf = 1
echo &inf &g:inf
let &l:inf = 0
echo &inf &g:inf
call setbufvar('%', '&inf', 1)
echo &inf &g:inf
echo getbufvar('%','&inf') getbufvar('%','&')['infercase']
"---
let &inf = 'x'
echo &inf
"---
set cpt=.,w
set cot=menu
set inf
let g:f = tempname()
execute 'mkview' g:f
let g:l = readfile(g:f)
call delete(g:f)
echo filter(copy(g:l), 'v:val =~# "complete\\|infercase"')
"---
setlocal cot=noinsert cpt=w inf
let g:f = tempname()
execute 'mkview' g:f
let g:l = readfile(g:f)
call delete(g:f)
echo filter(copy(g:l), 'v:val =~# "complete\\|infercase"')
