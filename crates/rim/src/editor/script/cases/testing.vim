echo assert_equal(1, 1)
echo v:errors
"---
echo assert_equal(1, 1, 'msg')
echo v:errors
"---
echo assert_notequal(1, 1)
echo v:errors
"---
echo assert_notequal(1, 1, 'msg')
echo v:errors
"---
echo assert_equal(1, 2)
echo v:errors
"---
echo assert_equal(1, 2, 'msg')
echo v:errors
"---
echo assert_notequal(1, 2)
echo v:errors
"---
echo assert_notequal(1, 2, 'msg')
echo v:errors
"---
echo assert_equal('a', 'a')
echo v:errors
"---
echo assert_equal('a', 'a', 'msg')
echo v:errors
"---
echo assert_notequal('a', 'a')
echo v:errors
"---
echo assert_notequal('a', 'a', 'msg')
echo v:errors
"---
echo assert_equal('a', 'b')
echo v:errors
"---
echo assert_equal('a', 'b', 'msg')
echo v:errors
"---
echo assert_notequal('a', 'b')
echo v:errors
"---
echo assert_notequal('a', 'b', 'msg')
echo v:errors
"---
echo assert_equal(1, '1')
echo v:errors
"---
echo assert_equal(1, '1', 'msg')
echo v:errors
"---
echo assert_notequal(1, '1')
echo v:errors
"---
echo assert_notequal(1, '1', 'msg')
echo v:errors
"---
echo assert_equal([1, 2], [1, 3])
echo v:errors
"---
echo assert_equal([1, 2], [1, 3], 'msg')
echo v:errors
"---
echo assert_notequal([1, 2], [1, 3])
echo v:errors
"---
echo assert_notequal([1, 2], [1, 3], 'msg')
echo v:errors
"---
echo assert_equal({'a': 1, 'b': 2}, {'a': 1, 'b': 3})
echo v:errors
"---
echo assert_equal({'a': 1, 'b': 2}, {'a': 1, 'b': 3}, 'msg')
echo v:errors
"---
echo assert_notequal({'a': 1, 'b': 2}, {'a': 1, 'b': 3})
echo v:errors
"---
echo assert_notequal({'a': 1, 'b': 2}, {'a': 1, 'b': 3}, 'msg')
echo v:errors
"---
echo assert_equal({'a': 1, 'b': 2, 'c': 3}, {'a': 1, 'b': 2, 'c': 3, 'd': 4})
echo v:errors
"---
echo assert_equal({'a': 1, 'b': 2, 'c': 3}, {'a': 1, 'b': 2, 'c': 3, 'd': 4}, 'msg')
echo v:errors
"---
echo assert_notequal({'a': 1, 'b': 2, 'c': 3}, {'a': 1, 'b': 2, 'c': 3, 'd': 4})
echo v:errors
"---
echo assert_notequal({'a': 1, 'b': 2, 'c': 3}, {'a': 1, 'b': 2, 'c': 3, 'd': 4}, 'msg')
echo v:errors
"---
echo assert_equal({'a': 1}, {'b': 1})
echo v:errors
"---
echo assert_equal({'a': 1}, {'b': 1}, 'msg')
echo v:errors
"---
echo assert_notequal({'a': 1}, {'b': 1})
echo v:errors
"---
echo assert_notequal({'a': 1}, {'b': 1}, 'msg')
echo v:errors
"---
echo assert_equal({'a': 1, 'b': 2}, {'a': 1, 'b': 2})
echo v:errors
"---
echo assert_equal({'a': 1, 'b': 2}, {'a': 1, 'b': 2}, 'msg')
echo v:errors
"---
echo assert_notequal({'a': 1, 'b': 2}, {'a': 1, 'b': 2})
echo v:errors
"---
echo assert_notequal({'a': 1, 'b': 2}, {'a': 1, 'b': 2}, 'msg')
echo v:errors
"---
echo assert_equal(1.5, 1.5)
echo v:errors
"---
echo assert_equal(1.5, 1.5, 'msg')
echo v:errors
"---
echo assert_notequal(1.5, 1.5)
echo v:errors
"---
echo assert_notequal(1.5, 1.5, 'msg')
echo v:errors
"---
echo assert_equal(1.5, 2)
echo v:errors
"---
echo assert_equal(1.5, 2, 'msg')
echo v:errors
"---
echo assert_notequal(1.5, 2)
echo v:errors
"---
echo assert_notequal(1.5, 2, 'msg')
echo v:errors
"---
echo assert_equal(v:true, 1)
echo v:errors
"---
echo assert_equal(v:true, 1, 'msg')
echo v:errors
"---
echo assert_notequal(v:true, 1)
echo v:errors
"---
echo assert_notequal(v:true, 1, 'msg')
echo v:errors
"---
echo assert_equal(v:null, v:none)
echo v:errors
"---
echo assert_equal(v:null, v:none, 'msg')
echo v:errors
"---
echo assert_notequal(v:null, v:none)
echo v:errors
"---
echo assert_notequal(v:null, v:none, 'msg')
echo v:errors
"---
echo assert_equal('x', repeat('a', 30))
echo v:errors
"---
echo assert_equal('x', repeat('a', 30), 'msg')
echo v:errors
"---
echo assert_notequal('x', repeat('a', 30))
echo v:errors
"---
echo assert_notequal('x', repeat('a', 30), 'msg')
echo v:errors
"---
echo assert_equal(repeat('ab', 30), repeat('a', 21) .. 'b')
echo v:errors
"---
echo assert_equal(repeat('ab', 30), repeat('a', 21) .. 'b', 'msg')
echo v:errors
"---
echo assert_notequal(repeat('ab', 30), repeat('a', 21) .. 'b')
echo v:errors
"---
echo assert_notequal(repeat('ab', 30), repeat('a', 21) .. 'b', 'msg')
echo v:errors
"---
echo assert_equal("a\nb\tc\rd\x1be\x7f\\", 'x')
echo v:errors
"---
echo assert_equal("a\nb\tc\rd\x1be\x7f\\", 'x', 'msg')
echo v:errors
"---
echo assert_notequal("a\nb\tc\rd\x1be\x7f\\", 'x')
echo v:errors
"---
echo assert_notequal("a\nb\tc\rd\x1be\x7f\\", 'x', 'msg')
echo v:errors
"---
echo assert_equal('é', 'è')
echo v:errors
"---
echo assert_equal('é', 'è', 'msg')
echo v:errors
"---
echo assert_notequal('é', 'è')
echo v:errors
"---
echo assert_notequal('é', 'è', 'msg')
echo v:errors
"---
echo assert_equal([{'a': 1}], [{'a': 2}])
echo v:errors
"---
echo assert_equal([{'a': 1}], [{'a': 2}], 'msg')
echo v:errors
"---
echo assert_notequal([{'a': 1}], [{'a': 2}])
echo v:errors
"---
echo assert_notequal([{'a': 1}], [{'a': 2}], 'msg')
echo v:errors
"---
echo assert_equal(function('len'), function('abs'))
echo v:errors
"---
echo assert_equal(function('len'), function('abs'), 'msg')
echo v:errors
"---
echo assert_notequal(function('len'), function('abs'))
echo v:errors
"---
echo assert_notequal(function('len'), function('abs'), 'msg')
echo v:errors
"---
echo assert_equal(1, 2, '')
echo v:errors
"---
echo assert_equal(1, 2, [1, 'x'])
echo v:errors
"---
echo assert_equal(1, 2, 42)
echo v:errors
"---
echo assert_equal(1)
echo v:errors
"---
echo assert_equal(1, 2, 3, 4)
echo v:errors
"---
func F()
  call assert_equal(1, 2)
  call assert_true(0)
endfunc
call F()
echo v:errors
"---
func G()
  call assert_equal(1, 2)
endfunc
func F()
  call G()
endfunc
call F()
echo v:errors
"---
let x = 1

call assert_equal(1, 2)
echo v:errors
"---
let v:errors = 'x'
call assert_equal(1, 2)
echo v:errors
"---
call assert_equal(1, 2)
call assert_equal(3, 4)
echo len(v:errors) v:errors
"---
echo assert_true(1)
echo v:errors
"---
echo assert_false(1)
echo v:errors
"---
echo assert_true(0)
echo v:errors
"---
echo assert_false(0)
echo v:errors
"---
echo assert_true(2)
echo v:errors
"---
echo assert_false(2)
echo v:errors
"---
echo assert_true(-1)
echo v:errors
"---
echo assert_false(-1)
echo v:errors
"---
echo assert_true(v:true)
echo v:errors
"---
echo assert_false(v:true)
echo v:errors
"---
echo assert_true(v:false)
echo v:errors
"---
echo assert_false(v:false)
echo v:errors
"---
echo assert_true('1')
echo v:errors
"---
echo assert_false('1')
echo v:errors
"---
echo assert_true('x')
echo v:errors
"---
echo assert_false('x')
echo v:errors
"---
echo assert_true(1.0)
echo v:errors
"---
echo assert_false(1.0)
echo v:errors
"---
echo assert_true([])
echo v:errors
"---
echo assert_false([])
echo v:errors
"---
echo assert_true(v:null)
echo v:errors
"---
echo assert_false(v:null)
echo v:errors
"---
echo assert_true(0, 'my msg')
echo v:errors
"---
echo assert_false(1, 'my msg')
echo v:errors
"---
echo assert_inrange(1, 3, 2)
echo v:errors
"---
echo assert_inrange(1, 3, 4)
echo v:errors
"---
echo assert_inrange(1, 3, 0)
echo v:errors
"---
echo assert_inrange(1, 3, 1)
echo v:errors
"---
echo assert_inrange(1, 3, 3)
echo v:errors
"---
echo assert_inrange(1.0, 3.0, 2.0)
echo v:errors
"---
echo assert_inrange(1.0, 3, 5)
echo v:errors
"---
echo assert_inrange(1, 3.5, 4)
echo v:errors
"---
echo assert_inrange(0.1, 0.2, 0.25)
echo v:errors
"---
echo assert_inrange(1e10, 2e10, 3e10)
echo v:errors
"---
echo assert_inrange(1, 3, 4, 'msg')
echo v:errors
"---
echo assert_inrange('1', 3, 2)
echo v:errors
"---
echo assert_inrange(1, [], 2)
echo v:errors
"---
echo assert_inrange(1, 3, 'x')
echo v:errors
"---
echo assert_inrange(1, 3, 4, 5)
echo v:errors
"---
echo assert_inrange(-5, -1, 0)
echo v:errors
"---
echo assert_match('^a', 'abc')
echo v:errors
"---
echo assert_notmatch('^a', 'abc')
echo v:errors
"---
echo assert_match('^b', 'abc')
echo v:errors
"---
echo assert_notmatch('^b', 'abc')
echo v:errors
"---
echo assert_match('b', 'abc')
echo v:errors
"---
echo assert_notmatch('b', 'abc')
echo v:errors
"---
echo assert_match('a.c', 'abc')
echo v:errors
"---
echo assert_notmatch('a.c', 'abc')
echo v:errors
"---
echo assert_match('^a', 'abc', 'msg')
echo v:errors
"---
echo assert_notmatch('^a', 'abc', 'msg')
echo v:errors
"---
echo assert_match('A', 'abc')
echo v:errors
"---
echo assert_notmatch('A', 'abc')
echo v:errors
"---
echo assert_match(1, '1')
echo v:errors
"---
echo assert_notmatch(1, '1')
echo v:errors
"---
echo assert_match('1', 1)
echo v:errors
"---
echo assert_notmatch('1', 1)
echo v:errors
"---
echo assert_match([], 'a')
echo v:errors
"---
echo assert_notmatch([], 'a')
echo v:errors
"---
echo assert_report('hello')
echo v:errors
"---
echo assert_report(42)
echo v:errors
"---
func F()
  call assert_report('in f')
endfunc
call F()
echo v:errors
"---
echo assert_exception('x')
echo v:errors
"---
try
  throw 'boom'
catch
  echo assert_exception('boom')
  echo assert_exception('oo')
  echo assert_exception('bang')
  echo assert_exception('bang', 'msg')
endtry
echo v:errors
"---
try
  call nosuch()
catch
  echo assert_exception('E117:')
  echo assert_exception('E118:')
endtry
echo v:errors
"---
echo assert_fails('call nosuch()')
echo v:errors
"---
echo assert_fails('let x = 1')
echo v:errors
"---
echo assert_fails('call nosuch()', 'E117:')
echo v:errors
"---
echo assert_fails('call nosuch()', 'E118:')
echo v:errors
"---
echo assert_fails('call nosuch()', 'E118:', 'msg')
echo v:errors
"---
echo assert_fails('call nosuch()', ['E117:'])
echo v:errors
"---
echo assert_fails('call nosuch()', ['E118:'])
echo v:errors
"---
echo assert_fails('call nosuch()', ['E117:', 'E117:'])
echo v:errors
"---
echo assert_fails('call nosuch()', ['E117:', 'E118:'])
echo v:errors
"---
echo assert_fails('call nosuch()', [])
echo v:errors
"---
echo assert_fails('call nosuch()', ['a', 'b', 'c'])
echo v:errors
"---
echo assert_fails('call nosuch()', 42)
echo v:errors
"---
echo assert_fails('call nosuch()', {})
echo v:errors
"---
echo assert_fails('call nosuch()', 'E117:', 'msg', 1)
echo v:errors
"---
echo assert_fails('call nosuch()', 'E117:', 'msg', 0)
echo v:errors
"---
echo assert_fails('call nosuch()', 'E117:', 'msg', -1)
echo v:errors
"---
echo assert_fails('call nosuch()', 'E117:', 'msg', 'x')
echo v:errors
"---
echo assert_fails('call nosuch()', 'E117:', 'msg', -1, 'x')
echo v:errors
"---
echo assert_fails('call nosuch()', 'E117:', 'msg', -1, '')
echo v:errors
"---
echo assert_fails('call nosuch()', 'E117:', 'msg', -1, 1)
echo v:errors
"---
echo assert_fails('throw "oops"')
echo v:errors
"---
echo assert_fails('throw "oops"', 'oops')
echo v:errors
"---
echo assert_fails('echoerr "bad"')
echo v:errors
"---
echo assert_fails('echoerr "bad"', 'bad')
echo v:errors
"---
echo assert_fails('let x = 1', 'E1', 'my msg')
echo v:errors
"---
echo assert_fails('call nosuch() | call other()', ['E117: Unknown function: nosuch', 'other'])
echo v:errors
"---
echo assert_fails('call nosuch() | call other()', ['E117:', 'nosuch'])
echo v:errors
"---
echo assert_fails([])
echo v:errors
"---
echo assert_fails('xyz', 'y', 'z', 1)
echo v:errors
"---
echo assert_fails('let x = 1', ['^E'])
echo v:errors
"---
echo assert_fails(42)
echo v:errors
"---
echo assert_fails('call nosuch()')
echo v:errmsg
echo v:errors
"---
func F()
  call nosuch()
endfunc
echo assert_fails('call F()', 'E117:', '', 2, 'F')
echo v:errors
"---
func F()
  call nosuch()
endfunc
echo assert_fails('call F()', 'E117:', '', 1)
echo v:errors
"---
func F()
  call nosuch()
endfunc
echo assert_fails('call F()', 'E117:', '', -1, 'G')
echo v:errors
"---
func F()
  call nosuch()
endfunc
echo assert_fails('call F()', 'E117:', '', -1, 'function F')
echo v:errors
"---
try
  echo assert_fails('call nosuch()', 'E117:')
catch
  echo 'caught' v:exception
endtry
echo v:errors
"---
try
  echo assert_fails('throw "x"')
catch
  echo 'caught' v:exception
endtry
echo v:errors
"---
func F() abort
  echo assert_fails('call nosuch()')
  echo 'after'
endfunc
call F()
echo v:errors
"---
echo assert_fails('call nosuch()')
echo 'next'
"---
silent! echo assert_fails('call nosuch()', 'E117')
echo v:errors
"---
echo assert_beeps('normal h')
echo v:errors
"---
echo assert_beeps('normal l')
echo v:errors
"---
echo assert_beeps('let x = 1')
echo v:errors
"---
echo assert_beeps('call nosuch()')
echo v:errors
"---
echo assert_beeps('normal! 0h')
echo v:errors
"---
echo assert_nobeep('normal h')
echo v:errors
"---
echo assert_nobeep('normal l')
echo v:errors
"---
echo assert_nobeep('let x = 1')
echo v:errors
"---
echo assert_nobeep('call nosuch()')
echo v:errors
"---
echo assert_nobeep('normal! 0h')
echo v:errors
"---
call writefile(['a', 'b'], 'f1')
call writefile(['a', 'b'], 'f2')
echo assert_equalfile('f1', 'f2')
echo v:errors
"---
call writefile(['a', 'b'], 'f1')
call writefile(['a', 'c'], 'f2')
echo assert_equalfile('f1', 'f2')
echo v:errors
"---
call writefile(['a', 'bxyz'], 'f1')
call writefile(['a', 'bxzz'], 'f2')
echo assert_equalfile('f1', 'f2', 'msg')
echo v:errors
"---
call writefile(['a'], 'f1')
call writefile(['a', 'b'], 'f2')
echo assert_equalfile('f1', 'f2')
echo v:errors
"---
call writefile(['a', 'b'], 'f1')
call writefile(['a'], 'f2')
echo assert_equalfile('f1', 'f2')
echo v:errors
"---
call writefile(['a'], 'f1')
echo assert_equalfile('f1', 'nosuch')
echo v:errors
"---
call writefile(['a'], 'f1')
echo assert_equalfile('nosuch', 'f1')
echo v:errors
"---
call writefile([repeat('x', 250) .. 'a'], 'f1')
call writefile([repeat('x', 250) .. 'b'], 'f2')
echo assert_equalfile('f1', 'f2')
echo v:errors
"---
call writefile([repeat('x', 150) .. 'a'], 'f1')
call writefile([repeat('x', 150) .. 'b'], 'f2')
echo assert_equalfile('f1', 'f2')
echo v:errors
"---
call writefile(['ab'], 'f1')
call writefile(['ab'], 'f2', 'b')
echo assert_equalfile('f1', 'f2')
echo v:errors
"---
echo assert_equalfile([], 'f2')
echo v:errors
