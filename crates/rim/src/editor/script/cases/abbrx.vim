mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("iab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("iab\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("iab\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("iab\<CR>x\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("iab\<Tab>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("iab(\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("iab,\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("iab.\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("iab-\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("iab)\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("iaab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("ixab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("iab ab\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("iab ab ab\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("i(ab)\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("ia ab\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("iab.ab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("iab\<C-]>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("iab\<C-]> \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("iab\<C-V> \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("iab\<BS>b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("iab\<Left>\<Right> \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("iab\<C-O>l\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("iab\<C-W>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("i\<C-V>ab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("ia\<C-V>b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("ia-b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("i-b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("ix-b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("ix -b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("i-b\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("ia- \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("ia-\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("ia-\<CR>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("ia-\<Tab>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("ia-)\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("ia-\<C-]>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("ia-.\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("ia-x\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("ix. \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("ix.\<CR>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("i;; \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("i;;\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("iq;;\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("ié \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("iéa \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("i1 \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("i1a \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("itt \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("it \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("itte \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("iab\<Esc>ab\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("iab\<Esc>iab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("icd ab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("iab cd \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("iab\<Right> \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("iab\<Space>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | iabbrev -b DASH| catch | echo v:exception | endtry
try | iabbrev a- ADASH| catch | echo v:exception | endtry
try | iabbrev x. XDOT| catch | echo v:exception | endtry
try | iabbrev ;; SEMI| catch | echo v:exception | endtry
try | iabbrev tt xx| catch | echo v:exception | endtry
try | call feedkeys("iab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | iabbrev -b DASH| catch | echo v:exception | endtry
try | iabbrev a- ADASH| catch | echo v:exception | endtry
try | iabbrev x. XDOT| catch | echo v:exception | endtry
try | iabbrev ;; SEMI| catch | echo v:exception | endtry
try | iabbrev tt xx| catch | echo v:exception | endtry
try | call feedkeys("iab\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | iabbrev -b DASH| catch | echo v:exception | endtry
try | iabbrev a- ADASH| catch | echo v:exception | endtry
try | iabbrev x. XDOT| catch | echo v:exception | endtry
try | iabbrev ;; SEMI| catch | echo v:exception | endtry
try | iabbrev tt xx| catch | echo v:exception | endtry
try | call feedkeys("i-b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | iabbrev -b DASH| catch | echo v:exception | endtry
try | iabbrev a- ADASH| catch | echo v:exception | endtry
try | iabbrev x. XDOT| catch | echo v:exception | endtry
try | iabbrev ;; SEMI| catch | echo v:exception | endtry
try | iabbrev tt xx| catch | echo v:exception | endtry
try | call feedkeys("ia- \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | iabbrev -b DASH| catch | echo v:exception | endtry
try | iabbrev a- ADASH| catch | echo v:exception | endtry
try | iabbrev x. XDOT| catch | echo v:exception | endtry
try | iabbrev ;; SEMI| catch | echo v:exception | endtry
try | iabbrev tt xx| catch | echo v:exception | endtry
try | call feedkeys("ix. \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | iabbrev -b DASH| catch | echo v:exception | endtry
try | iabbrev a- ADASH| catch | echo v:exception | endtry
try | iabbrev x. XDOT| catch | echo v:exception | endtry
try | iabbrev ;; SEMI| catch | echo v:exception | endtry
try | iabbrev tt xx| catch | echo v:exception | endtry
try | call feedkeys("i;;\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | iabbrev -b DASH| catch | echo v:exception | endtry
try | iabbrev a- ADASH| catch | echo v:exception | endtry
try | iabbrev x. XDOT| catch | echo v:exception | endtry
try | iabbrev ;; SEMI| catch | echo v:exception | endtry
try | iabbrev tt xx| catch | echo v:exception | endtry
try | call feedkeys("itt \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | inoreabbrev ba ab| catch | echo v:exception | endtry
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("iab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | inoreabbrev ba ab| catch | echo v:exception | endtry
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("iab\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | inoreabbrev ba ab| catch | echo v:exception | endtry
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("i-b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | inoreabbrev ba ab| catch | echo v:exception | endtry
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("ia- \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | inoreabbrev ba ab| catch | echo v:exception | endtry
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("ix. \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | inoreabbrev ba ab| catch | echo v:exception | endtry
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("i;;\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | inoreabbrev ba ab| catch | echo v:exception | endtry
try | iabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys("itt \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab ba| catch | echo v:exception | endtry
try | iabbrev ba ab| catch | echo v:exception | endtry
try | call feedkeys("iab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab ba| catch | echo v:exception | endtry
try | iabbrev ba ab| catch | echo v:exception | endtry
try | call feedkeys("iab\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab ba| catch | echo v:exception | endtry
try | iabbrev ba ab| catch | echo v:exception | endtry
try | call feedkeys("i-b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab ba| catch | echo v:exception | endtry
try | iabbrev ba ab| catch | echo v:exception | endtry
try | call feedkeys("ia- \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab ba| catch | echo v:exception | endtry
try | iabbrev ba ab| catch | echo v:exception | endtry
try | call feedkeys("ix. \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab ba| catch | echo v:exception | endtry
try | iabbrev ba ab| catch | echo v:exception | endtry
try | call feedkeys("i;;\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab ba| catch | echo v:exception | endtry
try | iabbrev ba ab| catch | echo v:exception | endtry
try | call feedkeys("itt \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("iab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("iab\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("iab\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("iab\<CR>x\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("iab\<Tab>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("iab(\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("iab,\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("iab.\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("iab-\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("iab)\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("iaab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("ixab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("iab ab\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("iab ab ab\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("i(ab)\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("ia ab\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("iab.ab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("iab\<C-]>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("iab\<C-]> \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("iab\<C-V> \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("iab\<BS>b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("iab\<Left>\<Right> \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("iab\<C-O>l\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("iab\<C-W>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("i\<C-V>ab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("ia\<C-V>b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("ia-b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("i-b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("ix-b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("ix -b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("i-b\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("ia- \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("ia-\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("ia-\<CR>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("ia-\<Tab>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("ia-)\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("ia-\<C-]>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("ia-.\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("ia-x\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("ix. \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("ix.\<CR>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("i;; \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("i;;\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("iq;;\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("ié \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("iéa \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("i1 \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("i1a \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("itt \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("it \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("itte \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("iab\<Esc>ab\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("iab\<Esc>iab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("icd ab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("iab cd \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("iab\<Right> \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys("iab\<Space>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("iab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("iab\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("iab\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("iab\<CR>x\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("iab\<Tab>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("iab(\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("iab,\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("iab.\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("iab-\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("iab)\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("iaab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("ixab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("iab ab\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("iab ab ab\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("i(ab)\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("ia ab\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("iab.ab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("iab\<C-]>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("iab\<C-]> \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("iab\<C-V> \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("iab\<BS>b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("iab\<Left>\<Right> \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("iab\<C-O>l\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("iab\<C-W>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("i\<C-V>ab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("ia\<C-V>b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("ia-b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("i-b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("ix-b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("ix -b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("i-b\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("ia- \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("ia-\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("ia-\<CR>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("ia-\<Tab>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("ia-)\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("ia-\<C-]>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("ia-.\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("ia-x\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("ix. \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("ix.\<CR>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("i;; \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("i;;\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("iq;;\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("ié \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("iéa \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("i1 \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("i1a \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("itt \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("it \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("itte \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("iab\<Esc>ab\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("iab\<Esc>iab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("icd ab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("iab cd \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("iab\<Right> \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <expr> ab v:char == ' ' ? 'S' : 'N'| catch | echo v:exception | endtry
try | call feedkeys("iab\<Space>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("iab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("iab\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("iab\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("iab\<CR>x\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("iab\<Tab>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("iab(\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("iab,\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("iab.\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("iab-\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("iab)\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("iaab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("ixab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("iab ab\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("iab ab ab\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("i(ab)\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("ia ab\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("iab.ab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("iab\<C-]>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("iab\<C-]> \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("iab\<C-V> \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("iab\<BS>b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("iab\<Left>\<Right> \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("iab\<C-O>l\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("iab\<C-W>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("i\<C-V>ab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("ia\<C-V>b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("ia-b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("i-b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("ix-b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("ix -b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("i-b\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("ia- \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("ia-\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("ia-\<CR>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("ia-\<Tab>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("ia-)\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("ia-\<C-]>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("ia-.\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("ia-x\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("ix. \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("ix.\<CR>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("i;; \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("i;;\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("iq;;\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("ié \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("iéa \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("i1 \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("i1a \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("itt \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("it \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("itte \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("iab\<Esc>ab\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("iab\<Esc>iab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("icd ab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("iab cd \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("iab\<Right> \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xyz<Left>| catch | echo v:exception | endtry
try | call feedkeys("iab\<Space>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("iab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("iab\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("iab\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("iab\<CR>x\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("iab\<Tab>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("iab(\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("iab,\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("iab.\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("iab-\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("iab)\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("iaab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("ixab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("iab ab\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("iab ab ab\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("i(ab)\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("ia ab\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("iab.ab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("iab\<C-]>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("iab\<C-]> \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("iab\<C-V> \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("iab\<BS>b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("iab\<Left>\<Right> \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("iab\<C-O>l\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("iab\<C-W>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("i\<C-V>ab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("ia\<C-V>b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("ia-b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("i-b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("ix-b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("ix -b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("i-b\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("ia- \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("ia-\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("ia-\<CR>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("ia-\<Tab>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("ia-)\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("ia-\<C-]>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("ia-.\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("ia-x\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("ix. \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("ix.\<CR>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("i;; \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("i;;\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("iq;;\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("ié \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("iéa \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("i1 \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("i1a \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("itt \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("it \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("itte \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("iab\<Esc>ab\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("iab\<Esc>iab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("icd ab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("iab cd \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("iab\<Right> \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab <C-V>a| catch | echo v:exception | endtry
try | call feedkeys("iab\<Space>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("iab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("iab\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("iab\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("iab\<CR>x\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("iab\<Tab>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("iab(\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("iab,\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("iab.\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("iab-\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("iab)\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("iaab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("ixab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("iab ab\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("iab ab ab\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("i(ab)\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("ia ab\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("iab.ab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("iab\<C-]>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("iab\<C-]> \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("iab\<C-V> \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("iab\<BS>b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("iab\<Left>\<Right> \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("iab\<C-O>l\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("iab\<C-W>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("i\<C-V>ab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("ia\<C-V>b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("ia-b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("i-b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("ix-b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("ix -b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("i-b\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("ia- \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("ia-\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("ia-\<CR>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("ia-\<Tab>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("ia-)\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("ia-\<C-]>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("ia-.\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("ia-x\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("ix. \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("ix.\<CR>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("i;; \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("i;;\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("iq;;\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("ié \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("iéa \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("i1 \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("i1a \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("itt \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("it \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("itte \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("iab\<Esc>ab\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("iab\<Esc>iab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("icd ab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("iab cd \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("iab\<Right> \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abab| catch | echo v:exception | endtry
try | call feedkeys("iab\<Space>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abc| catch | echo v:exception | endtry
try | iabbrev abc zzz| catch | echo v:exception | endtry
try | call feedkeys("iab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abc| catch | echo v:exception | endtry
try | iabbrev abc zzz| catch | echo v:exception | endtry
try | call feedkeys("iab\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abc| catch | echo v:exception | endtry
try | iabbrev abc zzz| catch | echo v:exception | endtry
try | call feedkeys("i-b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abc| catch | echo v:exception | endtry
try | iabbrev abc zzz| catch | echo v:exception | endtry
try | call feedkeys("ia- \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abc| catch | echo v:exception | endtry
try | iabbrev abc zzz| catch | echo v:exception | endtry
try | call feedkeys("ix. \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abc| catch | echo v:exception | endtry
try | iabbrev abc zzz| catch | echo v:exception | endtry
try | call feedkeys("i;;\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab abc| catch | echo v:exception | endtry
try | iabbrev abc zzz| catch | echo v:exception | endtry
try | call feedkeys("itt \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | call feedkeys("iab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | call feedkeys("iab\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | call feedkeys("i-b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | call feedkeys("ia- \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | call feedkeys("ix. \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | call feedkeys("i;;\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | call feedkeys("itt \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | inoreabbrev ab X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | call feedkeys("iab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | inoreabbrev ab X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | call feedkeys("iab\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | inoreabbrev ab X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | call feedkeys("i-b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | inoreabbrev ab X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | call feedkeys("ia- \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | inoreabbrev ab X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | call feedkeys("ix. \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | inoreabbrev ab X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | call feedkeys("i;;\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | inoreabbrev ab X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | call feedkeys("itt \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <buffer> ab LOCAL| catch | echo v:exception | endtry
try | iabbrev ab GLOBAL| catch | echo v:exception | endtry
try | call feedkeys("iab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <buffer> ab LOCAL| catch | echo v:exception | endtry
try | iabbrev ab GLOBAL| catch | echo v:exception | endtry
try | call feedkeys("iab\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <buffer> ab LOCAL| catch | echo v:exception | endtry
try | iabbrev ab GLOBAL| catch | echo v:exception | endtry
try | call feedkeys("i-b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <buffer> ab LOCAL| catch | echo v:exception | endtry
try | iabbrev ab GLOBAL| catch | echo v:exception | endtry
try | call feedkeys("ia- \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <buffer> ab LOCAL| catch | echo v:exception | endtry
try | iabbrev ab GLOBAL| catch | echo v:exception | endtry
try | call feedkeys("ix. \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <buffer> ab LOCAL| catch | echo v:exception | endtry
try | iabbrev ab GLOBAL| catch | echo v:exception | endtry
try | call feedkeys("i;;\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev <buffer> ab LOCAL| catch | echo v:exception | endtry
try | iabbrev ab GLOBAL| catch | echo v:exception | endtry
try | call feedkeys("itt \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("iab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("iab\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("iab\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("iab\<CR>x\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("iab\<Tab>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("iab(\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("iab,\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("iab.\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("iab-\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("iab)\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("iaab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("ixab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("iab ab\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("iab ab ab\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("i(ab)\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("ia ab\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("iab.ab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("iab\<C-]>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("iab\<C-]> \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("iab\<C-V> \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("iab\<BS>b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("iab\<Left>\<Right> \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("iab\<C-O>l\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("iab\<C-W>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("i\<C-V>ab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("ia\<C-V>b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("ia-b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("i-b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("ix-b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("ix -b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("i-b\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("ia- \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("ia-\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("ia-\<CR>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("ia-\<Tab>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("ia-)\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("ia-\<C-]>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("ia-.\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("ia-x\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("ix. \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("ix.\<CR>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("i;; \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("i;;\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("iq;;\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("ié \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("iéa \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("i1 \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("i1a \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("itt \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("it \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("itte \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("iab\<Esc>ab\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("iab\<Esc>iab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("icd ab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("iab cd \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("iab\<Right> \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab BOTH| catch | echo v:exception | endtry
try | call feedkeys("iab\<Space>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("iab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("iab\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("iab\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("iab\<CR>x\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("iab\<Tab>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("iab(\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("iab,\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("iab.\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("iab-\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("iab)\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("iaab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("ixab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("iab ab\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("iab ab ab\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("i(ab)\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("ia ab\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("iab.ab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("iab\<C-]>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("iab\<C-]> \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("iab\<C-V> \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("iab\<BS>b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("iab\<Left>\<Right> \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("iab\<C-O>l\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("iab\<C-W>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("i\<C-V>ab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("ia\<C-V>b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("ia-b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("i-b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("ix-b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("ix -b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("i-b\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("ia- \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("ia-\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("ia-\<CR>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("ia-\<Tab>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("ia-)\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("ia-\<C-]>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("ia-.\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("ia-x\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("ix. \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("ix.\<CR>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("i;; \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("i;;\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("iq;;\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("ié \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("iéa \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("i1 \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("i1a \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("itt \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("it \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("itte \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("iab\<Esc>ab\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("iab\<Esc>iab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("icd ab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("iab cd \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("iab\<Right> \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab CMD| catch | echo v:exception | endtry
try | call feedkeys("iab\<Space>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("iab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("iab\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("iab\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("iab\<CR>x\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("iab\<Tab>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("iab(\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("iab,\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("iab.\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("iab-\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("iab)\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("iaab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("ixab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("iab ab\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("iab ab ab\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("i(ab)\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("ia ab\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("iab.ab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("iab\<C-]>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("iab\<C-]> \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("iab\<C-V> \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("iab\<BS>b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("iab\<Left>\<Right> \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("iab\<C-O>l\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("iab\<C-W>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("i\<C-V>ab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("ia\<C-V>b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("ia-b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("i-b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("ix-b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("ix -b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("i-b\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("ia- \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("ia-\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("ia-\<CR>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("ia-\<Tab>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("ia-)\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("ia-\<C-]>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("ia-.\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("ia-x\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("ix. \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("ix.\<CR>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("i;; \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("i;;\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("iq;;\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("ié \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("iéa \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("i1 \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("i1a \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("itt \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("it \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("itte \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("iab\<Esc>ab\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("iab\<Esc>iab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("icd ab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("iab cd \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("iab\<Right> \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab xx<Esc>| catch | echo v:exception | endtry
try | call feedkeys("iab\<Space>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("iab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("iab\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("iab\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("iab\<CR>x\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("iab\<Tab>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("iab(\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("iab,\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("iab.\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("iab-\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("iab)\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("iaab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("ixab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("iab ab\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("iab ab ab\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("i(ab)\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("ia ab\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("iab.ab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("iab\<C-]>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("iab\<C-]> \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("iab\<C-V> \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("iab\<BS>b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("iab\<Left>\<Right> \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("iab\<C-O>l\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("iab\<C-W>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("i\<C-V>ab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("ia\<C-V>b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("ia-b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("i-b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("ix-b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("ix -b \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("i-b\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("ia- \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("ia-\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("ia-\<CR>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("ia-\<Tab>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("ia-)\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("ia-\<C-]>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("ia-.\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("ia-x\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("ix. \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("ix.\<CR>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("i;; \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("i;;\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("iq;;\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("ié \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("iéa \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("i1 \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("i1a \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("itt \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("it \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("itte \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("iab\<Esc>ab\<Esc>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("iab\<Esc>iab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("icd ab \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("iab cd \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("iab\<Right> \<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | iabbrev ab foo bar| catch | echo v:exception | endtry
try | call feedkeys("iab\<Space>\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys(":let g:z = 'ab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys(":let g:z = 'ab '\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys(":let g:z = 'ab'.'ab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys(":let g:z = 'x-b'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys(":let g:z = ab\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys(":let g:z = 1 "ab\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys(":s/ab/X/e\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys(":let g:z = 'a'\<C-]>ab\<C-]>x\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys(":let g:z = 'xx.'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys(":let g:z = 'ab'\<Esc>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys(":let g:z=1|let g:y=ab \<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab XYZ| catch | echo v:exception | endtry
try | call feedkeys(":q\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab XYZ| catch | echo v:exception | endtry
try | cabbrev -b DASH| catch | echo v:exception | endtry
try | cabbrev x. XDOT| catch | echo v:exception | endtry
try | call feedkeys(":let g:z = 'ab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab XYZ| catch | echo v:exception | endtry
try | cabbrev -b DASH| catch | echo v:exception | endtry
try | cabbrev x. XDOT| catch | echo v:exception | endtry
try | call feedkeys(":let g:z = 'ab '\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab XYZ| catch | echo v:exception | endtry
try | cabbrev -b DASH| catch | echo v:exception | endtry
try | cabbrev x. XDOT| catch | echo v:exception | endtry
try | call feedkeys(":let g:z = 'ab'.'ab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab XYZ| catch | echo v:exception | endtry
try | cabbrev -b DASH| catch | echo v:exception | endtry
try | cabbrev x. XDOT| catch | echo v:exception | endtry
try | call feedkeys(":let g:z = 'x-b'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab XYZ| catch | echo v:exception | endtry
try | cabbrev -b DASH| catch | echo v:exception | endtry
try | cabbrev x. XDOT| catch | echo v:exception | endtry
try | call feedkeys(":let g:z = ab\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab XYZ| catch | echo v:exception | endtry
try | cabbrev -b DASH| catch | echo v:exception | endtry
try | cabbrev x. XDOT| catch | echo v:exception | endtry
try | call feedkeys(":let g:z = 1 "ab\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab XYZ| catch | echo v:exception | endtry
try | cabbrev -b DASH| catch | echo v:exception | endtry
try | cabbrev x. XDOT| catch | echo v:exception | endtry
try | call feedkeys(":s/ab/X/e\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab XYZ| catch | echo v:exception | endtry
try | cabbrev -b DASH| catch | echo v:exception | endtry
try | cabbrev x. XDOT| catch | echo v:exception | endtry
try | call feedkeys(":let g:z = 'a'\<C-]>ab\<C-]>x\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab XYZ| catch | echo v:exception | endtry
try | cabbrev -b DASH| catch | echo v:exception | endtry
try | cabbrev x. XDOT| catch | echo v:exception | endtry
try | call feedkeys(":let g:z = 'xx.'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab XYZ| catch | echo v:exception | endtry
try | cabbrev -b DASH| catch | echo v:exception | endtry
try | cabbrev x. XDOT| catch | echo v:exception | endtry
try | call feedkeys(":let g:z = 'ab'\<Esc>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab XYZ| catch | echo v:exception | endtry
try | cabbrev -b DASH| catch | echo v:exception | endtry
try | cabbrev x. XDOT| catch | echo v:exception | endtry
try | call feedkeys(":let g:z=1|let g:y=ab \<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev ab XYZ| catch | echo v:exception | endtry
try | cabbrev -b DASH| catch | echo v:exception | endtry
try | cabbrev x. XDOT| catch | echo v:exception | endtry
try | call feedkeys(":q\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev q QQ| catch | echo v:exception | endtry
try | call feedkeys(":let g:z = 'ab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev q QQ| catch | echo v:exception | endtry
try | call feedkeys(":let g:z = 'ab '\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev q QQ| catch | echo v:exception | endtry
try | call feedkeys(":let g:z = 'ab'.'ab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev q QQ| catch | echo v:exception | endtry
try | call feedkeys(":let g:z = 'x-b'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev q QQ| catch | echo v:exception | endtry
try | call feedkeys(":let g:z = ab\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev q QQ| catch | echo v:exception | endtry
try | call feedkeys(":let g:z = 1 "ab\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev q QQ| catch | echo v:exception | endtry
try | call feedkeys(":s/ab/X/e\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev q QQ| catch | echo v:exception | endtry
try | call feedkeys(":let g:z = 'a'\<C-]>ab\<C-]>x\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev q QQ| catch | echo v:exception | endtry
try | call feedkeys(":let g:z = 'xx.'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev q QQ| catch | echo v:exception | endtry
try | call feedkeys(":let g:z = 'ab'\<Esc>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev q QQ| catch | echo v:exception | endtry
try | call feedkeys(":let g:z=1|let g:y=ab \<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev q QQ| catch | echo v:exception | endtry
try | call feedkeys(":q\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab XYZ| catch | echo v:exception | endtry
try | call feedkeys(":let g:z = 'ab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab XYZ| catch | echo v:exception | endtry
try | call feedkeys(":let g:z = 'ab '\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab XYZ| catch | echo v:exception | endtry
try | call feedkeys(":let g:z = 'ab'.'ab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab XYZ| catch | echo v:exception | endtry
try | call feedkeys(":let g:z = 'x-b'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab XYZ| catch | echo v:exception | endtry
try | call feedkeys(":let g:z = ab\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab XYZ| catch | echo v:exception | endtry
try | call feedkeys(":let g:z = 1 "ab\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab XYZ| catch | echo v:exception | endtry
try | call feedkeys(":s/ab/X/e\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab XYZ| catch | echo v:exception | endtry
try | call feedkeys(":let g:z = 'a'\<C-]>ab\<C-]>x\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab XYZ| catch | echo v:exception | endtry
try | call feedkeys(":let g:z = 'xx.'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab XYZ| catch | echo v:exception | endtry
try | call feedkeys(":let g:z = 'ab'\<Esc>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab XYZ| catch | echo v:exception | endtry
try | call feedkeys(":let g:z=1|let g:y=ab \<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | abbreviate ab XYZ| catch | echo v:exception | endtry
try | call feedkeys(":q\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cnoreabbrev ab XYZ| catch | echo v:exception | endtry
try | cmap X Y| catch | echo v:exception | endtry
try | call feedkeys(":let g:z = 'ab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cnoreabbrev ab XYZ| catch | echo v:exception | endtry
try | cmap X Y| catch | echo v:exception | endtry
try | call feedkeys(":let g:z = 'ab '\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cnoreabbrev ab XYZ| catch | echo v:exception | endtry
try | cmap X Y| catch | echo v:exception | endtry
try | call feedkeys(":let g:z = 'ab'.'ab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cnoreabbrev ab XYZ| catch | echo v:exception | endtry
try | cmap X Y| catch | echo v:exception | endtry
try | call feedkeys(":let g:z = 'x-b'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cnoreabbrev ab XYZ| catch | echo v:exception | endtry
try | cmap X Y| catch | echo v:exception | endtry
try | call feedkeys(":let g:z = ab\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cnoreabbrev ab XYZ| catch | echo v:exception | endtry
try | cmap X Y| catch | echo v:exception | endtry
try | call feedkeys(":let g:z = 1 "ab\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cnoreabbrev ab XYZ| catch | echo v:exception | endtry
try | cmap X Y| catch | echo v:exception | endtry
try | call feedkeys(":s/ab/X/e\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cnoreabbrev ab XYZ| catch | echo v:exception | endtry
try | cmap X Y| catch | echo v:exception | endtry
try | call feedkeys(":let g:z = 'a'\<C-]>ab\<C-]>x\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cnoreabbrev ab XYZ| catch | echo v:exception | endtry
try | cmap X Y| catch | echo v:exception | endtry
try | call feedkeys(":let g:z = 'xx.'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cnoreabbrev ab XYZ| catch | echo v:exception | endtry
try | cmap X Y| catch | echo v:exception | endtry
try | call feedkeys(":let g:z = 'ab'\<Esc>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cnoreabbrev ab XYZ| catch | echo v:exception | endtry
try | cmap X Y| catch | echo v:exception | endtry
try | call feedkeys(":let g:z=1|let g:y=ab \<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cnoreabbrev ab XYZ| catch | echo v:exception | endtry
try | cmap X Y| catch | echo v:exception | endtry
try | call feedkeys(":q\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys(":let g:z = 'ab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys(":let g:z = 'ab '\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys(":let g:z = 'ab'.'ab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys(":let g:z = 'x-b'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys(":let g:z = ab\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys(":let g:z = 1 "ab\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys(":s/ab/X/e\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys(":let g:z = 'a'\<C-]>ab\<C-]>x\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys(":let g:z = 'xx.'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys(":let g:z = 'ab'\<Esc>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys(":let g:z=1|let g:y=ab \<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'y', 'none')
echo getline(1,'$') mode() v:errmsg
"---
mapclear | mapclear!
abclear | iabclear | cabclear
call setline(1, [''])
normal gg
try | cabbrev <expr> ab 'E'.'X'| catch | echo v:exception | endtry
try | call feedkeys(":q\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') mode() v:errmsg
iabbrev ab xyz
echo json_encode(execute('iabbrev'))
"---
iabbrev ab xyz
iabbrev cd q
echo json_encode(execute('iabbrev'))
"---
iabbrev ab xyz
imap a b
echo json_encode([execute('imap a'), execute('iabbrev ab'), execute('abbreviate'), execute('cabbrev')])
"---
echo json_encode([execute('iabbrev zz'), execute('imap zz'), execute('iabbrev'), execute('cabbrev')])
"---
iabbrev ab xyz
echo json_encode([execute('silent iabbrev'), execute(['iabbrev', 'imap a'])])
"---
cabbrev ab xyz
abbreviate cd q
echo json_encode([execute('abbreviate'), execute('cabbrev'), execute('iabbrev')])
"---
try | execute "echo 'foo " | catch | echo json_encode(v:exception) | endtry
"---
try | execute "echo 'foo  " | catch | echo json_encode(v:exception) | endtry
"---
try | execute "let x = 'foo " | catch | echo json_encode(v:exception) | endtry
"---
call feedkeys(":echo 'foo \<CR>", 'xt')
"---
call feedkeys(":echo 'foo  \<CR>", 'xt')
"---
call feedkeys(":let x = \"foo \<CR>", 'xt')
"---
echo 'foo 
"---
echo "foo 
"---
echo 'foo \ 
"---
echo json_encode(execute("echo 'foo "))
