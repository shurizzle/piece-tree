set cia=abbr,kind,menu
echo &cia v:errmsg
set cia?
"---
set cia=kind,abbr,menu
echo &cia v:errmsg
set cia?
"---
set cia=menu,kind,abbr
echo &cia v:errmsg
set cia?
"---
set cia=abbr,menu,kind
echo &cia v:errmsg
set cia?
"---
set cia=abbr,kind
echo &cia v:errmsg
set cia?
"---
set cia=abbr,kind,menu,abbr
echo &cia v:errmsg
set cia?
"---
set cia=abbr,abbr,menu
echo &cia v:errmsg
set cia?
"---
set cia=abbr,kind,foo
echo &cia v:errmsg
set cia?
"---
set cia=
echo &cia v:errmsg
set cia?
"---
set cia=abbr kind menu
echo &cia v:errmsg
set cia?
"---
set cia=abbr,kind,menu,
echo &cia v:errmsg
set cia?
"---
set cia=Abbr,kind,menu
echo &cia v:errmsg
set cia?
"---
set cia=menu,kind,abbr
set cia&
echo &cia v:errmsg
"---
set cia=menu,kind,abbr
set cia<
echo &cia
"---
set completeitemalign=kind,menu,abbr
echo &completeitemalign
set completeitemalign?
"---
set pumborder=single
echo &pumborder v:errmsg
set pumborder?
"---
set pumborder=double
echo &pumborder v:errmsg
set pumborder?
"---
set pumborder=rounded
echo &pumborder v:errmsg
set pumborder?
"---
set pumborder=solid
echo &pumborder v:errmsg
set pumborder?
"---
set pumborder=bold
echo &pumborder v:errmsg
set pumborder?
"---
set pumborder=shadow
echo &pumborder v:errmsg
set pumborder?
"---
set pumborder=none
echo &pumborder v:errmsg
set pumborder?
"---
set pumborder=
echo &pumborder v:errmsg
set pumborder?
"---
set pumborder=foo
echo &pumborder v:errmsg
set pumborder?
"---
set pumborder=+,-,+,|,+,-,+,|
echo &pumborder v:errmsg
set pumborder?
"---
set pumborder=+,-,+,|
echo &pumborder v:errmsg
set pumborder?
"---
set pumborder=+,-,+,|,+,-,+,|,+
echo &pumborder v:errmsg
set pumborder?
"---
set pumborder=ab,-,+,|,+,-,+,|
echo &pumborder v:errmsg
set pumborder?
"---
set pumborder=+,,+,|,+,-,+,|
echo &pumborder v:errmsg
set pumborder?
"---
set pumborder=Single
echo &pumborder v:errmsg
set pumborder?
"---
set pumborder=single,
echo &pumborder v:errmsg
set pumborder?
"---
set pumborder=single
set pumborder&
echo &pumborder
"---
set pumblend=0
echo &pumblend v:errmsg
set pumblend?
"---
set pumblend=10
echo &pumblend v:errmsg
set pumblend?
"---
set pumblend=50
echo &pumblend v:errmsg
set pumblend?
"---
set pumblend=100
echo &pumblend v:errmsg
set pumblend?
"---
set pumblend=101
echo &pumblend v:errmsg
set pumblend?
"---
set pumblend=999
echo &pumblend v:errmsg
set pumblend?
"---
set pumblend=-5
echo &pumblend v:errmsg
set pumblend?
"---
set pumblend=abc
echo &pumblend v:errmsg
set pumblend?
"---
set pummaxwidth=0
echo &pummaxwidth v:errmsg
set pmw?
"---
set pummaxwidth=5
echo &pummaxwidth v:errmsg
set pmw?
"---
set pummaxwidth=20
echo &pummaxwidth v:errmsg
set pmw?
"---
set pummaxwidth=-1
echo &pummaxwidth v:errmsg
set pmw?
"---
set pummaxwidth=abc
echo &pummaxwidth v:errmsg
set pmw?
"---
set pb=30 pmw=12
echo &pb &pmw &pumblend &pummaxwidth
"---
set pumblend+=10
set pumblend-=3
echo &pumblend
"---
echo getcompletion('pumb', 'option') getcompletion('completei', 'option') getcompletion('pumm', 'option')
"---
set cia=kind,abbr,menu
echo getcompletion('set cia=', 'cmdline')
"---
set pumborder=
echo getcompletion('set pumborder=', 'cmdline')
