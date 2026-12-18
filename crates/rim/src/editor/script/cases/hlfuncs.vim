echo hlID('Normal') highlightID('Normal') hlexists('Normal') highlight_exists('Normal')
"---
echo hlID('normal') highlightID('normal') hlexists('normal') highlight_exists('normal')
"---
echo hlID('Search') highlightID('Search') hlexists('Search') highlight_exists('Search')
"---
echo hlID('IncSearch') highlightID('IncSearch') hlexists('IncSearch') highlight_exists('IncSearch')
"---
echo hlID('NoSuchGroup') highlightID('NoSuchGroup') hlexists('NoSuchGroup') highlight_exists('NoSuchGroup')
"---
echo hlID('') highlightID('') hlexists('') highlight_exists('')
"---
echo hlID('@comment') highlightID('@comment') hlexists('@comment') highlight_exists('@comment')
"---
echo hlID('@nosuch.x') highlightID('@nosuch.x') hlexists('@nosuch.x') highlight_exists('@nosuch.x')
"---
echo hlID('@') highlightID('@') hlexists('@') highlight_exists('@')
"---
echo hlID('@a b') highlightID('@a b') hlexists('@a b') highlight_exists('@a b')
"---
echo hlID('@a!') highlightID('@a!') hlexists('@a!') highlight_exists('@a!')
"---
echo hlID(1) highlightID(1) hlexists(1) highlight_exists(1)
"---
echo hlID([]) highlightID([]) hlexists([]) highlight_exists([])
"---
echo hlID('Comment') highlightID('Comment') hlexists('Comment') highlight_exists('Comment')
"---
echo hlID('NONE') highlightID('NONE') hlexists('NONE') highlight_exists('NONE')
"---
echo hlID('@markup.heading.1') highlightID('@markup.heading.1') hlexists('@markup.heading.1') highlight_exists('@markup.heading.1')
"---
echo hlID(repeat('x', 201)) highlightID(repeat('x', 201)) hlexists(repeat('x', 201)) highlight_exists(repeat('x', 201))
"---
echo hlID('@' . repeat('x', 200)) highlightID('@' . repeat('x', 200)) hlexists('@' . repeat('x', 200)) highlight_exists('@' . repeat('x', 200))
"---
echo hlID('@new.group') hlexists('@new') hlexists('@new.group') hlID('@new') > 0
"---
hi MyGroup ctermfg=1
echo hlID('MyGroup') > 0 hlexists('mygroup')
"---
hi MyA ctermfg=1 ctermbg=12 cterm=bold,italic,underline guifg=Red guibg=#102030 guisp=fg gui=undercurl,reverse,strikethrough | hi link MyL MyA
let id = hlID('Normal') | echo map(['name', 'fg', 'bg', 'sp', 'fg#', 'bg#', 'sp#', 'font', 'bold', 'italic', 'reverse', 'inverse', 'standout', 'underline', 'undercurl', 'underdouble', 'underdotted', 'underdashed', 'strikethrough', 'altfont', 'blink', 'conceal', 'dim', 'overline', 'nocombine', 'x', '', 'u', 'un', 'NAME', 'FG', 'Bold', 'ul'], 'synIDattr(id, v:val)')
"---
hi MyA ctermfg=1 ctermbg=12 cterm=bold,italic,underline guifg=Red guibg=#102030 guisp=fg gui=undercurl,reverse,strikethrough | hi link MyL MyA
let id = hlID('Normal') | echo map(['name', 'fg', 'bg', 'sp', 'fg#', 'bg#', 'sp#', 'font', 'bold', 'italic', 'reverse', 'inverse', 'standout', 'underline', 'undercurl', 'underdouble', 'underdotted', 'underdashed', 'strikethrough', 'altfont', 'blink', 'conceal', 'dim', 'overline', 'nocombine', 'x', '', 'u', 'un', 'NAME', 'FG', 'Bold', 'ul'], 'synIDattr(id, v:val, 'cterm')')
"---
hi MyA ctermfg=1 ctermbg=12 cterm=bold,italic,underline guifg=Red guibg=#102030 guisp=fg gui=undercurl,reverse,strikethrough | hi link MyL MyA
let id = hlID('Normal') | echo map(['name', 'fg', 'bg', 'sp', 'fg#', 'bg#', 'sp#', 'font', 'bold', 'italic', 'reverse', 'inverse', 'standout', 'underline', 'undercurl', 'underdouble', 'underdotted', 'underdashed', 'strikethrough', 'altfont', 'blink', 'conceal', 'dim', 'overline', 'nocombine', 'x', '', 'u', 'un', 'NAME', 'FG', 'Bold', 'ul'], 'synIDattr(id, v:val, 'gui')')
"---
hi MyA ctermfg=1 ctermbg=12 cterm=bold,italic,underline guifg=Red guibg=#102030 guisp=fg gui=undercurl,reverse,strikethrough | hi link MyL MyA
let id = hlID('Normal') | echo map(['name', 'fg', 'bg', 'sp', 'fg#', 'bg#', 'sp#', 'font', 'bold', 'italic', 'reverse', 'inverse', 'standout', 'underline', 'undercurl', 'underdouble', 'underdotted', 'underdashed', 'strikethrough', 'altfont', 'blink', 'conceal', 'dim', 'overline', 'nocombine', 'x', '', 'u', 'un', 'NAME', 'FG', 'Bold', 'ul'], 'synIDattr(id, v:val, 'x')')
"---
hi MyA ctermfg=1 ctermbg=12 cterm=bold,italic,underline guifg=Red guibg=#102030 guisp=fg gui=undercurl,reverse,strikethrough | hi link MyL MyA
let id = hlID('Normal') | echo map(['name', 'fg', 'bg', 'sp', 'fg#', 'bg#', 'sp#', 'font', 'bold', 'italic', 'reverse', 'inverse', 'standout', 'underline', 'undercurl', 'underdouble', 'underdotted', 'underdashed', 'strikethrough', 'altfont', 'blink', 'conceal', 'dim', 'overline', 'nocombine', 'x', '', 'u', 'un', 'NAME', 'FG', 'Bold', 'ul'], 'synIDattr(id, v:val, '')')
"---
hi MyA ctermfg=1 ctermbg=12 cterm=bold,italic,underline guifg=Red guibg=#102030 guisp=fg gui=undercurl,reverse,strikethrough | hi link MyL MyA
let id = hlID('Search') | echo map(['name', 'fg', 'bg', 'sp', 'fg#', 'bg#', 'sp#', 'font', 'bold', 'italic', 'reverse', 'inverse', 'standout', 'underline', 'undercurl', 'underdouble', 'underdotted', 'underdashed', 'strikethrough', 'altfont', 'blink', 'conceal', 'dim', 'overline', 'nocombine', 'x', '', 'u', 'un', 'NAME', 'FG', 'Bold', 'ul'], 'synIDattr(id, v:val)')
"---
hi MyA ctermfg=1 ctermbg=12 cterm=bold,italic,underline guifg=Red guibg=#102030 guisp=fg gui=undercurl,reverse,strikethrough | hi link MyL MyA
let id = hlID('Search') | echo map(['name', 'fg', 'bg', 'sp', 'fg#', 'bg#', 'sp#', 'font', 'bold', 'italic', 'reverse', 'inverse', 'standout', 'underline', 'undercurl', 'underdouble', 'underdotted', 'underdashed', 'strikethrough', 'altfont', 'blink', 'conceal', 'dim', 'overline', 'nocombine', 'x', '', 'u', 'un', 'NAME', 'FG', 'Bold', 'ul'], 'synIDattr(id, v:val, 'cterm')')
"---
hi MyA ctermfg=1 ctermbg=12 cterm=bold,italic,underline guifg=Red guibg=#102030 guisp=fg gui=undercurl,reverse,strikethrough | hi link MyL MyA
let id = hlID('Search') | echo map(['name', 'fg', 'bg', 'sp', 'fg#', 'bg#', 'sp#', 'font', 'bold', 'italic', 'reverse', 'inverse', 'standout', 'underline', 'undercurl', 'underdouble', 'underdotted', 'underdashed', 'strikethrough', 'altfont', 'blink', 'conceal', 'dim', 'overline', 'nocombine', 'x', '', 'u', 'un', 'NAME', 'FG', 'Bold', 'ul'], 'synIDattr(id, v:val, 'gui')')
"---
hi MyA ctermfg=1 ctermbg=12 cterm=bold,italic,underline guifg=Red guibg=#102030 guisp=fg gui=undercurl,reverse,strikethrough | hi link MyL MyA
let id = hlID('Search') | echo map(['name', 'fg', 'bg', 'sp', 'fg#', 'bg#', 'sp#', 'font', 'bold', 'italic', 'reverse', 'inverse', 'standout', 'underline', 'undercurl', 'underdouble', 'underdotted', 'underdashed', 'strikethrough', 'altfont', 'blink', 'conceal', 'dim', 'overline', 'nocombine', 'x', '', 'u', 'un', 'NAME', 'FG', 'Bold', 'ul'], 'synIDattr(id, v:val, 'x')')
"---
hi MyA ctermfg=1 ctermbg=12 cterm=bold,italic,underline guifg=Red guibg=#102030 guisp=fg gui=undercurl,reverse,strikethrough | hi link MyL MyA
let id = hlID('Search') | echo map(['name', 'fg', 'bg', 'sp', 'fg#', 'bg#', 'sp#', 'font', 'bold', 'italic', 'reverse', 'inverse', 'standout', 'underline', 'undercurl', 'underdouble', 'underdotted', 'underdashed', 'strikethrough', 'altfont', 'blink', 'conceal', 'dim', 'overline', 'nocombine', 'x', '', 'u', 'un', 'NAME', 'FG', 'Bold', 'ul'], 'synIDattr(id, v:val, '')')
"---
hi MyA ctermfg=1 ctermbg=12 cterm=bold,italic,underline guifg=Red guibg=#102030 guisp=fg gui=undercurl,reverse,strikethrough | hi link MyL MyA
let id = hlID('Comment') | echo map(['name', 'fg', 'bg', 'sp', 'fg#', 'bg#', 'sp#', 'font', 'bold', 'italic', 'reverse', 'inverse', 'standout', 'underline', 'undercurl', 'underdouble', 'underdotted', 'underdashed', 'strikethrough', 'altfont', 'blink', 'conceal', 'dim', 'overline', 'nocombine', 'x', '', 'u', 'un', 'NAME', 'FG', 'Bold', 'ul'], 'synIDattr(id, v:val)')
"---
hi MyA ctermfg=1 ctermbg=12 cterm=bold,italic,underline guifg=Red guibg=#102030 guisp=fg gui=undercurl,reverse,strikethrough | hi link MyL MyA
let id = hlID('Comment') | echo map(['name', 'fg', 'bg', 'sp', 'fg#', 'bg#', 'sp#', 'font', 'bold', 'italic', 'reverse', 'inverse', 'standout', 'underline', 'undercurl', 'underdouble', 'underdotted', 'underdashed', 'strikethrough', 'altfont', 'blink', 'conceal', 'dim', 'overline', 'nocombine', 'x', '', 'u', 'un', 'NAME', 'FG', 'Bold', 'ul'], 'synIDattr(id, v:val, 'cterm')')
"---
hi MyA ctermfg=1 ctermbg=12 cterm=bold,italic,underline guifg=Red guibg=#102030 guisp=fg gui=undercurl,reverse,strikethrough | hi link MyL MyA
let id = hlID('Comment') | echo map(['name', 'fg', 'bg', 'sp', 'fg#', 'bg#', 'sp#', 'font', 'bold', 'italic', 'reverse', 'inverse', 'standout', 'underline', 'undercurl', 'underdouble', 'underdotted', 'underdashed', 'strikethrough', 'altfont', 'blink', 'conceal', 'dim', 'overline', 'nocombine', 'x', '', 'u', 'un', 'NAME', 'FG', 'Bold', 'ul'], 'synIDattr(id, v:val, 'gui')')
"---
hi MyA ctermfg=1 ctermbg=12 cterm=bold,italic,underline guifg=Red guibg=#102030 guisp=fg gui=undercurl,reverse,strikethrough | hi link MyL MyA
let id = hlID('Comment') | echo map(['name', 'fg', 'bg', 'sp', 'fg#', 'bg#', 'sp#', 'font', 'bold', 'italic', 'reverse', 'inverse', 'standout', 'underline', 'undercurl', 'underdouble', 'underdotted', 'underdashed', 'strikethrough', 'altfont', 'blink', 'conceal', 'dim', 'overline', 'nocombine', 'x', '', 'u', 'un', 'NAME', 'FG', 'Bold', 'ul'], 'synIDattr(id, v:val, 'x')')
"---
hi MyA ctermfg=1 ctermbg=12 cterm=bold,italic,underline guifg=Red guibg=#102030 guisp=fg gui=undercurl,reverse,strikethrough | hi link MyL MyA
let id = hlID('Comment') | echo map(['name', 'fg', 'bg', 'sp', 'fg#', 'bg#', 'sp#', 'font', 'bold', 'italic', 'reverse', 'inverse', 'standout', 'underline', 'undercurl', 'underdouble', 'underdotted', 'underdashed', 'strikethrough', 'altfont', 'blink', 'conceal', 'dim', 'overline', 'nocombine', 'x', '', 'u', 'un', 'NAME', 'FG', 'Bold', 'ul'], 'synIDattr(id, v:val, '')')
"---
hi MyA ctermfg=1 ctermbg=12 cterm=bold,italic,underline guifg=Red guibg=#102030 guisp=fg gui=undercurl,reverse,strikethrough | hi link MyL MyA
let id = hlID('ErrorMsg') | echo map(['name', 'fg', 'bg', 'sp', 'fg#', 'bg#', 'sp#', 'font', 'bold', 'italic', 'reverse', 'inverse', 'standout', 'underline', 'undercurl', 'underdouble', 'underdotted', 'underdashed', 'strikethrough', 'altfont', 'blink', 'conceal', 'dim', 'overline', 'nocombine', 'x', '', 'u', 'un', 'NAME', 'FG', 'Bold', 'ul'], 'synIDattr(id, v:val)')
"---
hi MyA ctermfg=1 ctermbg=12 cterm=bold,italic,underline guifg=Red guibg=#102030 guisp=fg gui=undercurl,reverse,strikethrough | hi link MyL MyA
let id = hlID('ErrorMsg') | echo map(['name', 'fg', 'bg', 'sp', 'fg#', 'bg#', 'sp#', 'font', 'bold', 'italic', 'reverse', 'inverse', 'standout', 'underline', 'undercurl', 'underdouble', 'underdotted', 'underdashed', 'strikethrough', 'altfont', 'blink', 'conceal', 'dim', 'overline', 'nocombine', 'x', '', 'u', 'un', 'NAME', 'FG', 'Bold', 'ul'], 'synIDattr(id, v:val, 'cterm')')
"---
hi MyA ctermfg=1 ctermbg=12 cterm=bold,italic,underline guifg=Red guibg=#102030 guisp=fg gui=undercurl,reverse,strikethrough | hi link MyL MyA
let id = hlID('ErrorMsg') | echo map(['name', 'fg', 'bg', 'sp', 'fg#', 'bg#', 'sp#', 'font', 'bold', 'italic', 'reverse', 'inverse', 'standout', 'underline', 'undercurl', 'underdouble', 'underdotted', 'underdashed', 'strikethrough', 'altfont', 'blink', 'conceal', 'dim', 'overline', 'nocombine', 'x', '', 'u', 'un', 'NAME', 'FG', 'Bold', 'ul'], 'synIDattr(id, v:val, 'gui')')
"---
hi MyA ctermfg=1 ctermbg=12 cterm=bold,italic,underline guifg=Red guibg=#102030 guisp=fg gui=undercurl,reverse,strikethrough | hi link MyL MyA
let id = hlID('ErrorMsg') | echo map(['name', 'fg', 'bg', 'sp', 'fg#', 'bg#', 'sp#', 'font', 'bold', 'italic', 'reverse', 'inverse', 'standout', 'underline', 'undercurl', 'underdouble', 'underdotted', 'underdashed', 'strikethrough', 'altfont', 'blink', 'conceal', 'dim', 'overline', 'nocombine', 'x', '', 'u', 'un', 'NAME', 'FG', 'Bold', 'ul'], 'synIDattr(id, v:val, 'x')')
"---
hi MyA ctermfg=1 ctermbg=12 cterm=bold,italic,underline guifg=Red guibg=#102030 guisp=fg gui=undercurl,reverse,strikethrough | hi link MyL MyA
let id = hlID('ErrorMsg') | echo map(['name', 'fg', 'bg', 'sp', 'fg#', 'bg#', 'sp#', 'font', 'bold', 'italic', 'reverse', 'inverse', 'standout', 'underline', 'undercurl', 'underdouble', 'underdotted', 'underdashed', 'strikethrough', 'altfont', 'blink', 'conceal', 'dim', 'overline', 'nocombine', 'x', '', 'u', 'un', 'NAME', 'FG', 'Bold', 'ul'], 'synIDattr(id, v:val, '')')
"---
hi MyA ctermfg=1 ctermbg=12 cterm=bold,italic,underline guifg=Red guibg=#102030 guisp=fg gui=undercurl,reverse,strikethrough | hi link MyL MyA
let id = hlID('Visual') | echo map(['name', 'fg', 'bg', 'sp', 'fg#', 'bg#', 'sp#', 'font', 'bold', 'italic', 'reverse', 'inverse', 'standout', 'underline', 'undercurl', 'underdouble', 'underdotted', 'underdashed', 'strikethrough', 'altfont', 'blink', 'conceal', 'dim', 'overline', 'nocombine', 'x', '', 'u', 'un', 'NAME', 'FG', 'Bold', 'ul'], 'synIDattr(id, v:val)')
"---
hi MyA ctermfg=1 ctermbg=12 cterm=bold,italic,underline guifg=Red guibg=#102030 guisp=fg gui=undercurl,reverse,strikethrough | hi link MyL MyA
let id = hlID('Visual') | echo map(['name', 'fg', 'bg', 'sp', 'fg#', 'bg#', 'sp#', 'font', 'bold', 'italic', 'reverse', 'inverse', 'standout', 'underline', 'undercurl', 'underdouble', 'underdotted', 'underdashed', 'strikethrough', 'altfont', 'blink', 'conceal', 'dim', 'overline', 'nocombine', 'x', '', 'u', 'un', 'NAME', 'FG', 'Bold', 'ul'], 'synIDattr(id, v:val, 'cterm')')
"---
hi MyA ctermfg=1 ctermbg=12 cterm=bold,italic,underline guifg=Red guibg=#102030 guisp=fg gui=undercurl,reverse,strikethrough | hi link MyL MyA
let id = hlID('Visual') | echo map(['name', 'fg', 'bg', 'sp', 'fg#', 'bg#', 'sp#', 'font', 'bold', 'italic', 'reverse', 'inverse', 'standout', 'underline', 'undercurl', 'underdouble', 'underdotted', 'underdashed', 'strikethrough', 'altfont', 'blink', 'conceal', 'dim', 'overline', 'nocombine', 'x', '', 'u', 'un', 'NAME', 'FG', 'Bold', 'ul'], 'synIDattr(id, v:val, 'gui')')
"---
hi MyA ctermfg=1 ctermbg=12 cterm=bold,italic,underline guifg=Red guibg=#102030 guisp=fg gui=undercurl,reverse,strikethrough | hi link MyL MyA
let id = hlID('Visual') | echo map(['name', 'fg', 'bg', 'sp', 'fg#', 'bg#', 'sp#', 'font', 'bold', 'italic', 'reverse', 'inverse', 'standout', 'underline', 'undercurl', 'underdouble', 'underdotted', 'underdashed', 'strikethrough', 'altfont', 'blink', 'conceal', 'dim', 'overline', 'nocombine', 'x', '', 'u', 'un', 'NAME', 'FG', 'Bold', 'ul'], 'synIDattr(id, v:val, 'x')')
"---
hi MyA ctermfg=1 ctermbg=12 cterm=bold,italic,underline guifg=Red guibg=#102030 guisp=fg gui=undercurl,reverse,strikethrough | hi link MyL MyA
let id = hlID('Visual') | echo map(['name', 'fg', 'bg', 'sp', 'fg#', 'bg#', 'sp#', 'font', 'bold', 'italic', 'reverse', 'inverse', 'standout', 'underline', 'undercurl', 'underdouble', 'underdotted', 'underdashed', 'strikethrough', 'altfont', 'blink', 'conceal', 'dim', 'overline', 'nocombine', 'x', '', 'u', 'un', 'NAME', 'FG', 'Bold', 'ul'], 'synIDattr(id, v:val, '')')
"---
hi MyA ctermfg=1 ctermbg=12 cterm=bold,italic,underline guifg=Red guibg=#102030 guisp=fg gui=undercurl,reverse,strikethrough | hi link MyL MyA
let id = hlID('MyA') | echo map(['name', 'fg', 'bg', 'sp', 'fg#', 'bg#', 'sp#', 'font', 'bold', 'italic', 'reverse', 'inverse', 'standout', 'underline', 'undercurl', 'underdouble', 'underdotted', 'underdashed', 'strikethrough', 'altfont', 'blink', 'conceal', 'dim', 'overline', 'nocombine', 'x', '', 'u', 'un', 'NAME', 'FG', 'Bold', 'ul'], 'synIDattr(id, v:val)')
"---
hi MyA ctermfg=1 ctermbg=12 cterm=bold,italic,underline guifg=Red guibg=#102030 guisp=fg gui=undercurl,reverse,strikethrough | hi link MyL MyA
let id = hlID('MyA') | echo map(['name', 'fg', 'bg', 'sp', 'fg#', 'bg#', 'sp#', 'font', 'bold', 'italic', 'reverse', 'inverse', 'standout', 'underline', 'undercurl', 'underdouble', 'underdotted', 'underdashed', 'strikethrough', 'altfont', 'blink', 'conceal', 'dim', 'overline', 'nocombine', 'x', '', 'u', 'un', 'NAME', 'FG', 'Bold', 'ul'], 'synIDattr(id, v:val, 'cterm')')
"---
hi MyA ctermfg=1 ctermbg=12 cterm=bold,italic,underline guifg=Red guibg=#102030 guisp=fg gui=undercurl,reverse,strikethrough | hi link MyL MyA
let id = hlID('MyA') | echo map(['name', 'fg', 'bg', 'sp', 'fg#', 'bg#', 'sp#', 'font', 'bold', 'italic', 'reverse', 'inverse', 'standout', 'underline', 'undercurl', 'underdouble', 'underdotted', 'underdashed', 'strikethrough', 'altfont', 'blink', 'conceal', 'dim', 'overline', 'nocombine', 'x', '', 'u', 'un', 'NAME', 'FG', 'Bold', 'ul'], 'synIDattr(id, v:val, 'gui')')
"---
hi MyA ctermfg=1 ctermbg=12 cterm=bold,italic,underline guifg=Red guibg=#102030 guisp=fg gui=undercurl,reverse,strikethrough | hi link MyL MyA
let id = hlID('MyA') | echo map(['name', 'fg', 'bg', 'sp', 'fg#', 'bg#', 'sp#', 'font', 'bold', 'italic', 'reverse', 'inverse', 'standout', 'underline', 'undercurl', 'underdouble', 'underdotted', 'underdashed', 'strikethrough', 'altfont', 'blink', 'conceal', 'dim', 'overline', 'nocombine', 'x', '', 'u', 'un', 'NAME', 'FG', 'Bold', 'ul'], 'synIDattr(id, v:val, 'x')')
"---
hi MyA ctermfg=1 ctermbg=12 cterm=bold,italic,underline guifg=Red guibg=#102030 guisp=fg gui=undercurl,reverse,strikethrough | hi link MyL MyA
let id = hlID('MyA') | echo map(['name', 'fg', 'bg', 'sp', 'fg#', 'bg#', 'sp#', 'font', 'bold', 'italic', 'reverse', 'inverse', 'standout', 'underline', 'undercurl', 'underdouble', 'underdotted', 'underdashed', 'strikethrough', 'altfont', 'blink', 'conceal', 'dim', 'overline', 'nocombine', 'x', '', 'u', 'un', 'NAME', 'FG', 'Bold', 'ul'], 'synIDattr(id, v:val, '')')
"---
hi MyA ctermfg=1 ctermbg=12 cterm=bold,italic,underline guifg=Red guibg=#102030 guisp=fg gui=undercurl,reverse,strikethrough | hi link MyL MyA
let id = hlID('MyL') | echo map(['name', 'fg', 'bg', 'sp', 'fg#', 'bg#', 'sp#', 'font', 'bold', 'italic', 'reverse', 'inverse', 'standout', 'underline', 'undercurl', 'underdouble', 'underdotted', 'underdashed', 'strikethrough', 'altfont', 'blink', 'conceal', 'dim', 'overline', 'nocombine', 'x', '', 'u', 'un', 'NAME', 'FG', 'Bold', 'ul'], 'synIDattr(id, v:val)')
"---
hi MyA ctermfg=1 ctermbg=12 cterm=bold,italic,underline guifg=Red guibg=#102030 guisp=fg gui=undercurl,reverse,strikethrough | hi link MyL MyA
let id = hlID('MyL') | echo map(['name', 'fg', 'bg', 'sp', 'fg#', 'bg#', 'sp#', 'font', 'bold', 'italic', 'reverse', 'inverse', 'standout', 'underline', 'undercurl', 'underdouble', 'underdotted', 'underdashed', 'strikethrough', 'altfont', 'blink', 'conceal', 'dim', 'overline', 'nocombine', 'x', '', 'u', 'un', 'NAME', 'FG', 'Bold', 'ul'], 'synIDattr(id, v:val, 'cterm')')
"---
hi MyA ctermfg=1 ctermbg=12 cterm=bold,italic,underline guifg=Red guibg=#102030 guisp=fg gui=undercurl,reverse,strikethrough | hi link MyL MyA
let id = hlID('MyL') | echo map(['name', 'fg', 'bg', 'sp', 'fg#', 'bg#', 'sp#', 'font', 'bold', 'italic', 'reverse', 'inverse', 'standout', 'underline', 'undercurl', 'underdouble', 'underdotted', 'underdashed', 'strikethrough', 'altfont', 'blink', 'conceal', 'dim', 'overline', 'nocombine', 'x', '', 'u', 'un', 'NAME', 'FG', 'Bold', 'ul'], 'synIDattr(id, v:val, 'gui')')
"---
hi MyA ctermfg=1 ctermbg=12 cterm=bold,italic,underline guifg=Red guibg=#102030 guisp=fg gui=undercurl,reverse,strikethrough | hi link MyL MyA
let id = hlID('MyL') | echo map(['name', 'fg', 'bg', 'sp', 'fg#', 'bg#', 'sp#', 'font', 'bold', 'italic', 'reverse', 'inverse', 'standout', 'underline', 'undercurl', 'underdouble', 'underdotted', 'underdashed', 'strikethrough', 'altfont', 'blink', 'conceal', 'dim', 'overline', 'nocombine', 'x', '', 'u', 'un', 'NAME', 'FG', 'Bold', 'ul'], 'synIDattr(id, v:val, 'x')')
"---
hi MyA ctermfg=1 ctermbg=12 cterm=bold,italic,underline guifg=Red guibg=#102030 guisp=fg gui=undercurl,reverse,strikethrough | hi link MyL MyA
let id = hlID('MyL') | echo map(['name', 'fg', 'bg', 'sp', 'fg#', 'bg#', 'sp#', 'font', 'bold', 'italic', 'reverse', 'inverse', 'standout', 'underline', 'undercurl', 'underdouble', 'underdotted', 'underdashed', 'strikethrough', 'altfont', 'blink', 'conceal', 'dim', 'overline', 'nocombine', 'x', '', 'u', 'un', 'NAME', 'FG', 'Bold', 'ul'], 'synIDattr(id, v:val, '')')
"---
hi MyU cterm=underdouble gui=underdouble
echo map(['underline', 'undercurl', 'underdouble', 'underdotted', 'underdashed'], 'synIDattr(hlID("MyU"), v:val)') map(['underline', 'undercurl', 'underdouble', 'underdotted', 'underdashed'], 'synIDattr(hlID("MyU"), v:val, "gui")')
"---
hi MyU cterm=underdotted gui=underdotted
echo map(['underline', 'undercurl', 'underdouble', 'underdotted', 'underdashed'], 'synIDattr(hlID("MyU"), v:val)') map(['underline', 'undercurl', 'underdouble', 'underdotted', 'underdashed'], 'synIDattr(hlID("MyU"), v:val, "gui")')
"---
hi MyU cterm=underdashed gui=underdashed
echo map(['underline', 'undercurl', 'underdouble', 'underdotted', 'underdashed'], 'synIDattr(hlID("MyU"), v:val)') map(['underline', 'undercurl', 'underdouble', 'underdotted', 'underdashed'], 'synIDattr(hlID("MyU"), v:val, "gui")')
"---
hi MyU cterm=undercurl gui=undercurl
echo map(['underline', 'undercurl', 'underdouble', 'underdotted', 'underdashed'], 'synIDattr(hlID("MyU"), v:val)') map(['underline', 'undercurl', 'underdouble', 'underdotted', 'underdashed'], 'synIDattr(hlID("MyU"), v:val, "gui")')
"---
hi MyU cterm=underline gui=underline
echo map(['underline', 'undercurl', 'underdouble', 'underdotted', 'underdashed'], 'synIDattr(hlID("MyU"), v:val)') map(['underline', 'undercurl', 'underdouble', 'underdotted', 'underdashed'], 'synIDattr(hlID("MyU"), v:val, "gui")')
"---
hi MyU cterm=blink gui=blink
echo synIDattr(hlID('MyU'), 'blink') synIDattr(hlID('MyU'), 'blink', 'gui')
"---
hi MyU cterm=conceal gui=conceal
echo synIDattr(hlID('MyU'), 'conceal') synIDattr(hlID('MyU'), 'conceal', 'gui')
"---
hi MyU cterm=dim gui=dim
echo synIDattr(hlID('MyU'), 'dim') synIDattr(hlID('MyU'), 'dim', 'gui')
"---
hi MyU cterm=overline gui=overline
echo synIDattr(hlID('MyU'), 'overline') synIDattr(hlID('MyU'), 'overline', 'gui')
"---
hi MyU cterm=nocombine gui=nocombine
echo synIDattr(hlID('MyU'), 'nocombine') synIDattr(hlID('MyU'), 'nocombine', 'gui')
"---
hi MyU cterm=standout gui=standout
echo synIDattr(hlID('MyU'), 'standout') synIDattr(hlID('MyU'), 'standout', 'gui')
"---
hi MyU cterm=altfont gui=altfont
echo synIDattr(hlID('MyU'), 'altfont') synIDattr(hlID('MyU'), 'altfont', 'gui')
"---
hi MyC guifg=fg guibg=fg guisp=fg ctermfg=3
echo synIDattr(hlID('MyC'), 'fg', 'gui') synIDattr(hlID('MyC'), 'bg', 'gui') synIDattr(hlID('MyC'), 'sp', 'gui') synIDattr(hlID('MyC'), 'fg#', 'gui') synIDattr(hlID('MyC'), 'fg') synIDattr(hlID('MyC'), 'bg')
"---
hi MyC guifg=bg guibg=bg guisp=bg ctermfg=3
echo synIDattr(hlID('MyC'), 'fg', 'gui') synIDattr(hlID('MyC'), 'bg', 'gui') synIDattr(hlID('MyC'), 'sp', 'gui') synIDattr(hlID('MyC'), 'fg#', 'gui') synIDattr(hlID('MyC'), 'fg') synIDattr(hlID('MyC'), 'bg')
"---
hi MyC guifg=NONE guibg=NONE guisp=NONE ctermfg=3
echo synIDattr(hlID('MyC'), 'fg', 'gui') synIDattr(hlID('MyC'), 'bg', 'gui') synIDattr(hlID('MyC'), 'sp', 'gui') synIDattr(hlID('MyC'), 'fg#', 'gui') synIDattr(hlID('MyC'), 'fg') synIDattr(hlID('MyC'), 'bg')
"---
hi MyC guifg=#abcdef guibg=#abcdef guisp=#abcdef ctermfg=3
echo synIDattr(hlID('MyC'), 'fg', 'gui') synIDattr(hlID('MyC'), 'bg', 'gui') synIDattr(hlID('MyC'), 'sp', 'gui') synIDattr(hlID('MyC'), 'fg#', 'gui') synIDattr(hlID('MyC'), 'fg') synIDattr(hlID('MyC'), 'bg')
"---
hi MyC guifg=LightBlue guibg=LightBlue guisp=LightBlue ctermfg=3
echo synIDattr(hlID('MyC'), 'fg', 'gui') synIDattr(hlID('MyC'), 'bg', 'gui') synIDattr(hlID('MyC'), 'sp', 'gui') synIDattr(hlID('MyC'), 'fg#', 'gui') synIDattr(hlID('MyC'), 'fg') synIDattr(hlID('MyC'), 'bg')
"---
hi MyC guifg=lightblue guibg=lightblue guisp=lightblue ctermfg=3
echo synIDattr(hlID('MyC'), 'fg', 'gui') synIDattr(hlID('MyC'), 'bg', 'gui') synIDattr(hlID('MyC'), 'sp', 'gui') synIDattr(hlID('MyC'), 'fg#', 'gui') synIDattr(hlID('MyC'), 'fg') synIDattr(hlID('MyC'), 'bg')
"---
hi MyC guifg=Red guibg=Red guisp=Red ctermfg=3
echo synIDattr(hlID('MyC'), 'fg', 'gui') synIDattr(hlID('MyC'), 'bg', 'gui') synIDattr(hlID('MyC'), 'sp', 'gui') synIDattr(hlID('MyC'), 'fg#', 'gui') synIDattr(hlID('MyC'), 'fg') synIDattr(hlID('MyC'), 'bg')
"---
echo string(synIDattr(0, 'name')) string(synIDattr(0, 'fg'))
"---
echo string(synIDattr(-1, 'name')) string(synIDattr(-1, 'fg'))
"---
echo string(synIDattr(100000, 'name')) string(synIDattr(100000, 'fg'))
"---
echo string(synIDattr('x', 'name')) string(synIDattr('x', 'fg'))
"---
echo string(synIDattr([], 'name')) string(synIDattr([], 'fg'))
"---
echo string(synIDattr(1.5, 'name')) string(synIDattr(1.5, 'fg'))
"---
echo string(synIDattr(1, 'name')) string(synIDattr(1, 'fg'))
"---
echo synIDattr(1, [])
echo synIDattr(1, 'name', [])
"---
echo synIDattr(hlID('Normal'), 'name', 'cterm', 1)
"---
hi MyA ctermfg=1 ctermbg=12 cterm=bold,italic,underline guifg=Red guibg=#102030 guisp=fg gui=undercurl,reverse,strikethrough | hi link MyL MyA
echo synIDtrans(hlID('MyL')) == hlID('MyA') synIDtrans(hlID('MyA')) == hlID('MyA')
"---
echo synIDtrans(0)
"---
echo synIDtrans(-1)
"---
echo synIDtrans(100000)
"---
echo synIDtrans('x')
"---
echo synIDtrans([])
"---
echo synIDtrans(hlID('Search'))
"---
echo synIDtrans(hlID('CurSearch'))
"---
echo synIDtrans(hlID('@comment.documentation'))
"---
hi link A1 A2 | hi link A2 A3 | hi A3 ctermfg=1
echo synIDattr(synIDtrans(hlID('A1')), 'name')
"---
hi link B1 B2 | hi link B2 B1
echo synIDtrans(hlID('B1')) == hlID('B1') synIDtrans(hlID('B1')) == hlID('B2')
"---
call setline(1, ['abc', ''])
echo synID(1, 1, 0) synID(1, 1, 1) synID(0, 1, 0) synID(5, 1, 0) synID(1, 0, 0) synID(1, 9, 0) synID('.', 1, 0) synID(1, 1, [])
"---
call setline(1, ['abc', ''])
echo synstack(1, 1) synstack(1, 4) synstack(1, 5) synstack(0, 1) synstack(9, 1) synstack('$', 1) synstack([], 1)
"---
call setline(1, ['abc', ''])
echo synconcealed(1, 1) synconcealed(1, 9) synconcealed(0, 0) synconcealed('x', 1)
"---
echo synID()
echo synstack(1)
"---
echo map(getmatches(), 'sort(items(v:val))')
"---
echo matchadd('Search', 'abc') matchadd('Search', 'x') map(getmatches(), 'sort(items(v:val))')
"---
echo matchadd('Search', 'abc', 5) matchadd('IncSearch', 'x', 20) matchadd('Error', 'y', 5) matchadd('Todo', 'z', -1) map(getmatches(), 'sort(items(v:val))')
"---
echo matchadd('Search', 'a', 10, 4) matchadd('Search', 'b', 10, 4) matchadd('Search', 'c') matchadd('Search', 'd', 10, 2000) matchadd('Search', 'e')
"---
echo matchadd('Search', 'a', 10, 0) map(getmatches(), 'sort(items(v:val))')
"---
echo matchadd('Search', 'a', 10, -1) map(getmatches(), 'sort(items(v:val))')
"---
echo matchadd('Search', 'a', 10, -2) map(getmatches(), 'sort(items(v:val))')
"---
echo matchadd('Search', 'a', 10, 1) map(getmatches(), 'sort(items(v:val))')
"---
echo matchadd('Search', 'a', 10, 2) map(getmatches(), 'sort(items(v:val))')
"---
echo matchadd('Search', 'a', 10, 3) map(getmatches(), 'sort(items(v:val))')
"---
echo matchadd('Search', 'a', 10, 4) map(getmatches(), 'sort(items(v:val))')
"---
echo matchadd('Search', 'a', 10, 'x') map(getmatches(), 'sort(items(v:val))')
"---
echo matchadd('Search', 'a', 10, []) map(getmatches(), 'sort(items(v:val))')
"---
echo matchadd('Search', 'a', 10, 2147483648) map(getmatches(), 'sort(items(v:val))')
"---
echo matchadd('Search', '') len(map(getmatches(), 'sort(items(v:val))'))
"---
echo matchadd('Search', 'a\\|b') len(map(getmatches(), 'sort(items(v:val))'))
"---
echo matchadd('Search', []) len(map(getmatches(), 'sort(items(v:val))'))
"---
echo matchadd('Search', 1) len(map(getmatches(), 'sort(items(v:val))'))
"---
echo matchadd('', 'a') map(getmatches(), 'sort(items(v:val))') hlexists('New')
"---
echo matchadd('New', 'a') map(getmatches(), 'sort(items(v:val))') hlexists('New')
"---
echo matchadd('@new.x', 'a') map(getmatches(), 'sort(items(v:val))') hlexists('New')
"---
echo matchadd('a b', 'a') map(getmatches(), 'sort(items(v:val))') hlexists('New')
"---
echo matchadd('a!', 'a') map(getmatches(), 'sort(items(v:val))') hlexists('New')
"---
echo matchadd([], 'a') map(getmatches(), 'sort(items(v:val))') hlexists('New')
"---
echo matchadd(1, 'a') map(getmatches(), 'sort(items(v:val))') hlexists('New')
"---
echo matchadd('Search', 'a', 'x') map(getmatches(), 'sort(items(v:val))')
"---
echo matchadd('Search', 'a', []) map(getmatches(), 'sort(items(v:val))')
"---
echo matchadd('Search', 'a', 1.5) map(getmatches(), 'sort(items(v:val))')
"---
echo matchadd('Search', 'a', -5) map(getmatches(), 'sort(items(v:val))')
"---
echo matchadd('Search', 'a', 2147483648) map(getmatches(), 'sort(items(v:val))')
"---
echo matchadd('Search', 'a', 10, -1, {}) map(getmatches(), 'sort(items(v:val))')
"---
echo matchadd('Search', 'a', 10, -1, {'conceal': 'X'}) map(getmatches(), 'sort(items(v:val))')
"---
echo matchadd('Search', 'a', 10, -1, {'conceal': ''}) map(getmatches(), 'sort(items(v:val))')
"---
echo matchadd('Search', 'a', 10, -1, {'conceal': 'éx'}) map(getmatches(), 'sort(items(v:val))')
"---
echo matchadd('Search', 'a', 10, -1, {'window': 1}) map(getmatches(), 'sort(items(v:val))')
"---
echo matchadd('Search', 'a', 10, -1, {'window': 9}) map(getmatches(), 'sort(items(v:val))')
"---
echo matchadd('Search', 'a', 10, -1, {'window': win_getid()}) map(getmatches(), 'sort(items(v:val))')
"---
echo matchadd('Search', 'a', 10, -1, {'window': 1000}) map(getmatches(), 'sort(items(v:val))')
"---
echo matchadd('Search', 'a', 10, -1, []) map(getmatches(), 'sort(items(v:val))')
"---
echo matchadd('Search', 'a', 10, -1, 'x') map(getmatches(), 'sort(items(v:val))')
"---
echo matchadd('Search', 'a', 10, -1, {'window': 'x'}) map(getmatches(), 'sort(items(v:val))')
"---
echo matchadd('Search', 'a', 10, -1, {'conceal': []}) map(getmatches(), 'sort(items(v:val))')
"---
split | let w = win_getid(2) | echo matchadd('Search', 'a', 10, -1, {'window': w}) map(getmatches(), 'sort(items(v:val))') map(getmatches(w), 'sort(items(v:val))') map(getmatches(2), 'sort(items(v:val))') map(getmatches(1), 'sort(items(v:val))')
"---
split | echo matchadd('Search', 'a') map(getmatches(win_getid(2)), 'sort(items(v:val))')
close | echo map(getmatches(), 'sort(items(v:val))')
"---
call matchadd('Search', 'a') | split | echo map(getmatches(), 'sort(items(v:val))')
"---
call matchadd('Search', 'a') | new | echo map(getmatches(), 'sort(items(v:val))') | wincmd p | echo map(getmatches(), 'sort(items(v:val))')
"---
echo matchaddpos('Search', [1]) map(getmatches(), 'sort(items(v:val))')
"---
echo matchaddpos('Search', [[1]]) map(getmatches(), 'sort(items(v:val))')
"---
echo matchaddpos('Search', [[1, 2]]) map(getmatches(), 'sort(items(v:val))')
"---
echo matchaddpos('Search', [[1, 2, 3]]) map(getmatches(), 'sort(items(v:val))')
"---
echo matchaddpos('Search', [1, 2, [3, 4], [5, 6, 7]]) map(getmatches(), 'sort(items(v:val))')
"---
echo matchaddpos('Search', [0]) map(getmatches(), 'sort(items(v:val))')
"---
echo matchaddpos('Search', [-1, 2]) map(getmatches(), 'sort(items(v:val))')
"---
echo matchaddpos('Search', [[0]]) map(getmatches(), 'sort(items(v:val))')
"---
echo matchaddpos('Search', [[1, -1]]) map(getmatches(), 'sort(items(v:val))')
"---
echo matchaddpos('Search', [[1, -1], 2]) map(getmatches(), 'sort(items(v:val))')
"---
echo matchaddpos('Search', [[1, 2, -1]]) map(getmatches(), 'sort(items(v:val))')
"---
echo matchaddpos('Search', [[1, 2, -1], 3]) map(getmatches(), 'sort(items(v:val))')
"---
echo matchaddpos('Search', [[]]) map(getmatches(), 'sort(items(v:val))')
"---
echo matchaddpos('Search', ['x']) map(getmatches(), 'sort(items(v:val))')
"---
echo matchaddpos('Search', [[1, 'x']]) map(getmatches(), 'sort(items(v:val))')
"---
echo matchaddpos('Search', [[1, 2, 'x']]) map(getmatches(), 'sort(items(v:val))')
"---
echo matchaddpos('Search', [[[]]]) map(getmatches(), 'sort(items(v:val))')
"---
echo matchaddpos('Search', [[1, []]]) map(getmatches(), 'sort(items(v:val))')
"---
echo matchaddpos('Search', [[1, 2, []]]) map(getmatches(), 'sort(items(v:val))')
"---
echo matchaddpos('Search', [{}]) map(getmatches(), 'sort(items(v:val))')
"---
echo matchaddpos('Search', [1.5]) map(getmatches(), 'sort(items(v:val))')
"---
echo matchaddpos('Search', []) map(getmatches(), 'sort(items(v:val))')
"---
echo matchaddpos('Search', [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]) map(getmatches(), 'sort(items(v:val))')
"---
echo matchaddpos('Search', [[1, 0]]) map(getmatches(), 'sort(items(v:val))')
"---
echo matchaddpos('Search', [[1, 0, 5]]) map(getmatches(), 'sort(items(v:val))')
"---
echo matchaddpos('Search', [[1, 2, 0]]) map(getmatches(), 'sort(items(v:val))')
"---
echo matchaddpos('Search', [2147483648]) map(getmatches(), 'sort(items(v:val))')
"---
echo matchaddpos('Search', [[1, 2147483648]]) map(getmatches(), 'sort(items(v:val))')
"---
echo matchaddpos('Search', ['1']) map(getmatches(), 'sort(items(v:val))')
"---
echo matchaddpos('Search', [[1, 2, 3, 4]]) map(getmatches(), 'sort(items(v:val))')
"---
echo matchaddpos('Search', 'x') map(getmatches(), 'sort(items(v:val))')
"---
echo matchaddpos('Search', {}) map(getmatches(), 'sort(items(v:val))')
"---
echo matchaddpos('Search', 1) map(getmatches(), 'sort(items(v:val))')
"---
echo matchaddpos('Search', [1], 10, 1) map(getmatches(), 'sort(items(v:val))')
"---
echo matchaddpos('Search', [1], 10, 2) map(getmatches(), 'sort(items(v:val))')
"---
echo matchaddpos('Search', [1], 10, 3) map(getmatches(), 'sort(items(v:val))')
"---
echo matchaddpos('Search', [1], 10, 4) map(getmatches(), 'sort(items(v:val))')
"---
echo matchaddpos('Search', [1], 10, 0) map(getmatches(), 'sort(items(v:val))')
"---
echo matchaddpos('Search', [1], 10, -2) map(getmatches(), 'sort(items(v:val))')
"---
echo matchaddpos([], [1]) matchaddpos('', [1]) map(getmatches(), 'sort(items(v:val))')
"---
echo matchaddpos('Search', [1], 10, -1, {'conceal': 'Z'}) map(getmatches(), 'sort(items(v:val))')
"---
let a = matchadd('Search', 'a') | let b = matchadd('Search', 'b')
echo matchdelete(a) map(getmatches(), 'sort(items(v:val))') matchdelete(a)
echo matchdelete(0)
echo matchdelete(-1)
echo matchdelete('x') matchdelete([])
"---
let a = matchadd('Search', 'a')
echo matchdelete(a, 9)
echo matchdelete(a, 1) map(getmatches(), 'sort(items(v:val))')
"---
split | let a = matchadd('Search', 'a', 10, -1, {'window': win_getid(2)})
echo matchdelete(a) matchdelete(a, 2) map(getmatches(2), 'sort(items(v:val))')
"---
call matchadd('Search', 'a') | call matchadd('Search', 'b')
echo clearmatches() map(getmatches(), 'sort(items(v:val))')
"---
call matchadd('Search', 'a')
call clearmatches(9)
echo map(getmatches(), 'sort(items(v:val))')
"---
split | call matchadd('Search', 'a') | call clearmatches(2)
echo map(getmatches(), 'sort(items(v:val))')
call clearmatches(1) | echo map(getmatches(), 'sort(items(v:val))')
"---
let a = matchadd('Search', 'a') | call matchdelete(a) | echo matchadd('Search', 'b') matchadd('Search', 'c', 10, 5000) matchadd('Search', 'd')
"---
call matchadd('Search', 'a', 3) | call matchaddpos('Error', [1, [2, 3]], 7, 9) | call matchadd('Todo', 'x', 10, 77, {'conceal': 'c'})
let m = map(getmatches(), 'sort(items(v:val))') | call clearmatches()
echo setmatches(m) getmatches() == m map(getmatches(), 'sort(items(v:val))')
"---
call matchadd('Search', 'old')
echo setmatches([]) map(getmatches(), 'sort(items(v:val))')
"---
call matchadd('Search', 'old')
echo setmatches('x') map(getmatches(), 'sort(items(v:val))')
"---
call matchadd('Search', 'old')
echo setmatches([1]) map(getmatches(), 'sort(items(v:val))')
"---
call matchadd('Search', 'old')
echo setmatches([{}]) map(getmatches(), 'sort(items(v:val))')
"---
call matchadd('Search', 'old')
echo setmatches([{'group': 'Search'}]) map(getmatches(), 'sort(items(v:val))')
"---
call matchadd('Search', 'old')
echo setmatches([{'group': 'Search', 'pattern': 'a', 'priority': 1}]) map(getmatches(), 'sort(items(v:val))')
"---
call matchadd('Search', 'old')
echo setmatches([{'group': 'Search', 'pattern': 'a', 'priority': 1, 'id': 5}]) map(getmatches(), 'sort(items(v:val))')
"---
call matchadd('Search', 'old')
echo setmatches([{'group': 'Search', 'pos1': [1], 'priority': 1, 'id': 5}]) map(getmatches(), 'sort(items(v:val))')
"---
call matchadd('Search', 'old')
echo setmatches([{'group': 'Search', 'pos1': 1, 'priority': 1, 'id': 5}]) map(getmatches(), 'sort(items(v:val))')
"---
call matchadd('Search', 'old')
echo setmatches([{'group': 'Search', 'pos2': [1], 'pos1': [3], 'pos3': [4], 'priority': 1, 'id': 5}]) map(getmatches(), 'sort(items(v:val))')
"---
call matchadd('Search', 'old')
echo setmatches([{'group': 'Search', 'pattern': 'a', 'priority': 1, 'id': 5}, {'group': 'Search', 'pattern': 'b', 'priority': 1, 'id': 5}]) map(getmatches(), 'sort(items(v:val))')
"---
call matchadd('Search', 'old')
echo setmatches([{'group': 'Search', 'pattern': 'a', 'priority': 1, 'id': 0}]) map(getmatches(), 'sort(items(v:val))')
"---
call matchadd('Search', 'old')
echo setmatches([{'group': 'Search', 'pattern': 'a', 'priority': 1, 'id': -1}]) map(getmatches(), 'sort(items(v:val))')
"---
call matchadd('Search', 'old')
echo setmatches([{'group': 'Search', 'pattern': '', 'priority': 1, 'id': 5}]) map(getmatches(), 'sort(items(v:val))')
"---
call matchadd('Search', 'old')
echo setmatches([{'group': 'Search', 'pattern': 'a', 'priority': 'x', 'id': '6'}]) map(getmatches(), 'sort(items(v:val))')
"---
call matchadd('Search', 'old')
echo setmatches([{'group': 'Search', 'pattern': 'a', 'priority': 1, 'id': 2}]) map(getmatches(), 'sort(items(v:val))')
"---
call matchadd('Search', 'old')
echo setmatches([{'group': 'Search', 'pattern': 'a', 'pos1': [1], 'priority': 1, 'id': 7}]) map(getmatches(), 'sort(items(v:val))')
"---
call matchadd('Search', 'old')
echo setmatches([{'group': 'Search', 'pattern': 'a', 'priority': 1, 'id': 5, 'conceal': 'xy'}]) map(getmatches(), 'sort(items(v:val))')
"---
call matchadd('Search', 'old')
echo setmatches([{'group': [], 'pattern': 'a', 'priority': 1, 'id': 5}]) map(getmatches(), 'sort(items(v:val))')
"---
call matchadd('Search', 'old')
echo setmatches([{'group': 'Search', 'pos1': [1], 'pos2': 'x', 'priority': 1, 'id': 5}]) map(getmatches(), 'sort(items(v:val))')
"---
echo setmatches([], 9)
echo setmatches('x', 9)
"---
split | echo setmatches([{'group': 'Search', 'pattern': 'a', 'priority': 1, 'id': 5}], 2) map(getmatches(2), 'sort(items(v:val))') map(getmatches(), 'sort(items(v:val))')
"---
echo matcharg(1) matcharg(2) matcharg(3) matcharg(0) matcharg(4) matcharg('x') matcharg([])
"---
match Search /abc/
echo matcharg(1) map(getmatches(), 'sort(items(v:val))')
"---
2match Error /x\|y/ | 3match Todo +z+
echo matcharg(2) matcharg(3) map(getmatches(), 'sort(items(v:val))')
"---
match Search /abc/ | match none
echo matcharg(1) map(getmatches(), 'sort(items(v:val))')
"---
match Search /abc/ | match
echo matcharg(1) map(getmatches(), 'sort(items(v:val))')
"---
match Search /abc/ | match NONE | echo 'next'
echo matcharg(1)
"---
match Search /abc/ | match nonex
echo matcharg(1)
"---
match Search
echo matcharg(1)
"---
match Search /abc
echo matcharg(1)
"---
match Search /abc/x
echo matcharg(1)
"---
match Search /abc/ x
echo matcharg(1)
"---
match Search /abc/ | echo 'after'
echo matcharg(1)
"---
match Search /a|b/
echo matcharg(1)
"---
match Search /a[/]b/
echo matcharg(1)
"---
match Search /a\/b/
echo matcharg(1)
"---
4match Search /a/
"---
0match Search /a/
"---
match NewGrp /a/
echo hlexists('NewGrp') matcharg(1)
"---
match Search //
echo matcharg(1) map(getmatches(), 'sort(items(v:val))')
"---
match Search /a/ | match Error /b/
echo map(getmatches(), 'sort(items(v:val))')
"---
if 0 | match Search /a/ | endif
echo map(getmatches(), 'sort(items(v:val))')
"---
call matchadd('Search', 'a', 10, 1)
"---
echo matchadd('Search', 'a', 10, 3) matchaddpos('Search', [1], 10, 3) map(getmatches(), 'sort(items(v:val))')
"---
3match Search /a/ | echo matchaddpos('Search', [1], 10, 3)
"---
match Search /a/ | echo matchdelete(1) matcharg(1)
"---
match Search /a/ | split | echo matcharg(1) | wincmd p | echo matcharg(1)
"---
mat Search /a/ | 2mat Error /b/
echo matcharg(1) matcharg(2)
"---
echo map(matchstrlist(['abc', 'xbx', 'b'], 'b'), 'sort(items(v:val))')
"---
echo map(matchstrlist(['abc', 1, 'bb', []], 'b'), 'sort(items(v:val))')
"---
echo map(matchstrlist(['aaa'], 'a*'), 'sort(items(v:val))')
"---
echo map(matchstrlist(['aXa'], 'x'), 'sort(items(v:val))')
"---
echo map(matchstrlist([], 'a'), 'sort(items(v:val))')
"---
echo map(matchstrlist(['ab'], 'b', {'submatches': v:true}), 'sort(items(v:val))')
"---
echo map(matchstrlist(['ab'], 'b', {'submatches': 1}), 'sort(items(v:val))')
"---
echo map(matchstrlist(['ab'], 'b', {'submatches': v:false}), 'sort(items(v:val))')
"---
echo map(matchstrlist(['ab'], 'b', {}), 'sort(items(v:val))')
"---
echo map(matchstrlist('x', 'b'), 'sort(items(v:val))')
"---
echo map(matchstrlist(['ab'], [], {}), 'sort(items(v:val))')
"---
echo map(matchstrlist(['ab'], 'b', []), 'sort(items(v:val))')
"---
echo map(matchstrlist(['ab'], 1), 'sort(items(v:val))')
"---
echo map(matchstrlist(['ab'], 'x*'), 'sort(items(v:val))')
"---
echo map(matchstrlist(['日本語'], '本'), 'sort(items(v:val))')
"---
set ignorecase
echo map(matchstrlist(['aXa'], 'x'), 'sort(items(v:val))') map(matchbufline('', 'X', 1, '$'), 'sort(items(v:val))')
"---
call setline(1, ['abc', 'xbx', '', 'b'])
echo map(matchbufline('', 'b', 1, '$'), 'sort(items(v:val))')
echo map(matchbufline(bufnr(), 'b', 2, 3), 'sort(items(v:val))')
echo map(matchbufline('%', 'b', 1, 99), 'sort(items(v:val))')
echo map(matchbufline('', 'b', 0, 1), 'sort(items(v:val))')
echo map(matchbufline('', 'b', 3, 2), 'sort(items(v:val))')
echo map(matchbufline('', 'b', 1, 0), 'sort(items(v:val))')
echo map(matchbufline('', 'b', 1, 1, {'submatches': v:true}), 'sort(items(v:val))')
echo map(matchbufline('', 'b', 1, 1, {'submatches': 0}), 'sort(items(v:val))')
echo map(matchbufline(99, 'b', 1, 1), 'sort(items(v:val))')
echo map(matchbufline('nosuch', 'b', 1, 1), 'sort(items(v:val))')
echo map(matchbufline([], 'b', 1, 1), 'sort(items(v:val))')
echo map(matchbufline('', 1, 1, 1), 'sort(items(v:val))')
echo map(matchbufline('', 'b', [], 1), 'sort(items(v:val))')
echo map(matchbufline('', 'b', 1, []), 'sort(items(v:val))')
echo map(matchbufline('', 'b', 1, 1, []), 'sort(items(v:val))')
echo map(matchbufline('', 'b', 'x', 1), 'sort(items(v:val))')
echo map(matchbufline('', 'b', '.', '$'), 'sort(items(v:val))')
echo map(matchbufline('', '', 1, 2), 'sort(items(v:val))')
"---
badd other
echo map(matchbufline('other', 'a', 1, 1), 'sort(items(v:val))')
"---
echo matchfuzzy(['clay', 'crow', 'lacy', 'claudette', 'Calm', 'c', 'aaa', 'Clay'], 'cla')
echo matchfuzzypos(['clay', 'crow', 'lacy', 'claudette', 'Calm', 'c', 'aaa', 'Clay'], 'cla')
"---
echo matchfuzzy(['clay', 'crow', 'lacy', 'claudette', 'Calm', 'c', 'aaa', 'Clay'], 'C')
echo matchfuzzypos(['clay', 'crow', 'lacy', 'claudette', 'Calm', 'c', 'aaa', 'Clay'], 'C')
"---
echo matchfuzzy(['clay', 'crow', 'lacy', 'claudette', 'Calm', 'c', 'aaa', 'Clay'], 'clay')
echo matchfuzzypos(['clay', 'crow', 'lacy', 'claudette', 'Calm', 'c', 'aaa', 'Clay'], 'clay')
"---
echo matchfuzzy(['clay', 'crow', 'lacy', 'claudette', 'Calm', 'c', 'aaa', 'Clay'], 'la')
echo matchfuzzypos(['clay', 'crow', 'lacy', 'claudette', 'Calm', 'c', 'aaa', 'Clay'], 'la')
"---
echo matchfuzzy(['clay', 'crow', 'lacy', 'claudette', 'Calm', 'c', 'aaa', 'Clay'], 'xyz')
echo matchfuzzypos(['clay', 'crow', 'lacy', 'claudette', 'Calm', 'c', 'aaa', 'Clay'], 'xyz')
"---
echo matchfuzzy(['clay', 'crow', 'lacy', 'claudette', 'Calm', 'c', 'aaa', 'Clay'], '')
echo matchfuzzypos(['clay', 'crow', 'lacy', 'claudette', 'Calm', 'c', 'aaa', 'Clay'], '')
"---
echo matchfuzzy(['clay', 'crow', 'lacy', 'claudette', 'Calm', 'c', 'aaa', 'Clay'], 'c a')
echo matchfuzzypos(['clay', 'crow', 'lacy', 'claudette', 'Calm', 'c', 'aaa', 'Clay'], 'c a')
"---
echo matchfuzzy(['clay', 'crow', 'lacy', 'claudette', 'Calm', 'c', 'aaa', 'Clay'], '  c   a  ')
echo matchfuzzypos(['clay', 'crow', 'lacy', 'claudette', 'Calm', 'c', 'aaa', 'Clay'], '  c   a  ')
"---
echo matchfuzzy(['clay', 'crow', 'lacy', 'claudette', 'Calm', 'c', 'aaa', 'Clay'], 'ay')
echo matchfuzzypos(['clay', 'crow', 'lacy', 'claudette', 'Calm', 'c', 'aaa', 'Clay'], 'ay')
"---
echo matchfuzzy(['clay', 'crow', 'lacy', 'claudette', 'Calm', 'c', 'aaa', 'Clay'], 'AY')
echo matchfuzzypos(['clay', 'crow', 'lacy', 'claudette', 'Calm', 'c', 'aaa', 'Clay'], 'AY')
"---
echo matchfuzzy(['clay', 'crow', 'lacy', 'claudette', 'Calm', 'c', 'aaa', 'Clay'], 'aa')
echo matchfuzzypos(['clay', 'crow', 'lacy', 'claudette', 'Calm', 'c', 'aaa', 'Clay'], 'aa')
"---
echo matchfuzzy(['foo_bar', 'fooBar', 'foo-bar', 'foo/bar', 'foo.bar', 'foobar', 'xfb'], 'fb')
echo matchfuzzypos(['foo_bar', 'fooBar', 'foo-bar', 'foo/bar', 'foo.bar', 'foobar', 'xfb'], 'fb')
"---
echo matchfuzzy(['one two', 'two one', 'onetwo'], 'one two')
echo matchfuzzypos(['one two', 'two one', 'onetwo'], 'one two')
"---
echo matchfuzzy(['one two', 'two one', 'onetwo'], 'one two', {'matchseq': 1})
echo matchfuzzypos(['one two', 'two one', 'onetwo'], 'one two', {'matchseq': 1})
"---
echo matchfuzzy(['abc', 'abd', 'xbc'], 'ab', {'limit': 1})
echo matchfuzzypos(['abc', 'abd', 'xbc'], 'ab', {'limit': 1})
"---
echo matchfuzzy(['abc', 'abd', 'xbc'], 'b', {'limit': 2})
echo matchfuzzypos(['abc', 'abd', 'xbc'], 'b', {'limit': 2})
"---
echo matchfuzzy(['abc', 'abd'], 'b', {'limit': 0})
echo matchfuzzypos(['abc', 'abd'], 'b', {'limit': 0})
"---
echo matchfuzzy(['abc', 'abd'], 'b', {'limit': '1'})
echo matchfuzzypos(['abc', 'abd'], 'b', {'limit': '1'})
"---
echo matchfuzzy(['日本語', '本'], '本')
echo matchfuzzypos(['日本語', '本'], '本')
"---
echo matchfuzzy(['àbc', 'ÀBC'], 'à')
echo matchfuzzypos(['àbc', 'ÀBC'], 'à')
"---
echo matchfuzzy(['ab', 1, [], {}], 'a')
echo matchfuzzypos(['ab', 1, [], {}], 'a')
"---
echo matchfuzzy('x', 'a')
echo matchfuzzypos('x', 'a')
"---
echo matchfuzzy(['a'], 1)
echo matchfuzzypos(['a'], 1)
"---
echo matchfuzzy(['a'], 'a', [])
echo matchfuzzypos(['a'], 'a', [])
"---
echo matchfuzzy(['a'], 'a', {'key': ''})
echo matchfuzzypos(['a'], 'a', {'key': ''})
"---
echo matchfuzzy(['a'], 'a', {'key': 1})
echo matchfuzzypos(['a'], 'a', {'key': 1})
"---
echo matchfuzzy(['a'], 'a', {'text_cb': 1})
echo matchfuzzypos(['a'], 'a', {'text_cb': 1})
"---
echo matchfuzzy(['a'], 'a', {'text_cb': '1x'})
echo matchfuzzypos(['a'], 'a', {'text_cb': '1x'})
"---
echo matchfuzzy([{'n': 'abc'}, {'n': 'xyz'}, {'m': 'a'}], 'a', {'key': 'n'})
echo matchfuzzypos([{'n': 'abc'}, {'n': 'xyz'}, {'m': 'a'}], 'a', {'key': 'n'})
"---
echo matchfuzzy([{'n': 'abc'}, {'n': 'xyz'}], 'a', {'text_cb': {v -> v.n}})
echo matchfuzzypos([{'n': 'abc'}, {'n': 'xyz'}], 'a', {'text_cb': {v -> v.n}})
"---
echo matchfuzzy([{'n': 'abc'}, {'n': 'xyz'}], 'a', {'text_cb': {v -> 1}})
echo matchfuzzypos([{'n': 'abc'}, {'n': 'xyz'}], 'a', {'text_cb': {v -> 1}})
"---
echo matchfuzzy([{'n': 'abc'}], 'a', {'text_cb': ''})
echo matchfuzzypos([{'n': 'abc'}], 'a', {'text_cb': ''})
"---
echo matchfuzzy([{'n': 'abc'}], 'a')
echo matchfuzzypos([{'n': 'abc'}], 'a')
"---
echo matchfuzzy(['src/main.rs', 'src/editor/mod.rs', 'README.md', 'srm'], 'srm')
echo matchfuzzypos(['src/main.rs', 'src/editor/mod.rs', 'README.md', 'srm'], 'srm')
"---
echo matchfuzzy(['aaaaaaaaaab', 'ab', 'aab'], 'ab')
echo matchfuzzypos(['aaaaaaaaaab', 'ab', 'aab'], 'ab')
"---
echo matchfuzzy(['ab', 'ab'], 'ab')
echo matchfuzzypos(['ab', 'ab'], 'ab')
"---
echo matchfuzzy(['xab', 'axb', 'abx'], 'ab')
echo matchfuzzypos(['xab', 'axb', 'abx'], 'ab')
"---
echo matchfuzzy(['Hello World', 'helloworld', 'hello_world'], 'hw')
echo matchfuzzypos(['Hello World', 'helloworld', 'hello_world'], 'hw')
"---
" 'guicursor' makes its groups when it is set: the ones before a `/` in the check, then both of each part
set gcr=n:Z2/Z1,v:Z3
echo hlexists('Z1') hlexists('Z2') hlexists('Z3') hlID('Z1') - hlID('Z2') hlID('Z3') - hlID('Z2')
silent! set gcr=n:Y2/Y1,v:Y4/Y3,zz:Y5/Y6
echo hlexists('Y1') hlexists('Y2') hlexists('Y3') hlexists('Y4') hlexists('Y5') hlexists('Y6') hlID('Y4') - hlID('Y2')
set gcr=n:/Foo-ver1,v:Bar/-ver1
echo hlexists('Foo') hlexists('Bar') hlID('Bar') - hlID('Foo')
let &gcr = 'n:U2/U1'
echo hlID('U1') - hlID('U2')
setglobal gcr=n:V2/V1
echo hlID('V1') - hlID('V2')
call setwinvar(0, '&gcr', 'n:T2/T1')
echo hlID('T1') - hlID('T2')
"---
" a bad group name in 'guicursor' is an error, but the value is set
try | set gcr=n:A$b/Cd | catch | echo v:exception | endtry
echo &gcr hlexists('Cd')
try | set gcr=n:R1/A$b | catch | echo v:exception | endtry
echo &gcr hlexists('R1')
set gcr=n:Q@1-ver1
echo &gcr hlexists('Q@1')
"---
" 'winhighlight' makes its groups when it is set: the target of a pair, then its source, also before a bad part
set winhl=X1:X2,X3:X4
echo hlID('X1') - hlID('X2') hlID('X3') - hlID('X2') hlID('X4') - hlID('X2')
silent! set winhl=W1:W2,:W3
echo hlexists('W1') hlexists('W2') hlexists('W3') &winhl
silent! set winhl=V1:V2,V3
echo hlexists('V1') hlexists('V2') hlexists('V3')
silent! set winhl=S1:S2,S$3:S4
echo hlexists('S1') hlexists('S2') hlexists('S4')
let &l:winhl = 'P1:P2'
echo hlID('P1') - hlID('P2')
call setwinvar(0, '&winhl', 'O1:O2')
echo hlID('O1') - hlID('O2')
"---
" a dictionary function as `text_cb`: the Funcref of `d.F`, a name, a partial
let d = {'k': 'x'}
function d.F(v) dict
  return self.k .. a:v.t
endfunction
function G(v) dict
  return a:v.t
endfunction
let l = [{'t': 'ab'}, {'t': 'b'}]
try | echo matchfuzzy(l, 'xb', {'text_cb': d.F}) | catch | echo v:exception | endtry
try | echo matchfuzzypos(l, 'xb', {'text_cb': d.F}) | catch | echo v:exception | endtry
try | echo matchfuzzy(l, 'b', {'text_cb': 'G'}) | catch | echo v:exception | endtry
try | echo matchfuzzypos(l, 'b', {'text_cb': 'G'}) | catch | echo v:exception | endtry
try | echo matchfuzzy(l, 'b', {'text_cb': function('G')}) | catch | echo v:exception | endtry
try | echo matchfuzzypos(l, 'b', {'text_cb': function('G')}) | catch | echo v:exception | endtry
let d.G = function('G')
try | echo matchfuzzy(l, 'b', {'text_cb': d.G}) | catch | echo v:exception | endtry
try | echo matchfuzzypos(l, 'b', {'text_cb': d.G}) | catch | echo v:exception | endtry
try | echo matchfuzzy(l, 'b', {'text_cb': function('G', d)}) | catch | echo v:exception | endtry
try | echo matchfuzzypos(l, 'b', {'text_cb': function('G', d)}) | catch | echo v:exception | endtry
try | echo matchfuzzy(l, 'b', {'text_cb': function(d.F)}) | catch | echo v:exception | endtry
try | echo matchfuzzypos(l, 'b', {'text_cb': function(d.F)}) | catch | echo v:exception | endtry
let d2 = {"t": "q"}
function d2.H(v) dict
  return get(self, "t", "none") .. a:v.t
endfunction
try | echo matchfuzzy(l, "qb", {"text_cb": d2.H}) | catch | echo v:exception | endtry
try | echo matchfuzzy(l, "b", {"text_cb": "d2.H"}) | catch | echo v:exception | endtry
