function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et ts=4 sw=4
set cindent ts=4 sw=4
set tw=0 fo=croq
call setline(1, ['{', '', '/* this is', ' * a real serious important big', ' * comment', ' */', '	/* insert " about life, the universe, and the rest" after "serious" */', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et ts=4 sw=4
set nocindent ts=4 sw=4
call setline(1, ['{', '	/*', '	 * Testing for comments, without ''cin'' set', '	 */', '', '/*', '* what happens here?', '*/', '', '	/*', '	   the end of the comment, try inserting a line below */', '', '		/* how about', '		                this one */', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et ts=4 sw=4
set cindent ts=4 sw=4
call setline(1, ['{', '    var = this + that + vec[0] * vec[0]', '				      + vec[1] * vec[1]', '					  + vec2[2] * vec[2];', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et ts=4 sw=4
set cindent ts=4 sw=4
set cino=}4
call setline(1, ['{', '		asdf asdflkajds f;', '	if (tes & ting) {', '		asdf asdf asdf ;', '		asdfa sdf asdf;', '		}', '	testing1;', '	if (tes & ting)', '	{', '		asdf asdf asdf ;', '		asdfa sdf asdf;', '		}', '	testing2;', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et ts=4 sw=4
set cindent ts=4 sw=4
set cino=(0,)20
call setline(1, ['main ( int first_par, /*', '                       * Comment for', '                       * first par', '                       */', '          int second_par /*', '                       * Comment for', '                       * second par', '                       */', '     )', '{', '	func( first_par, /*', '                      * Comment for', '                      * first par', '                      */', '    second_par /*', '                      * Comment for', '                      * second par', '                      */', '        );', '', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et ts=4 sw=4
set cindent ts=4 sw=4
set cino=es,n0s
call setline(1, ['main(void)', '{', '	/* Make sure that cino=X0s is not parsed like cino=Xs. */', '	if (cond)', '		foo();', '	else', '	{', '		bar();', '	}', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et ts=4 sw=4
set cindent ts=4 sw=4
set cino=
call setline(1, ['', '{', '	do', '	{', '		if ()', '		{', '			if ()', '				asdf;', '			else', '				asdf;', '		}', '	} while ();', '			cmd;		/* this should go under the } */', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et ts=4 sw=4
set cindent ts=4 sw=4
call setline(1, ['', 'void f()', '{', '    if ( k() ) {', '        l();', '', '    } else { /* Start (two words) end */', '        m();', '    }', '', '    n();', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et ts=4 sw=4
set cindent ts=4 sw=4
set cino={s,e-s
call setline(1, ['', 'void f()', '{', '    if ( k() )', '	{', '        l();', '    } else { /* Start (two words) end */', '        m();', '    }', '		n();	/* should be under the if () */', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et ts=4 sw=4
set cindent ts=4 sw=4
set cino={s,fs
call setline(1, ['void bar(void)', '{', '	static array[2][2] =', '	{', '		{ 1, 2 },', '		{ 3, 4 },', '	}', '', '	while (a)', '	{', '		foo(&a);', '	}', '', '	{', '		int a;', '		{', '			a = a + 1;', '		}', '	}', '	b = a;', '	}', '', 'void func(void)', '	{', '	a = 1;', '	{', '		b = 2;', '	}', '	c = 3;', '	d = 4;', '	}', '/* foo */'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et ts=4 sw=4
set cindent ts=4 sw=4
set cino=
call setline(1, ['a()', '{', '  do {', '    a = a +', '      a;', '  } while ( a );		/* add text under this line */', '    if ( a )', '      a;', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et ts=4 sw=4
set cindent ts=4 sw=4
set cino= com=
call setline(1, ['a()', '{', 'label1:', '            /* hmm */', '            // comment', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et ts=4 sw=4
set cindent ts=4 sw=4
call setline(1, ['/*', '  * A simple comment', '   */', '', '/*', '  ** A different comment', '   */'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et ts=4 sw=4
set cindent ts=4 sw=4
set cino=c0
call setline(1, ['void f()', '{', '', '	/*********', '  A comment.', '*********/', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et ts=4 sw=4
set cindent ts=4 sw=4
set cino=c0,C1
call setline(1, ['void f()', '{', '', '	/*********', '  A comment.', '*********/', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et ts=4 sw=4
set cindent ts=4 sw=4
set cino=
call setline(1, ['void f()', '{', '	c = c1 &&', '	(', '	c2 ||', '	c3', '	) && c4;', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et ts=4 sw=4
set cindent ts=4 sw=4
set cino=(s
call setline(1, ['void f()', '{', '	c = c1 &&', '	(', '	c2 ||', '	c3', '	) && c4;', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et ts=4 sw=4
set cindent ts=4 sw=4
set cino=(s,U1
call setline(1, ['void f()', '{', '	c = c1 &&', '	(', '	c2 ||', '	c3', '	) && c4;', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et ts=4 sw=4
set cindent ts=4 sw=4
set cino=(0
call setline(1, ['void f()', '{', '	if (   c1', '	&& (   c2', '	|| c3))', '	foo;', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et ts=4 sw=4
set cindent ts=4 sw=4
set cino=(0,w1
call setline(1, ['void f()', '{', '	if (   c1', '	&& (   c2', '	|| c3))', '	foo;', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et ts=4 sw=4
set cindent ts=4 sw=4
set cino=(s
call setline(1, ['void f()', '{', '	c = c1 && (', '	c2 ||', '	c3', '	) && c4;', '	if (', '	c1 && c2', '	)', '	foo;', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et ts=4 sw=4
set cindent ts=4 sw=4
set cino=(s,m1
call setline(1, ['void f()', '{', '	c = c1 && (', '	c2 ||', '	c3', '	) && c4;', '	if (', '	c1 && c2', '	)', '	foo;', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et ts=4 sw=4
set cindent ts=4 sw=4
set cino=b1
call setline(1, ['void f()', '{', '	switch (x)', '	{', '		case 1:', '			a = b;', '			break;', '		default:', '			a = 0;', '			break;', '	}', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et ts=4 sw=4
set cindent ts=4 sw=4
set cino=(0,W5
call setline(1, ['void f()', '{', '	invokeme(', '	argu,', '	ment);', '	invokeme(', '	argu,', '	ment', '	);', '	invokeme(argu,', '	ment', '	);', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et ts=4 sw=4
set cindent ts=4 sw=4
set cino=/6
call setline(1, ['void f()', '{', '	statement;', '		// comment 1', '	// comment 2', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et ts=4 sw=4
set cindent ts=4 sw=4
set cino=
call setline(1, ['void f()', '{', '	statement;', '	   // comment 1', '	// comment 2', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et ts=4 sw=4
set cindent ts=4 sw=4
set cino=g0
call setline(1, ['class CAbc', '{', '   int Test() { return FALSE; }', '', 'public: // comment', '   void testfall();', 'protected:', '   void testfall();', '};'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et ts=4 sw=4
set cindent ts=4 sw=4
set cino=(0,gs,hs
call setline(1, ['class Foo : public Bar', '{', 'public:', 'virtual void method1(void) = 0;', 'virtual void method2(int arg1,', 'int arg2,', 'int arg3) = 0;', '};'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et ts=4 sw=4
set cindent ts=4 sw=4
set cino=+20
call setline(1, ['	void', 'foo()', '{', '	if (a)', '	{', '	} else', '		asdf;', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et ts=4 sw=4
set cindent ts=4 sw=4
set cino=(0,W2s
call setline(1, ['', '{', '   averylongfunctionnamelongfunctionnameaverylongfunctionname()->asd(', '         asdasdf,', '         func(asdf,', '              asdfadsf),', '         asdfasdf', '         );', '', '   /* those are ugly, but consequent */', '', '   func()->asd(asdasdf,', '               averylongfunctionname(', '                     abc,', '                     dec)->averylongfunctionname(', '                           asdfadsf,', '                           asdfasdf,', '                           asdfasdf,', '                           ),', '               func(asdfadf,', '                    asdfasdf', '                   ),', '               asdasdf', '              );', '', '   averylongfunctionnameaverylongfunctionnameavery()->asd(fasdf(', '               abc,', '               dec)->asdfasdfasdf(', '                     asdfadsf,', '                     asdfasdf,', '                     asdfasdf,', '                     ),', '         func(asdfadf,', '              asdfasdf),', '         asdasdf', '         );', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et ts=4 sw=4
set cindent ts=4 sw=4
set cino=M1
call setline(1, ['int main ()', '{', '	if (cond1 &&', '			cond2', '			)', '		foo;', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et ts=4 sw=4
set cindent ts=4 sw=4
set cino=(0,ts
call setline(1, ['void func(int a', '#if defined(FOO)', '		  , int b', '		  , int c', '#endif', '		 )', '{', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et ts=4 sw=4
set cindent ts=4 sw=4
set cino=(0
call setline(1, ['', 'void', 'func(int a', '#if defined(FOO)', '		  , int b', '		  , int c', '#endif', '		 )', '{', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et ts=4 sw=4
set cindent ts=4 sw=4
call setline(1, ['void func(void)', '{', '	if(x==y)', '		if(y==z)', '			foo=1;', '		else { bar=1;', '			baz=2;', '		}', '	printf("Foo!\n");', '}', '', 'void func1(void)', '{', '	char* tab[] = {"foo", "bar",', '		"baz", "quux",', '			"this line used", "to be indented incorrectly"};', '	foo();', '}', '', 'void func2(void)', '{', '	int tab[] =', '	{1, 2,', '		3, 4,', '		5, 6};', '', '		printf("This line used to be indented incorrectly.\n");', '}', '', 'int foo[]', '#ifdef BAR', '', '= { 1, 2, 3,', '	4, 5, 6 }', '', '#endif', ';', '	int baz;', '', 'void func3(void)', '{', '	int tab[] = {', '	1, 2,', '	3, 4,', '	5, 6};', '', 'printf("Don''t you dare indent this line incorrectly!\n");', '}', '', 'void', 'func4(a, b,', '		c)', 'int a;', 'int b;', 'int c;', '{', '}', '', 'void', 'func5(', '		int a,', '		int b)', '{', '}', '', 'void', 'func6(', '		int a)', '{', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et ts=4 sw=4
set cindent ts=4 sw=4
set cino+=l1
call setline(1, ['void func(void)', '{', '	int tab[] =', '	{', '		1, 2, 3,', '		4, 5, 6};', '', '	printf("Indent this line correctly!\n");', '', '	switch (foo)', '	{', '		case bar:', '			printf("bar");', '			break;', '		case baz: {', '			printf("baz");', '			break;', '		}', '		case quux:', 'printf("But don''t break the indentation of this instruction\n");', 'break;', '	}', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et ts=4 sw=4
set cindent ts=4 sw=4
call setline(1, ['void func(void)', '{', '	cout << "a"', '	<< "b"', '	<< ") :"', '	<< "c";', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et ts=4 sw=4
set cindent ts=4 sw=4
call setline(1, ['void func(void)', '{', '	/*', '	 * This is a comment.', '	 */', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et ts=4 sw=4
set cindent ts=4 sw=4
call setline(1, ['void func(void)', '{', '	for (int i = 0; i < 10; ++i)', '		if (i & 1) {', '			foo(1);', '		} else', '			foo(0);', 'baz();', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et ts=4 sw=4
set cindent ts=4 sw=4
set cino=k2s,(0
call setline(1, ['void func(void)', '{', '	if (condition1', '	&& condition2)', '	action();', '	function(argument1', '	&& argument2);', '', '	if (c1 && (c2 ||', '	c3))', '	foo;', '	if (c1 &&', '	(c2 || c3))', '	{', '	}', '', '	if (   c1', '	&& (      c2', '	|| c3))', '	foo;', '	func( c1', '	&& (     c2', '	|| c3))', '	foo;', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et ts=4 sw=4
set cindent ts=4 sw=4
set cino=k2s,(s
call setline(1, ['void func(void)', '{', '	if (condition1', '	&& condition2)', '	action();', '	function(argument1', '	&& argument2);', '', '	if (c1 && (c2 ||', '	c3))', '	foo;', '	if (c1 &&', '	(c2 || c3))', '	{', '	}', '', '	if (   c1', '	&& (      c2', '	|| c3))', '	foo;', '	func(   c1', '	&& (      c2', '	|| c3))', '	foo;', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et ts=4 sw=4
set cindent ts=4 sw=4
set cino=k2s,(s,U1
call setline(1, ['void func(void)', '{', '	if (condition1', '	&& condition2)', '	action();', '	function(argument1', '	&& argument2);', '', '	if (c1 && (c2 ||', '	c3))', '	foo;', '	if (c1 &&', '	(c2 || c3))', '	{', '	}', '	if (c123456789', '	&& (c22345', '	|| c3))', '	printf("foo\n");', '', '	c = c1 &&', '	(', '	c2 ||', '	c3', '	) && c4;', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et ts=4 sw=4
set cindent ts=4 sw=4
set cino=k2s,(0,W4
call setline(1, ['void func(void)', '{', '	if (condition1', '	&& condition2)', '	action();', '	function(argument1', '	&& argument2);', '', '	if (c1 && (c2 ||', '	c3))', '	foo;', '	if (c1 &&', '	(c2 || c3))', '	{', '	}', '	if (c123456789', '	&& (c22345', '	|| c3))', '	printf("foo\n");', '', '	if (   c1', '	&& (   c2', '	|| c3))', '	foo;', '', '	a_long_line(', '	argument,', '	argument);', '	a_short_line(argument,', '	argument);', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et ts=4 sw=4
set cindent ts=4 sw=4
set cino=k2s,u2
call setline(1, ['void func(void)', '{', '	if (condition1', '	&& condition2)', '	action();', '	function(argument1', '	&& argument2);', '', '	if (c1 && (c2 ||', '	c3))', '	foo;', '	if (c1 &&', '	(c2 || c3))', '	{', '	}', '	if (c123456789', '	&& (c22345', '	|| c3))', '	printf("foo\n");', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et ts=4 sw=4
set cindent ts=4 sw=4
set cino=k2s,(0,w1
call setline(1, ['void func(void)', '{', '	if (condition1', '	&& condition2)', '	action();', '	function(argument1', '	&& argument2);', '', '	if (c1 && (c2 ||', '	c3))', '	foo;', '	if (c1 &&', '	(c2 || c3))', '	{', '	}', '	if (c123456789', '	&& (c22345', '	|| c3))', '	printf("foo\n");', '', '	if (   c1', '	&& (      c2', '	|| c3))', '	foo;', '	func(   c1', '	&& (      c2', '	|| c3))', '	foo;', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et ts=4 sw=4
set cindent ts=4 sw=4
set cino=k2,(s
call setline(1, ['void func(void)', '{', '	if (condition1', '	  && condition2)', '		action();', '	function(argument1', '		&& argument2);', '', '	if (c1 && (c2 ||', '		  c3))', '		foo;', '	if (c1 &&', '	  (c2 || c3))', '	{', '	}', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et ts=4 sw=4
set cindent ts=4 sw=4
set cino=j1,J1
call setline(1, ['JSSTART', 'var bar = {', 'foo: {', 'that: this,', 'some: ok,', '},', '"bar":{', 'a : 2,', 'b: "123abc",', 'x: 4,', '"y": 5', '}', '}', 'JSEND'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et ts=4 sw=4
set cindent ts=4 sw=4
set cino=j1,J1
call setline(1, ['JSSTART', 'var foo = [', '1,', '2,', '3', '];', 'JSEND'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et ts=4 sw=4
set cindent ts=4 sw=4
set cino=j1,J1
call setline(1, ['JSSTART', 'function bar() {', 'var foo = [', '1,', '2,', '3', '];', '}', 'JSEND'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et ts=4 sw=4
set cindent ts=4 sw=4
set cino=j1,J1
call setline(1, ['JSSTART', '(function($){', '', 'if (cond &&', 'cond) {', 'stmt;', '}', 'window.something.left =', '(width - 50 + offset) + "px";', 'var class_name=''myclass'';', '', 'function private_method() {', '}', '', 'var public_method={', 'method: function(options,args){', 'private_method();', '}', '}', '', 'function init(options) {', '', '$(this).data(class_name+''_public'',$.extend({},{', 'foo: ''bar'',', 'bar: 2,', 'foobar: [', '1,', '2,', '3', '],', 'callback: function(){', 'return true;', '}', '}, options||{}));', '}', '', '$.fn[class_name]=function() {', '', 'var _arguments=arguments;', 'return this.each(function(){', '', 'var options=$(this).data(class_name+''_public'');', 'if (!options) {', 'init.apply(this,_arguments);', '', '} else {', 'var method=public_method[_arguments[0]];', '', 'if (typeof(method)!=''function'') {', 'console.log(class_name+'' has no method "''+_arguments[0]+''"'');', 'return false;', '}', '_arguments[0]=options;', 'method.apply(this,_arguments);', '}', '});', '}', '', '})(jQuery);', 'JSEND'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et ts=4 sw=4
set cindent ts=4 sw=4
set cino=j1,J1
call setline(1, ['JSSTART', 'function init(options) {', '$(this).data(class_name+''_public'',$.extend({},{', 'foo: ''bar'',', 'bar: 2,', 'foobar: [', '1,', '2,', '3', '],', 'callback: function(){', 'return true;', '}', '}, options||{}));', '}', 'JSEND'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et ts=4 sw=4
set cindent ts=4 sw=4
set cino=j1,J1
call setline(1, ['JSSTART', '(function($){', 'function init(options) {', '$(this).data(class_name+''_public'',$.extend({},{', 'foo: ''bar'',', 'bar: 2,', 'foobar: [', '1,', '2,', '3', '],', 'callback: function(){', 'return true;', '}', '}, options||{}));', '}', '})(jQuery);', 'JSEND'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et ts=4 sw=4
set cindent ts=4 sw=4
call setline(1, ['/* start of define */', '{', '}', '#define AAA \', 'BBB\', 'CCC', '', '#define CNT \', '1 + \', '2 + \', '4', '/* end of define */'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et ts=4 sw=4
set cindent ts=4 sw=4
call setline(1, ['{', '	a = second/*bug*/*line;', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et ts=4 sw=4
set cindent ts=4 sw=4
set cino=g0
set cinsd+=public\ slots,signals
call setline(1, ['class Foo', '{', 'public:', 'virtual void foo() = 0;', 'public slots:', 'void onBar();', 'signals:', 'void baz();', 'private:', 'int x;', '};'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et ts=4 sw=4
set cindent ts=4 sw=4
set cino=Ps
call setline(1, ['{', '#pragma omp parallel', '{', '#pragma omp task', 'foo();', '# pragma omp taskwait', '}', '}'])
normal! gg=G
echo St()
