call writefile(['echo "in a"'], 'a.vim')
autocmd SourcePre *.vim echo 'pre' expand('<amatch>:t') expand('<afile>:t')
autocmd SourcePost a.vim echo 'post' expand('<amatch>:t')
source a.vim
autocmd SourceCmd a.vim echo 'cmd' expand('<amatch>:t')
source a.vim
autocmd! SourceCmd
autocmd SourcePre b.vim call writefile(['echo "made b"'], 'b.vim')
source b.vim
source nosuch.vim
"---
autocmd ColorSchemePre * echo 'pre' expand('<amatch>') expand('<afile>')
autocmd ColorScheme * echo 'cs' expand('<amatch>') g:colors_name
colorscheme default
silent! colorscheme nosuch
autocmd SessionWritePost * echo 'swp' expand('<afile>')
mkview! v.vim
