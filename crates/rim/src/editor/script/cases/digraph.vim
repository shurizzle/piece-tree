echo digraph_get('e:')
"---
echo digraph_get(':e')
"---
echo digraph_get('Eu')
"---
echo digraph_get('a!')
"---
echo digraph_get('ZQ')
"---
echo digraph_get('ee')
"---
echo digraph_get('e')
"---
echo digraph_get('eee')
"---
echo digraph_get('')
"---
echo digraph_get('é1')
"---
echo digraph_get(1)
"---
echo digraph_get([])
"---
echo digraph_get('  ')
"---
echo digraph_get(' a')
"---
echo digraph_get('->')
"---
echo digraph_get('12')
"---
echo digraph_getlist()
"---
echo len(digraph_getlist(1))
"---
echo digraph_getlist(1)[:30]
"---
echo digraph_getlist(1)[-30:]
"---
echo digraph_getlist(v:true)[100:130]
"---
echo digraph_getlist(2)
"---
echo digraph_getlist('x')
"---
echo digraph_getlist(0)
"---
echo digraph_set('aa', 'X')
echo digraph_getlist()
echo digraph_get('aa') digraph_get('e:') digraph_get('ab')
"---
echo digraph_set('e:', 'X')
echo digraph_getlist()
echo digraph_get('aa') digraph_get('e:') digraph_get('ab')
"---
echo digraph_set('aa', 'XY')
echo digraph_getlist()
echo digraph_get('aa') digraph_get('e:') digraph_get('ab')
"---
echo digraph_set('aa', '')
echo digraph_getlist()
echo digraph_get('aa') digraph_get('e:') digraph_get('ab')
"---
echo digraph_set('a', 'X')
echo digraph_getlist()
echo digraph_get('aa') digraph_get('e:') digraph_get('ab')
"---
echo digraph_set('abc', 'X')
echo digraph_getlist()
echo digraph_get('aa') digraph_get('e:') digraph_get('ab')
"---
echo digraph_set('a\e', 'X')
echo digraph_getlist()
echo digraph_get('aa') digraph_get('e:') digraph_get('ab')
"---
echo digraph_set('ab', '\e')
echo digraph_getlist()
echo digraph_get('aa') digraph_get('e:') digraph_get('ab')
"---
echo digraph_set('ab', 'é')
echo digraph_getlist()
echo digraph_get('aa') digraph_get('e:') digraph_get('ab')
"---
echo digraph_set([], 'X')
echo digraph_getlist()
echo digraph_get('aa') digraph_get('e:') digraph_get('ab')
"---
echo digraph_set('ab', [])
echo digraph_getlist()
echo digraph_get('aa') digraph_get('e:') digraph_get('ab')
"---
echo digraph_set('ab', 65)
echo digraph_getlist()
echo digraph_get('aa') digraph_get('e:') digraph_get('ab')
"---
call digraph_set('aa', 'X')
call digraph_set('bb', 'Y')
call digraph_set('aa', 'Z')
echo digraph_getlist()
"---
call digraph_set('e:', 'X')
echo digraph_getlist(1)[:40]
echo len(digraph_getlist(1))
"---
call digraph_set('a!', 'X')
echo digraph_get('!a') digraph_get('a!')
"---
call digraph_set('xy', 'X')
echo digraph_get('yx')
"---
echo digraph_setlist([['aa', 'X'], ['bb', 'Y']])
echo digraph_getlist()
"---
echo digraph_setlist([])
echo digraph_getlist()
"---
echo digraph_setlist([['aa', 'X'], 'bb'])
echo digraph_getlist()
"---
echo digraph_setlist([['aa']])
echo digraph_getlist()
"---
echo digraph_setlist([['aa', 'X', 'Y']])
echo digraph_getlist()
"---
echo digraph_setlist('x')
echo digraph_getlist()
"---
echo digraph_setlist([['aa', 'X'], ['b', 'Y'], ['cc', 'Z']])
echo digraph_getlist()
"---
echo digraph_setlist([['aa', 'XY']])
echo digraph_getlist()
"---
echo digraph_setlist({})
echo digraph_getlist()
"---
digraphs xy 65 zw 66
echo digraph_getlist() digraph_get('xy')
"---
digraphs xy 0
echo digraph_getlist() digraph_get('xy')
"---
digraphs e: 0
echo digraph_get('e:') len(digraph_getlist(1))
"---
digraphs ab
echo digraph_getlist()
"---
digraphs abc 1
echo digraph_getlist()
"---
digraphs a
echo digraph_getlist()
"---
digraphs xy 65 z
echo digraph_getlist()
"---
digraphs xy 0x41
echo digraph_getlist()
"---
exe "normal! i\<C-K>e:\<C-K>:e\<C-K>Eu\<C-K>ZQ\<C-K> a\<Esc>"
echo getline(1)
"---
call digraph_set('e:', 'X')
exe "normal! i\<C-K>e:\<C-K>:e\<Esc>"
echo getline(1)
"---
digraphs
"---
digraphs!
"---
digraphs xy 1 zz 769 ww 12354 vv 150 uu 65
digraphs
"---
digraphs xy 1 zz 769 ww 12354 vv 150 uu 65
digraphs!
"---
digraphs e: 120 a! 0
digraphs
"---
call digraph_set('ab', '☺')
digraphs!
