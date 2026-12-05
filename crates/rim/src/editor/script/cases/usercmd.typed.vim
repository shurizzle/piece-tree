command Sx echo '<SID>x'
command Sx
Sx
nnoremap q :echo '<SID>q'<CR>
nmap q
"---
command -nargs=* Ty echo <q-args> <count>
Ty a b
3Ty
