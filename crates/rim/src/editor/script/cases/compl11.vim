set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C shm+=c
set cpt=kdd/more.dic
set dict=dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-K>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set cpt=b,u
set dict=dd/words.txt
badd dd/f2.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C
set cpt=.,w
set dict=dd/*.dic,dd/nosuch
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C shm+=c
set cpt=k,.
set dict=dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-N>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set cpt=.,s,k
set dict=dd/*.dic,dd/nosuch
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-K>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=Ct
set cpt=b,u
set dict=dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C shm+=c
set dict=dd/words.txt
badd dd/f2.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-P>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C
set cpt=k,.
set dict=dd/*.dic,dd/nosuch
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=Ct
set cpt=b,u
set dict=dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-K>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set tsr=dd/thes.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set cpt=k,.
set dict=dd/*.dic,dd/nosuch
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C shm+=c
set dict=dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-P>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C
set cpt=.,w
set dict=dd/words.txt
badd dd/f2.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C nosmd
set dict=dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-P>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C shm+=c
set cpt=.,w
set dict=dd/words.txt,dd/more.dic
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-K>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C shm+=c
set cpt=u
badd dd/f1.txt
badd dd/f2.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C
set cpt=.,w
call setline(1, ['alpha alps'])
new
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-K>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=Ct
set tsr=dd/thes.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-T>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=Ct
set dict=dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C shm+=c
set cpt=.,s,k
set dict=dd/words.txt
badd dd/f2.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C nosmd
set cpt=u
set hidden
edit dd/f1.txt
enew
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-K>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C shm+=c
set cpt=kdd/more.dic
call setline(1, ['alpha alps'])
new
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=Ct
set cpt=k,.
set hidden
edit dd/f1.txt
enew
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C
set cpt=b,u
call setline(1, ['alpha alps'])
new
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-N>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C shm+=c
set cpt=k,.
call setline(1, ['alpha alps'])
new
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-P>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C
set cpt=b,u
call setline(1, ['alpha alps'])
new
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C
set dict=dd/*.dic,dd/nosuch
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=Ct
set cpt=.,s,k
set hidden
edit dd/f1.txt
enew
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=Ct
set cpt=k,.
badd dd/f1.txt
badd dd/f2.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-N>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C
set cpt=kdd/more.dic
set dict=dd/words.txt
badd dd/f2.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C
set cpt=kdd/more.dic
set dict=dd/words.txt
badd dd/f2.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-N>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C nosmd
set cpt=k,.
set tsr=dd/thes.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-K>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set cpt=b,u
call setline(1, ['alpha alps'])
new
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set tsr=dd/thes.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-P>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=Ct
set cpt=b,u
set dict=dd/words.txt
badd dd/f2.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-K>\<C-N>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=Ct
set cpt=.,w
call setline(1, ['alpha alps'])
new
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
badd dd/f1.txt
call setline(1, ['albert'])
new
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C
set cpt=u
set dict=dd/words.txt
badd dd/f2.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-P>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=Ct
set cpt=.,s,k
set dict=dd/words.txt,dd/more.dic
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-N>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C
badd dd/f1.txt
call setline(1, ['albert'])
new
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
badd dd/f1.txt
call setline(1, ['albert'])
new
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C nosmd
set cpt=k,.
set hidden
edit dd/f1.txt
enew
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-P>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=Ct
set cpt=u
set dict=dd/words.txt
badd dd/f2.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-K>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
call setline(1, ['alpha alps'])
new
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C
set cpt=b,u
set dict=dd/*.dic,dd/nosuch
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-P>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C shm+=c
set cpt=.,s,k
badd dd/f1.txt
call setline(1, ['albert'])
new
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-K>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set cpt=kdd/more.dic
set dict=dd/*.dic,dd/nosuch
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C nosmd
set cpt=kdd/more.dic
set dict=dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C shm+=c
set cpt=kdd/more.dic
set dict=dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-P>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set cpt=u
set hidden
edit dd/f1.txt
enew
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-K>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=Ct
set cpt=u
badd dd/f1.txt
badd dd/f2.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-P>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=Ct
set cpt=k,.
set tsr=dd/thes.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-K>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set cpt=kdd/more.dic
badd dd/f1.txt
call setline(1, ['albert'])
new
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-T>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C nosmd
set cpt=b,u
set dict=dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-N>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C
set cpt=kdd/more.dic
badd dd/f1.txt
badd dd/f2.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-T>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C
set cpt=.,s,k
set hidden
edit dd/f1.txt
enew
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-N>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C nosmd
set dict=dd/words.txt
badd dd/f2.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-T>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C
set dict=dd/*.dic,dd/nosuch
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-T>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
call setline(1, ['alpha alps'])
new
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C
set cpt=u
set hidden
edit dd/f1.txt
enew
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C
set cpt=.,w
call setline(1, ['alpha alps'])
new
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-P>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C nosmd
set cpt=u
set dict=dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-P>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C
set cpt=.,w
set dict=dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-N>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C nosmd
set cpt=kdd/more.dic
badd dd/f1.txt
call setline(1, ['albert'])
new
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-K>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C
set cpt=b,u
call setline(1, ['alpha alps'])
new
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C
set cpt=k,.
call setline(1, ['alpha alps'])
new
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-N>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C nosmd
set cpt=b,u
call setline(1, ['alpha alps'])
new
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-K>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C shm+=c
set cpt=k,.
call setline(1, ['alpha alps'])
new
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C
set hidden
edit dd/f1.txt
enew
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C nosmd
set cpt=kdd/more.dic
set dict=dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C shm+=c
set cpt=kdd/more.dic
set tsr=dd/thes.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-N>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=Ct
badd dd/f1.txt
badd dd/f2.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-T>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set cpt=k,.
set dict=dd/words.txt
badd dd/f2.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-T>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C
badd dd/f1.txt
badd dd/f2.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-T>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=Ct
set dict=dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-K>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C shm+=c
set cpt=b,u
set hidden
edit dd/f1.txt
enew
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C shm+=c
badd dd/f1.txt
call setline(1, ['albert'])
new
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-T>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C nosmd
badd dd/f1.txt
call setline(1, ['albert'])
new
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-P>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C nosmd
set cpt=u
call setline(1, ['alpha alps'])
new
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-N>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C
set cpt=kdd/more.dic
set tsr=dd/thes.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C
set dict=dd/words.txt
badd dd/f2.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-K>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=Ct
set cpt=.,w
set tsr=dd/thes.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-K>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C
set cpt=.,s,k
call setline(1, ['alpha alps'])
new
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C
set dict=dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-T>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C
set dict=dd/words.txt
badd dd/f2.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=Ct
set cpt=kdd/more.dic
call setline(1, ['alpha alps'])
new
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C shm+=c
set dict=dd/words.txt
badd dd/f2.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-K>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set cpt=k,.
set dict=dd/*.dic,dd/nosuch
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-P>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C shm+=c
set tsr=dd/thes.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-T>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C nosmd
set cpt=.,s,k
set dict=dd/words.txt
badd dd/f2.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-T>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set cpt=.,s,k
set hidden
edit dd/f1.txt
enew
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-P>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C nosmd
set cpt=k,.
badd dd/f1.txt
call setline(1, ['albert'])
new
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-N>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C
call setline(1, ['alpha alps'])
new
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-T>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=Ct
set cpt=k,.
set dict=dd/words.txt
badd dd/f2.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
call setline(1, ['alpha alps'])
new
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=Ct
set cpt=b,u
call setline(1, ['alpha alps'])
new
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C
set cpt=k,.
set hidden
edit dd/f1.txt
enew
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C
call setline(1, ['alpha alps'])
new
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C shm+=c
set cpt=u
set dict=dd/words.txt
badd dd/f2.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C shm+=c
set cpt=u
set dict=dd/*.dic,dd/nosuch
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-N>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C nosmd
set cpt=u
set dict=dd/*.dic,dd/nosuch
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-K>\<C-N>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C shm+=c
set cpt=.,s,k
set dict=dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-T>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C
set cpt=u
badd dd/f1.txt
badd dd/f2.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-K>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C shm+=c
set dict=dd/words.txt,dd/more.dic
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C nosmd
badd dd/f1.txt
call setline(1, ['albert'])
new
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C
set cpt=k,.
badd dd/f1.txt
badd dd/f2.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=Ct
set dict=dd/words.txt
badd dd/f2.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-K>\<C-N>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C
set dict=dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C
set dict=dd/words.txt
badd dd/f2.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-T>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C
set cpt=kdd/more.dic
badd dd/f1.txt
badd dd/f2.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C
set cpt=.,w
set tsr=dd/thes.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-T>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set cpt=b,u
call setline(1, ['alpha alps'])
new
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-K>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C nosmd
set cpt=u
call setline(1, ['alpha alps'])
new
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=Ct
set cpt=.,w
call setline(1, ['alpha alps'])
new
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C shm+=c
set cpt=k,.
call setline(1, ['alpha alps'])
new
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C
set cpt=.,w
set dict=dd/words.txt,dd/more.dic
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C
set cpt=.,w
set dict=dd/*.dic,dd/nosuch
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=Ct
set cpt=.,s,k
call setline(1, ['alpha alps'])
new
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-T>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C nosmd
set cpt=b,u
set dict=dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-K>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=Ct
set cpt=.,w
set dict=dd/words.txt,dd/more.dic
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-T>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=Ct
set cpt=.,s,k
set dict=dd/*.dic,dd/nosuch
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-N>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C nosmd
set cpt=.,s,k
set dict=dd/words.txt
badd dd/f2.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C nosmd
set cpt=u
badd dd/f1.txt
badd dd/f2.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C nosmd
set dict=dd/words.txt
badd dd/f2.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-P>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set cpt=.,w
set dict=dd/words.txt,dd/more.dic
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-N>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C shm+=c
set hidden
edit dd/f1.txt
enew
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=Ct
set cpt=u
badd dd/f1.txt
call setline(1, ['albert'])
new
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-T>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C nosmd
set cpt=.,s,k
set dict=dd/words.txt,dd/more.dic
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C nosmd
set cpt=.,w
set dict=dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-T>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C
set cpt=k,.
badd dd/f1.txt
call setline(1, ['albert'])
new
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
"---
set nonu noru nosc
let g:p = []
autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])
call mkdir('dd', 'p')
call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')
call writefile(['alpine', 'albatross'], 'dd/more.dic')
call writefile(['alto', 'alder'], 'dd/f1.txt')
call writefile(['alms'], 'dd/f2.txt')
call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')
call writefile(['alloy'], 'dd/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.txt')
set shm-=C nosmd
badd dd/f1.txt
badd dd/f2.txt
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<C-K>\<Esc>", 'xt')
echo g:p getline(1, '$') col('.')
