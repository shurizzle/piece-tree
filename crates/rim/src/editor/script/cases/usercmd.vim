comclear
command
command Aa echo 1
command -nargs=1 Bb echo <args>
command -nargs=* -bang Cc echo <bang>
command -nargs=? -bar Dd echo <q-args>
command -nargs=+ -register Ee echo <reg>
command -range Ff echo <line1> <line2>
command -range=% Gg echo <line1> <line2>
command -range=3 Hh echo <count>
command -count Ii echo <count>
command -count=5 Jj echo <count>
command -nargs=1 -complete=file Kk echo <args>
command -nargs=* -complete=custom,Foo Ll echo
command -addr=windows -range Mm echo <line1>
command -addr=buffers Nn echo
command -addr=other -count Oo echo
command -buffer Pp echo
command -keepscript Qq echo
command -bang -register -bar -buffer Rr echo
command -nargs=* -complete=dir -range -addr=arguments Ss echo
command -addr=tabs -range=% Tt echo
command -addr=loaded_buffers -range Uu echo
command -addr=quickfix -range Vv echo
command -addr=lines -range Ww echo
command VeryLongCommandNameHere echo x
command VeryLongCommandNameHereAndLonger echo x
command Long echo 'a long definition that does not fit in the listing of all the commands'
command
command A
command V
command Long
command Zz
"---
comclear
command -foo Xx echo
command -nargs=2 Xx echo
command -nargs Xx echo
command -nargs= Xx echo
command -range=3 -count=4 Xx echo
command -count=4 -range=3 Xx echo
command -range=x Xx echo
command -range= Xx echo
command -range=-2 Xx echo <count>
command -count=x Xx echo
command -count= Xx echo <count>
command -count=-3 Xx echo <count>
command -complete Xx echo
command -complete=foo Xx echo
command -complete=file,x -nargs=1 Xx echo
command -complete=custom -nargs=1 Xx echo
command -complete=file Xx echo
command -addr Xx echo
command -addr=foo Xx echo
command -addr=win Xx echo
command - Xx echo
command -=5 Xx echo
command -bang=1 Xx echo
command -b -r -ba -bu -k -n=1 -c=file Xx echo
command
command xx echo
command X$ echo
command N echo
command Ne echo
command Next echo
command Nexta echo
command -bang
command -nargs=*
"---
command Xx echo 1
command Xx echo 2
Xx
command! Xx echo 3
Xx
command Xx
delcommand Xx
Xx
delcommand Xx
delcommand -buffer Xx
command -buffer Xb echo 'local'
command Xb echo 'global'
command Xb
Xb
delcommand Xb
Xb
delcommand Xb
Xb
delcommand -buffer
delcommand Xb extra
command -buffer Xb echo 'local'
command Xb echo 'global'
delcommand -buffer Xb
Xb
command Yy echo 'y'
command Yz echo 'z'
comclear
command
Yy
"---
command -nargs=* Ar echo string(<q-args>) string([<f-args>])
Ar a b
Ar a\ b c
Ar a\\b "q" 'r'
Ar
Ar   x  y
Ar a\
Ar ü ä
command -nargs=1 Ao echo string(<q-args>) string([<f-args>]) <q-args>
Ao a b c
Ao "x"
command -nargs=? Aq echo string(<q-args>) string([<f-args>])
Aq a b
Aq
command -nargs=* Ap echo '<args>'
Ap x y
Ap
"---
command -nargs=* Lt echo '<lt>args>' '<lt>' '<x>' '<Args>' "<Q-ARGS>" '<q->' '<>' '<<args>' '<args' 'args>'
Lt a
command Lt
command -bang Bg echo '<bang>' <q-bang> '<BANG>'
Bg
Bg!
command Nb echo 'nb'
Nb!
Nb x
Nb | echo 'after'
command -bar Br echo 'br'
Br | echo 'after'
Br " comment
command -nargs=* Bs echo <q-args>
Bs a | b
Bs a " b
command -nargs=* -bar Bt echo <q-args>
Bt a | echo 'next'
Bt a \| b
command -nargs=+ Np echo <q-args>
Np
command -nargs=1 N1 echo <q-args>
N1
"---
call setline(1, range(1, 10))
3
command -range Rg echo <line1> <line2> <range> <count>
Rg
4Rg
2,5Rg
%Rg
.,$Rg
0Rg
'a,'bRg
5,2Rg
11Rg
command -range=% Pc echo <line1> <line2> <range> <count>
Pc
3Pc
3,4Pc
command -range=6 Rd echo <line1> <line2> <range> <count>
Rd
0Rd
2Rd
command -count=7 Ct echo <line1> <line2> <range> <count>
Ct
Ct 4
3Ct
3Ct 4
Ct 0
20Ct
command -count Cz echo <line1> <line2> <range> <count>
Cz
Cz 0
Cz 12
command -count -addr=lines Cl echo <line1> <line2> <range> <count>
Cl
Cl 3
2Cl 3
9Cl 5
command Nr echo 1
3Nr
command -nargs=* -count Cn echo <count> <q-args>
Cn 4 x
Cn 4x
Cn x 4
"---
call setline(1, range(1, 4))
command -addr=windows -range Wn echo <line1> <line2> <range>
Wn
%Wn
1Wn
2Wn
$Wn
split
Wn
%Wn
2Wn
.Wn
command -addr=tabs -range Tb echo <line1> <line2> <range>
Tb
%Tb
1Tb
2Tb
$Tb
command -addr=buffers -range Bf echo <line1> <line2> <range>
Bf
%Bf
1Bf
command -addr=arguments -range Ag echo <line1> <line2> <range>
Ag
%Ag
1Ag
command -addr=arguments -range=% Ah echo <line1> <line2> <range>
Ah
command -addr=quickfix -range Qf echo <line1> <line2> <range>
Qf
1Qf
0Qf
$Qf
%Qf
command -addr=other -range Ot echo <line1> <line2> <range>
Ot
5Ot
%Ot
'aOt
command -addr=loaded_buffers -range Lb echo <line1> <line2> <range>
Lb
%Lb
"---
command -register Re echo '<reg>' <q-reg> '<register>' <q-register>
Re
Re a
Re A
Re _
Re 1
Re =
Re /
Re %
Re ab
command -register -nargs=* Rf echo '<reg>' <q-args>
Rf a b
Rf ab
Rf
Rf = x
command -register -count Rc echo '<reg>' <count>
Rc 3
Rc a 3
Rc a3
"---
command Md let g:m = <q-mods>
command Me let g:n = '<mods>'
Md
echo g:m
vertical Md
echo g:m
aboveleft belowright botright Md
echo g:m
leftabove Md
echo g:m
rightbelow Md
echo g:m
topleft Md
echo g:m
horizontal Md
echo g:m
browse confirm Md
echo g:m
hide Md
echo g:m
keepalt keepjumps keepmarks keeppatterns lockmarks Md
echo g:m
noautocmd noswapfile Md
echo g:m
silent Md
echo g:m
silent! Md
echo g:m
unsilent Md
echo g:m
verbose Md
echo g:m
0verbose Md
echo g:m
3verbose Md
echo g:m
tab Md
echo g:m
0tab Md
echo g:m
1tab Md
echo g:m
vertical silent keepalt topleft Md
echo g:m
vertical Me
echo g:n
Me
echo g:n
"---
command Aa echo 'aa'
command Abc echo 'abc'
command Abd echo 'abd'
command Pref echo 'pref'
Pre
Pref
Ab
Abc
A
Aa
command -count Dg echo 'dg' <count>
Dg3
command Dg3 echo 'dg3'
Dg3
Dg4
command Fox echo 'fox' <q-args>
Fo3
command -count Fo echo 'fo' <count>
Fo3
echo exists(':Aa') exists(':A') exists(':Ab') exists(':Abc') exists(':Zz') exists(':Aa x') exists(':Aa ') exists(':Dg3') exists(':Dg5') exists(':Pre')
command -buffer Abx echo 'abx'
echo exists(':Ab') exists(':Abx')
Ab
command -buffer Ab echo 'ab local'
Ab
echo exists(':Ab')
"---
function s:F()
  echo 'sf'
endfunction
command Sf call <SID>F()
Sf
command Sf
let s:v = 'script'
command Sv echo s:v
Sv
function G()
  Sv
  Aa
endfunction
command Aa echo 'in func'
call G()
command -range Gr call G() | echo <line1>
Gr
"---
command Er echo undefined_var | echo 'after'
Er
echo 'next'
command Ee echoerr 'boom'
try
  Ee
catch
  echo v:exception
endtry
if 0
  Undefined
  Er
endif
echo 'end'
command -nargs=* Ex execute <q-args>
Ex echo 'via ex'
Ex echo 1 | echo 2
command -nargs=1 -complete=file Kf echo <q-args>
Kf %
Kf x
"---
command -nargs=* Cm echo '<args>'
command Cm
command -nargs=* Cn echo "<C-a><CR>x"
command Cn
Cn
command -nargs=* Co echo '\<CR>' "\t"
command Co
Co
command -nargs=* Cp   echo 'lead'
command Cp
Cp
"---
comclear
command Aa echo 1
command -buffer Ab echo 2
verbose command
verbose command Aa
command Aa
"---
comclear
function T(cmd)
  try
    execute a:cmd
  catch
    echo v:exception
  endtry
endfunction
call nvim_create_user_command('Aa', 'echo "aa" <q-args>', {})
Aa
call T("call nvim_create_user_command('foo', 'echo', {})")
call T("call nvim_create_user_command('F$', 'echo', {})")
call T("call nvim_create_user_command('Foo', 'echo', {'x': 1})")
call T("call nvim_create_user_command('Foo', 'echo', {'nargs': 2})")
call T("call nvim_create_user_command('Foo', 'echo', {'nargs': '2'})")
call T("call nvim_create_user_command('Foo', 'echo', {'nargs': '1'})")
call T("call nvim_create_user_command('Foo', 'echo', {'nargs': '**'})")
call T("call nvim_create_user_command('Foo', 'echo', {'nargs': ''})")
call T("call nvim_create_user_command('Foo', 'echo', {'nargs': []})")
call T("call nvim_create_user_command('Foo', 'echo', {'nargs': v:true})")
call T("call nvim_create_user_command('Foo', 'echo', {'complete': 'file'})")
call T("call nvim_create_user_command('Foo', 'echo', {'range': 1, 'count': 1})")
call T("call nvim_create_user_command('Foo', 'echo', {'range': v:false, 'count': v:null})")
call T("call nvim_create_user_command('Foo', 'echo', {'range': 'x'})")
call T("call nvim_create_user_command('Foo', 'echo', {'range': []})")
call T("call nvim_create_user_command('Foo', 'echo', {'count': 'x'})")
call T("call nvim_create_user_command('Foo', 'echo', {'addr': 1})")
call T("call nvim_create_user_command('Foo', 'echo', {'addr': 'foo'})")
call T("call nvim_create_user_command('Foo', 'echo', {'bang': 'x'})")
call T("call nvim_create_user_command('Foo', 'echo', {'nargs': 1, 'complete': 1})")
call T("call nvim_create_user_command('Foo', 'echo', {'nargs': 1, 'complete': 'foo'})")
call T("call nvim_create_user_command('Foo', 'echo', {'nargs': 1, 'complete': 'file,x'})")
call T("call nvim_create_user_command('Foo', 1, {})")
call T("call nvim_create_user_command('Foo', function('tr'), {})")
call T("call nvim_create_user_command('Foo', 'echo', {'preview': 1})")
call T("call nvim_create_user_command(1, 'x', {})")
call T("call nvim_create_user_command('Foo', 'x', 1)")
call T("call nvim_create_user_command('Next', 'echo \"next\"', {'desc': 1})")
call nvim_create_user_command('Rg', 'echo <line1>', {'range': 3, 'nargs': '*', 'bang': 1, 'bar': v:true, 'register': 1, 'keepscript': 1, 'complete': 'customlist,F', 'desc': 'hello'})
call nvim_create_user_command('Ct', 'echo <count>', {'count': 4, 'addr': 'windows'})
call nvim_create_user_command('Cv', 'echo <count>', {'count': v:true, 'nargs': '?'})
call nvim_create_user_command('Pc', 'echo <line1> <line2>', {'range': '%', 'nargs': '+'})
call nvim_buf_create_user_command(0, 'Bc', 'echo "b"', {})
call T("call nvim_buf_create_user_command(99, 'Bc', 'echo', {})")
call T("call nvim_buf_create_user_command('x', 'Bc', 'echo', {})")
command
for [k, v] in sort(items(nvim_get_commands({})))
  echo k sort(items(v))
endfor
for [k, v] in sort(items(nvim_buf_get_commands(0, {})))
  echo k sort(items(v))
endfor
echo nvim_buf_get_commands(0, {'builtin': v:true})
call T("echo nvim_get_commands({'builtin': v:true})")
call T("echo nvim_get_commands({'x': 1})")
call T("echo nvim_get_commands(1)")
call T("echo nvim_buf_get_commands(7, {})")
call nvim_del_user_command('Rg')
call T("call nvim_del_user_command('Rg')")
call T("call nvim_del_user_command('Bc')")
call nvim_buf_del_user_command(0, 'Bc')
call T("call nvim_buf_del_user_command(0, 'Bc')")
call T("call nvim_buf_del_user_command(42, 'Bc')")
call T("call nvim_create_user_command('Ct', 'x', {'force': v:false})")
call nvim_create_user_command('Ct', 'echo "replaced"', {})
Ct
Next
command
"---
comclear
call nvim_create_user_command('Aa', 'echo 1', {})
call nvim_create_user_command('Aa', 'echo 2', {'force': 0})
echo 'next'
call nvim_create_user_command('Bb', 'x', {'nargs': 1, 'complete': 'foo'})
call nvim_create_user_command('Bb', 'x', {'addr': 'foo'})
call nvim_create_user_command('Bb', 'x', {'nargs': 1, 'complete': 'file,x'})
Aa
"---
command Md let g:m = <q-mods>
tab Md
echo g:m
0tab Md
echo g:m
1tab Md
echo g:m
2tab Md
$tab Md
echo g:m
.tab Md
echo g:m
+tab Md
-tab Md
'atab Md
"---
comclear
command -buffer Lb echo 'lb'
nnoremap <buffer> q x
iabbrev <buffer> ab cd
file one
enew
bdelete one
buffer one
command
nmap <buffer>
iabbrev
Lb
"---
comclear
command Foxy echo
command -buffer Fold echo
for n in ['s', 'su', 'sno', 'k', 'ka', 'kee', 'dl', 'dell', 'deletep', 'delete', 'py3', 'python3file', '2mat', '3match', '%s', ':::5,$d', '!', '&&', '<', '@', 'Fox', 'Fo', 'Fol', 'Fo3', 'X', 'def', 'N', 'P', 'xyz', '', ' e', 'e!', 'Foxy!', 'sc', 'sil', 'scr']
  echo n '->' fullcommand(n)
endfor
echo fullcommand(12)
