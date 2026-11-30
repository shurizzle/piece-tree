echo json_encode(0)
"---
echo string(msgpackdump([0], 'B'))
"---
echo string(msgpackdump([0], 'B'))
"---
echo json_encode(1)
"---
echo string(msgpackdump([1], 'B'))
"---
echo string(msgpackdump([1], 'B'))
"---
echo json_encode(-1)
"---
echo string(msgpackdump([-1], 'B'))
"---
echo string(msgpackdump([-1], 'B'))
"---
echo json_encode(255)
"---
echo string(msgpackdump([255], 'B'))
"---
echo string(msgpackdump([255], 'B'))
"---
echo json_encode(256)
"---
echo string(msgpackdump([256], 'B'))
"---
echo string(msgpackdump([256], 'B'))
"---
echo json_encode(65535)
"---
echo string(msgpackdump([65535], 'B'))
"---
echo string(msgpackdump([65535], 'B'))
"---
echo json_encode(65536)
"---
echo string(msgpackdump([65536], 'B'))
"---
echo string(msgpackdump([65536], 'B'))
"---
echo json_encode(4294967295)
"---
echo string(msgpackdump([4294967295], 'B'))
"---
echo string(msgpackdump([4294967295], 'B'))
"---
echo json_encode(4294967296)
"---
echo string(msgpackdump([4294967296], 'B'))
"---
echo string(msgpackdump([4294967296], 'B'))
"---
echo json_encode(9223372036854775807)
"---
echo string(msgpackdump([9223372036854775807], 'B'))
"---
echo string(msgpackdump([9223372036854775807], 'B'))
"---
echo json_encode(-9223372036854775807-1)
"---
echo string(msgpackdump([-9223372036854775807-1], 'B'))
"---
echo string(msgpackdump([-9223372036854775807-1], 'B'))
"---
echo json_encode(-32)
"---
echo string(msgpackdump([-32], 'B'))
"---
echo string(msgpackdump([-32], 'B'))
"---
echo json_encode(-33)
"---
echo string(msgpackdump([-33], 'B'))
"---
echo string(msgpackdump([-33], 'B'))
"---
echo json_encode(-128)
"---
echo string(msgpackdump([-128], 'B'))
"---
echo string(msgpackdump([-128], 'B'))
"---
echo json_encode(-129)
"---
echo string(msgpackdump([-129], 'B'))
"---
echo string(msgpackdump([-129], 'B'))
"---
echo json_encode(-32768)
"---
echo string(msgpackdump([-32768], 'B'))
"---
echo string(msgpackdump([-32768], 'B'))
"---
echo json_encode(-32769)
"---
echo string(msgpackdump([-32769], 'B'))
"---
echo string(msgpackdump([-32769], 'B'))
"---
echo json_encode(-2147483648)
"---
echo string(msgpackdump([-2147483648], 'B'))
"---
echo string(msgpackdump([-2147483648], 'B'))
"---
echo json_encode(-2147483649)
"---
echo string(msgpackdump([-2147483649], 'B'))
"---
echo string(msgpackdump([-2147483649], 'B'))
"---
echo json_encode(1.0)
"---
echo string(msgpackdump([1.0], 'B'))
"---
echo string(msgpackdump([1.0], 'B'))
"---
echo json_encode(0.1)
"---
echo string(msgpackdump([0.1], 'B'))
"---
echo string(msgpackdump([0.1], 'B'))
"---
echo json_encode(-0.0)
"---
echo string(msgpackdump([-0.0], 'B'))
"---
echo string(msgpackdump([-0.0], 'B'))
"---
echo json_encode(1.0e10)
"---
echo string(msgpackdump([1.0e10], 'B'))
"---
echo string(msgpackdump([1.0e10], 'B'))
"---
echo json_encode(1.5e-7)
"---
echo string(msgpackdump([1.5e-7], 'B'))
"---
echo string(msgpackdump([1.5e-7], 'B'))
"---
echo json_encode(1/0.0)
"---
echo string(msgpackdump([1/0.0], 'B'))
"---
echo string(msgpackdump([1/0.0], 'B'))
"---
echo json_encode(-1/0.0)
"---
echo string(msgpackdump([-1/0.0], 'B'))
"---
echo string(msgpackdump([-1/0.0], 'B'))
"---
echo json_encode(0.0/0.0)
"---
echo string(msgpackdump([0.0/0.0], 'B'))
"---
echo string(msgpackdump([0.0/0.0], 'B'))
"---
echo json_encode('')
"---
echo string(msgpackdump([''], 'B'))
"---
echo string(msgpackdump([''], 'B'))
"---
echo json_encode('a')
"---
echo string(msgpackdump(['a'], 'B'))
"---
echo string(msgpackdump(['a'], 'B'))
"---
echo json_encode('a\tb\nc\"d\\e/f')
"---
echo string(msgpackdump(['a\tb\nc\"d\\e/f'], 'B'))
"---
echo string(msgpackdump(['a\tb\nc\"d\\e/f'], 'B'))
"---
echo json_encode('é😀')
"---
echo string(msgpackdump(['é😀'], 'B'))
"---
echo string(msgpackdump(['é😀'], 'B'))
"---
echo json_encode('\x7f\x01\u200b')
"---
echo string(msgpackdump(['\x7f\x01\u200b'], 'B'))
"---
echo string(msgpackdump(['\x7f\x01\u200b'], 'B'))
"---
echo json_encode(repeat('x', 31))
"---
echo string(msgpackdump([repeat('x', 31)], 'B'))
"---
echo string(msgpackdump([repeat('x', 31)], 'B'))
"---
echo json_encode(repeat('x', 32))
"---
echo string(msgpackdump([repeat('x', 32)], 'B'))
"---
echo string(msgpackdump([repeat('x', 32)], 'B'))
"---
echo json_encode(repeat('x', 255))
"---
echo string(msgpackdump([repeat('x', 255)], 'B'))
"---
echo string(msgpackdump([repeat('x', 255)], 'B'))
"---
echo json_encode(repeat('x', 256))
"---
echo string(msgpackdump([repeat('x', 256)], 'B'))
"---
echo string(msgpackdump([repeat('x', 256)], 'B'))
"---
echo json_encode(repeat('x', 65536))
"---
echo string(msgpackdump([repeat('x', 65536)], 'B'))
"---
echo string(msgpackdump([repeat('x', 65536)], 'B'))
"---
echo json_encode(v:true)
"---
echo string(msgpackdump([v:true], 'B'))
"---
echo string(msgpackdump([v:true], 'B'))
"---
echo json_encode(v:false)
"---
echo string(msgpackdump([v:false], 'B'))
"---
echo string(msgpackdump([v:false], 'B'))
"---
echo json_encode(v:null)
"---
echo string(msgpackdump([v:null], 'B'))
"---
echo string(msgpackdump([v:null], 'B'))
"---
echo json_encode([])
"---
echo string(msgpackdump([[]], 'B'))
"---
echo string(msgpackdump([[]], 'B'))
"---
echo json_encode([1])
"---
echo string(msgpackdump([[1]], 'B'))
"---
echo string(msgpackdump([[1]], 'B'))
"---
echo json_encode([[],[[]]])
"---
echo string(msgpackdump([[[],[[]]]], 'B'))
"---
echo string(msgpackdump([[[],[[]]]], 'B'))
"---
echo json_encode([1,2.5,'a',v:true,v:null,{}])
"---
echo string(msgpackdump([[1,2.5,'a',v:true,v:null,{}]], 'B'))
"---
echo string(msgpackdump([[1,2.5,'a',v:true,v:null,{}]], 'B'))
"---
echo json_encode({})
"---
echo string(msgpackdump([{}], 'B'))
"---
echo string(msgpackdump([{}], 'B'))
"---
echo json_encode({'a':1})
"---
echo string(msgpackdump([{'a':1}], 'B'))
"---
echo string(msgpackdump([{'a':1}], 'B'))
"---
echo json_encode({'a':{'b':[1,{'c':2}]}})
"---
echo string(msgpackdump([{'a':{'b':[1,{'c':2}]}}], 'B'))
"---
echo string(msgpackdump([{'a':{'b':[1,{'c':2}]}}], 'B'))
"---
echo json_encode({'':1})
"---
echo string(msgpackdump([{'':1}], 'B'))
"---
echo string(msgpackdump([{'':1}], 'B'))
"---
echo json_encode({'a b':1})
"---
echo string(msgpackdump([{'a b':1}], 'B'))
"---
echo string(msgpackdump([{'a b':1}], 'B'))
"---
echo json_encode({'é':'ü'})
"---
echo string(msgpackdump([{'é':'ü'}], 'B'))
"---
echo string(msgpackdump([{'é':'ü'}], 'B'))
"---
echo json_encode(0z)
"---
echo string(msgpackdump([0z], 'B'))
"---
echo string(msgpackdump([0z], 'B'))
"---
echo json_encode(0z0102ff)
"---
echo string(msgpackdump([0z0102ff], 'B'))
"---
echo string(msgpackdump([0z0102ff], 'B'))
"---
echo json_encode(function('type'))
"---
echo string(msgpackdump([function('type')], 'B'))
"---
echo string(msgpackdump([function('type')], 'B'))
"---
echo json_encode(function('type', [1]))
"---
echo string(msgpackdump([function('type', [1])], 'B'))
"---
echo string(msgpackdump([function('type', [1])], 'B'))
"---
echo json_encode({'f': function('type')})
"---
echo string(msgpackdump([{'f': function('type')}], 'B'))
"---
echo string(msgpackdump([{'f': function('type')}], 'B'))
"---
echo json_encode([1, function('type')])
"---
echo string(msgpackdump([[1, function('type')]], 'B'))
"---
echo string(msgpackdump([[1, function('type')]], 'B'))
"---
echo json_encode([0z01, 0z])
"---
echo string(msgpackdump([[0z01, 0z]], 'B'))
"---
echo string(msgpackdump([[0z01, 0z]], 'B'))
"---
echo json_encode(range(16))
"---
echo string(msgpackdump([range(16)], 'B'))
"---
echo string(msgpackdump([range(16)], 'B'))
"---
echo json_encode(range(17))
"---
echo string(msgpackdump([range(17)], 'B'))
"---
echo string(msgpackdump([range(17)], 'B'))
"---
echo json_encode(range(70000))
"---
echo string(msgpackdump([range(70000)], 'B'))
"---
echo string(msgpackdump([range(70000)], 'B'))
"---
echo json_encode({'_TYPE': v:msgpack_types.nil, '_VAL': 0})
"---
echo string(msgpackdump([{'_TYPE': v:msgpack_types.nil, '_VAL': 0}], 'B'))
"---
echo json_encode({'_TYPE': v:msgpack_types.boolean, '_VAL': 1})
"---
echo string(msgpackdump([{'_TYPE': v:msgpack_types.boolean, '_VAL': 1}], 'B'))
"---
echo json_encode({'_TYPE': v:msgpack_types.boolean, '_VAL': 0})
"---
echo string(msgpackdump([{'_TYPE': v:msgpack_types.boolean, '_VAL': 0}], 'B'))
"---
echo json_encode({'_TYPE': v:msgpack_types.boolean, '_VAL': 'x'})
"---
echo string(msgpackdump([{'_TYPE': v:msgpack_types.boolean, '_VAL': 'x'}], 'B'))
"---
echo json_encode({'_TYPE': v:msgpack_types.integer, '_VAL': [1, 0, 0, 5]})
"---
echo string(msgpackdump([{'_TYPE': v:msgpack_types.integer, '_VAL': [1, 0, 0, 5]}], 'B'))
"---
echo json_encode({'_TYPE': v:msgpack_types.integer, '_VAL': [-1, 0, 0, 5]})
"---
echo string(msgpackdump([{'_TYPE': v:msgpack_types.integer, '_VAL': [-1, 0, 0, 5]}], 'B'))
"---
echo json_encode({'_TYPE': v:msgpack_types.integer, '_VAL': [1, 3, 2147483647, 2147483647]})
"---
echo string(msgpackdump([{'_TYPE': v:msgpack_types.integer, '_VAL': [1, 3, 2147483647, 2147483647]}], 'B'))
"---
echo json_encode({'_TYPE': v:msgpack_types.integer, '_VAL': [-1, 1, 0, 0]})
"---
echo string(msgpackdump([{'_TYPE': v:msgpack_types.integer, '_VAL': [-1, 1, 0, 0]}], 'B'))
"---
echo json_encode({'_TYPE': v:msgpack_types.integer, '_VAL': [0, 0, 0, 5]})
"---
echo string(msgpackdump([{'_TYPE': v:msgpack_types.integer, '_VAL': [0, 0, 0, 5]}], 'B'))
"---
echo json_encode({'_TYPE': v:msgpack_types.integer, '_VAL': [1, 0, 0]})
"---
echo string(msgpackdump([{'_TYPE': v:msgpack_types.integer, '_VAL': [1, 0, 0]}], 'B'))
"---
echo json_encode({'_TYPE': v:msgpack_types.integer, '_VAL': [1, -1, 0, 0]})
"---
echo string(msgpackdump([{'_TYPE': v:msgpack_types.integer, '_VAL': [1, -1, 0, 0]}], 'B'))
"---
echo json_encode({'_TYPE': v:msgpack_types.float, '_VAL': 1.5})
"---
echo string(msgpackdump([{'_TYPE': v:msgpack_types.float, '_VAL': 1.5}], 'B'))
"---
echo json_encode({'_TYPE': v:msgpack_types.float, '_VAL': 1})
"---
echo string(msgpackdump([{'_TYPE': v:msgpack_types.float, '_VAL': 1}], 'B'))
"---
echo json_encode({'_TYPE': v:msgpack_types.string, '_VAL': ['a','b']})
"---
echo string(msgpackdump([{'_TYPE': v:msgpack_types.string, '_VAL': ['a','b']}], 'B'))
"---
echo json_encode({'_TYPE': v:msgpack_types.string, '_VAL': ['a','']})
"---
echo string(msgpackdump([{'_TYPE': v:msgpack_types.string, '_VAL': ['a','']}], 'B'))
"---
echo json_encode({'_TYPE': v:msgpack_types.string, '_VAL': []})
"---
echo string(msgpackdump([{'_TYPE': v:msgpack_types.string, '_VAL': []}], 'B'))
"---
echo json_encode({'_TYPE': v:msgpack_types.string, '_VAL': [1]})
"---
echo string(msgpackdump([{'_TYPE': v:msgpack_types.string, '_VAL': [1]}], 'B'))
"---
echo json_encode({'_TYPE': v:msgpack_types.string, '_VAL': 'x'})
"---
echo string(msgpackdump([{'_TYPE': v:msgpack_types.string, '_VAL': 'x'}], 'B'))
"---
echo json_encode({'_TYPE': v:msgpack_types.array, '_VAL': [1,2]})
"---
echo string(msgpackdump([{'_TYPE': v:msgpack_types.array, '_VAL': [1,2]}], 'B'))
"---
echo json_encode({'_TYPE': v:msgpack_types.array, '_VAL': []})
"---
echo string(msgpackdump([{'_TYPE': v:msgpack_types.array, '_VAL': []}], 'B'))
"---
echo json_encode({'_TYPE': v:msgpack_types.array, '_VAL': 1})
"---
echo string(msgpackdump([{'_TYPE': v:msgpack_types.array, '_VAL': 1}], 'B'))
"---
echo json_encode({'_TYPE': v:msgpack_types.map, '_VAL': [['a',1],['b',2]]})
"---
echo string(msgpackdump([{'_TYPE': v:msgpack_types.map, '_VAL': [['a',1],['b',2]]}], 'B'))
"---
echo json_encode({'_TYPE': v:msgpack_types.map, '_VAL': [[1,2],[[],{}]]})
"---
echo string(msgpackdump([{'_TYPE': v:msgpack_types.map, '_VAL': [[1,2],[[],{}]]}], 'B'))
"---
echo json_encode({'_TYPE': v:msgpack_types.map, '_VAL': []})
"---
echo string(msgpackdump([{'_TYPE': v:msgpack_types.map, '_VAL': []}], 'B'))
"---
echo json_encode({'_TYPE': v:msgpack_types.map, '_VAL': [[1]]})
"---
echo string(msgpackdump([{'_TYPE': v:msgpack_types.map, '_VAL': [[1]]}], 'B'))
"---
echo json_encode({'_TYPE': v:msgpack_types.map, '_VAL': [{'_TYPE': v:msgpack_types.string, '_VAL': ['k']}, 1]})
"---
echo string(msgpackdump([{'_TYPE': v:msgpack_types.map, '_VAL': [{'_TYPE': v:msgpack_types.string, '_VAL': ['k']}, 1]}], 'B'))
"---
echo json_encode({'_TYPE': v:msgpack_types.map, '_VAL': [[1, function('type')]]})
"---
echo string(msgpackdump([{'_TYPE': v:msgpack_types.map, '_VAL': [[1, function('type')]]}], 'B'))
"---
echo json_encode({'_TYPE': v:msgpack_types.ext, '_VAL': [5, ['ab']]})
"---
echo string(msgpackdump([{'_TYPE': v:msgpack_types.ext, '_VAL': [5, ['ab']]}], 'B'))
"---
echo json_encode({'_TYPE': v:msgpack_types.ext, '_VAL': [200, ['ab']]})
"---
echo string(msgpackdump([{'_TYPE': v:msgpack_types.ext, '_VAL': [200, ['ab']]}], 'B'))
"---
echo json_encode({'_TYPE': v:msgpack_types.ext, '_VAL': [-129, ['ab']]})
"---
echo string(msgpackdump([{'_TYPE': v:msgpack_types.ext, '_VAL': [-129, ['ab']]}], 'B'))
"---
echo json_encode({'_TYPE': v:msgpack_types.ext, '_VAL': [1, ['a','b','c']]})
"---
echo string(msgpackdump([{'_TYPE': v:msgpack_types.ext, '_VAL': [1, ['a','b','c']]}], 'B'))
"---
echo json_encode({'_TYPE': v:msgpack_types.ext, '_VAL': [1, []]})
"---
echo string(msgpackdump([{'_TYPE': v:msgpack_types.ext, '_VAL': [1, []]}], 'B'))
"---
echo json_encode({'_TYPE': [], '_VAL': 1})
"---
echo string(msgpackdump([{'_TYPE': [], '_VAL': 1}], 'B'))
"---
echo json_encode({'_TYPE': v:msgpack_types.nil})
"---
echo string(msgpackdump([{'_TYPE': v:msgpack_types.nil}], 'B'))
"---
echo json_encode({'_TYPE': 1, '_VAL': 1})
"---
echo string(msgpackdump([{'_TYPE': 1, '_VAL': 1}], 'B'))
"---
echo json_encode([{'_TYPE': v:msgpack_types.nil, '_VAL': 0}, {'_TYPE': v:msgpack_types.float, '_VAL': 2.5}])
"---
echo string(msgpackdump([[{'_TYPE': v:msgpack_types.nil, '_VAL': 0}, {'_TYPE': v:msgpack_types.float, '_VAL': 2.5}]], 'B'))
"---
let l = []
call add(l, l)
echo json_encode(l)
"---
let l = [1]
call add(l, l)
echo json_encode(l)
"---
let d = {}
let d.a = d
echo json_encode(d)
"---
let l = []
call add(l, l)
echo string(msgpackdump([l], 'B'))
"---
let d = {}
let d.a = d
echo string(msgpackdump([d], 'B'))
"---
let l = [1, [2, function('type')]]
echo json_encode(l)
"---
let d = {'a': {'b': function('type')}}
echo json_encode(d)
"---
echo string(msgpackdump([1, function('type'), 3], 'B'))
"---
echo string(msgpackdump([1, [2, function('type')]], 'B'))
"---
echo string(msgpackdump([{'a': function('type')}], 'B'))
"---
echo string(msgpackdump([[1,2],[3]], 'B'))
"---
echo string(msgpackdump(1))
"---
echo string(msgpackdump({}))
"---
echo string(msgpackdump([], 'B'))
"---
echo string(msgpackdump([1], 'X'))
"---
echo string(msgpackdump([1], 1))
"---
echo string(msgpackdump([1], 'B', 3))
"---
echo json_encode()
"---
echo json_encode(1, 2)
"---
echo string(msgpackdump(["a\nb", 'c'], 'B'))
"---
echo string(msgpackdump([repeat('x', 3) . "\n"], 'B'))
"---
echo string(json_decode('1'))
"---
echo string(json_decode('-1'))
"---
echo string(json_decode('0'))
"---
echo string(json_decode('-0'))
"---
echo string(json_decode('01'))
"---
echo string(json_decode('1.5'))
"---
echo string(json_decode('1.'))
"---
echo string(json_decode('1e5'))
"---
echo string(json_decode('1E5'))
"---
echo string(json_decode('1e+5'))
"---
echo string(json_decode('1e'))
"---
echo string(json_decode('1e-'))
"---
echo string(json_decode('-'))
"---
echo string(json_decode('- 1'))
"---
echo string(json_decode('1.5e3'))
"---
echo string(json_decode('12345678901234567890'))
"---
echo string(json_decode('-12345678901234567890'))
"---
echo string(json_decode('1e400'))
"---
echo string(json_decode('"a"'))
"---
echo string(json_decode('""'))
"---
echo string(json_decode('"a\nb"'))
"---
echo string(json_decode('"\u00e9"'))
"---
echo string(json_decode('"\u0000"'))
"---
echo string(json_decode('"\u00"'))
"---
echo string(json_decode('"\uzzzz"'))
"---
echo string(json_decode('"\x"'))
"---
echo string(json_decode('"abc'))
"---
echo string(json_decode('"a\'))
"---
echo string(json_decode('"\/\b\f\r\t\\\""'))
"---
echo string(json_decode('"é😀"'))
"---
echo string(json_decode('true'))
"---
echo string(json_decode('false'))
"---
echo string(json_decode('null'))
"---
echo string(json_decode('tru'))
"---
echo string(json_decode('truee'))
"---
echo string(json_decode('nul'))
"---
echo string(json_decode('fals'))
"---
echo string(json_decode('True'))
"---
echo string(json_decode('[]'))
"---
echo string(json_decode('[1]'))
"---
echo string(json_decode('[1,2]'))
"---
echo string(json_decode('[1,]'))
"---
echo string(json_decode('[,1]'))
"---
echo string(json_decode('[1,,2]'))
"---
echo string(json_decode('[1 2]'))
"---
echo string(json_decode('[1:2]'))
"---
echo string(json_decode('['))
"---
echo string(json_decode(']'))
"---
echo string(json_decode('[]]'))
"---
echo string(json_decode('[[]'))
"---
echo string(json_decode('{'))
"---
echo string(json_decode('}'))
"---
echo string(json_decode('{}'))
"---
echo string(json_decode('{"a":1}'))
"---
echo string(json_decode('{"a":1,}'))
"---
echo string(json_decode('{"a"}'))
"---
echo string(json_decode('{"a":}'))
"---
echo string(json_decode('{"a"::1}'))
"---
echo string(json_decode('{"a":1 "b":2}'))
"---
echo string(json_decode('{1:2}'))
"---
echo string(json_decode('{"a":1,"a":2}'))
"---
echo string(json_decode('{"a":1,"b":2,"a":3}'))
"---
echo string(json_decode('{"\u0000":1}'))
"---
echo string(json_decode('{"a":[1,{"b":null}]}'))
"---
echo string(json_decode('{,}'))
"---
echo string(json_decode('{"a",1}'))
"---
echo string(json_decode('{"a":1:2}'))
"---
echo string(json_decode('[1}'))
"---
echo string(json_decode('{"a":1]'))
"---
echo string(json_decode('  1  '))
"---
echo string(json_decode(' '))
"---
echo string(json_decode(''))
"---
echo string(json_decode('
	 5'))
"---
echo string(json_decode('1 2'))
"---
echo string(json_decode('1 x'))
"---
echo string(json_decode('[1] [2]'))
"---
echo string(json_decode('{"a":{"a":1,"a":2}}'))
"---
echo string(json_decode('[{"a":1,"a":2}]'))
"---
echo string(json_decode('{"a":1,"a":2,"b":3}'))
"---
echo string(json_decode('"\u00e9\u00e9"'))
"---
echo string(json_decode('["a"
,
"b"]'))
"---
echo string(json_decode('@'))
"---
echo string(json_decode('#'))
"---
echo string(json_decode('''a'''))
"---
echo string(json_decode('{''a'':1}'))
"---
echo string(json_decode('"a	b"'))
"---
echo string(json_decode('"\u12"'))
"---
echo string(json_decode('"\u123"'))
"---
echo string(json_decode('[1,2,3'))
"---
echo string(json_decode('[1,2,3]x'))
"---
echo json_decode(['[1,', '2]'])
"---
echo json_decode([])
"---
echo json_decode([''])
"---
echo json_decode([1])
"---
echo json_decode(1)
"---
echo json_decode(1.5)
"---
echo json_decode({})
"---
echo json_decode(v:null)
"---
echo json_decode(v:true)
"---
echo json_decode(0z31)
"---
echo json_decode()
"---
echo string(json_decode('{"a":1,"a":2}'))
"---
echo string(json_decode(json_encode({'a': [1, 2.5, 'x']})))
"---
echo json_decode(json_encode("é\n")) == "é\n"
"---
echo string(json_decode('[1.0, 2.0e0, -0.0]'))
"---
echo string(json_decode('[' . repeat('[', 100) . repeat(']', 100) . ']'))
"---
echo string(msgpackparse(0zc0))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0zc0), 'B'))
"---
echo string(msgpackparse(0zc2))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0zc2), 'B'))
"---
echo string(msgpackparse(0zc3))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0zc3), 'B'))
"---
echo string(msgpackparse(0z00))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0z00), 'B'))
"---
echo string(msgpackparse(0z7f))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0z7f), 'B'))
"---
echo string(msgpackparse(0z80))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0z80), 'B'))
"---
echo string(msgpackparse(0zcc80))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0zcc80), 'B'))
"---
echo string(msgpackparse(0zcc00))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0zcc00), 'B'))
"---
echo string(msgpackparse(0zcd0100))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0zcd0100), 'B'))
"---
echo string(msgpackparse(0zce00010000))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0zce00010000), 'B'))
"---
echo string(msgpackparse(0zcf0000000100000000))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0zcf0000000100000000), 'B'))
"---
echo string(msgpackparse(0zcfffffffffffffffff))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0zcfffffffffffffffff), 'B'))
"---
echo string(msgpackparse(0zcf7fffffffffffffff))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0zcf7fffffffffffffff), 'B'))
"---
echo string(msgpackparse(0zcf8000000000000000))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0zcf8000000000000000), 'B'))
"---
echo string(msgpackparse(0zff))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0zff), 'B'))
"---
echo string(msgpackparse(0ze0))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0ze0), 'B'))
"---
echo string(msgpackparse(0zd080))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0zd080), 'B'))
"---
echo string(msgpackparse(0zd18000))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0zd18000), 'B'))
"---
echo string(msgpackparse(0zd280000000))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0zd280000000), 'B'))
"---
echo string(msgpackparse(0zd38000000000000000))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0zd38000000000000000), 'B'))
"---
echo string(msgpackparse(0zca3fc00000))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0zca3fc00000), 'B'))
"---
echo string(msgpackparse(0zcb3ff8000000000000))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0zcb3ff8000000000000), 'B'))
"---
echo string(msgpackparse(0za0))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0za0), 'B'))
"---
echo string(msgpackparse(0za161))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0za161), 'B'))
"---
echo string(msgpackparse(0za2c3a9))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0za2c3a9), 'B'))
"---
echo string(msgpackparse(0za56865))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0za56865), 'B'))
"---
echo string(msgpackparse(0zd9026162))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0zd9026162), 'B'))
"---
echo string(msgpackparse(0zc403016263))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0zc403016263), 'B'))
"---
echo string(msgpackparse(0zc4020061))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0zc4020061), 'B'))
"---
echo string(msgpackparse(0zda00026162))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0zda00026162), 'B'))
"---
echo string(msgpackparse(0zc5000161))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0zc5000161), 'B'))
"---
echo string(msgpackparse(0zdb000000026162))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0zdb000000026162), 'B'))
"---
echo string(msgpackparse(0zdc00020102))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0zdc00020102), 'B'))
"---
echo string(msgpackparse(0z920102))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0z920102), 'B'))
"---
echo string(msgpackparse(0z90))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0z90), 'B'))
"---
echo string(msgpackparse(0z80))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0z80), 'B'))
"---
echo string(msgpackparse(0z81a16101))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0z81a16101), 'B'))
"---
echo string(msgpackparse(0z81a1610182a16202))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0z81a1610182a16202), 'B'))
"---
echo string(msgpackparse(0z82a16101a16102))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0z82a16101a16102), 'B'))
"---
echo string(msgpackparse(0z810102))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0z810102), 'B'))
"---
echo string(msgpackparse(0z81c001))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0z81c001), 'B'))
"---
echo string(msgpackparse(0z82a16101a16102))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0z82a16101a16102), 'B'))
"---
echo string(msgpackparse(0zd4010a))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0zd4010a), 'B'))
"---
echo string(msgpackparse(0zd5020a0b))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0zd5020a0b), 'B'))
"---
echo string(msgpackparse(0zc70305616263))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0zc70305616263), 'B'))
"---
echo string(msgpackparse(0zc8000301616263))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0zc8000301616263), 'B'))
"---
echo string(msgpackparse(0zc90000000301616263))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0zc90000000301616263), 'B'))
"---
echo string(msgpackparse(0zd8 01 00000000000000000000000000000000))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0zd8 01 00000000000000000000000000000000), 'B'))
"---
echo string(msgpackparse(0zc1))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0zc1), 'B'))
"---
echo string(msgpackparse(0zc))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0zc), 'B'))
"---
echo string(msgpackparse(0zcc))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0zcc), 'B'))
"---
echo string(msgpackparse(0za261))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0za261), 'B'))
"---
echo string(msgpackparse(0z9301))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0z9301), 'B'))
"---
echo string(msgpackparse(0z8101))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0z8101), 'B'))
"---
echo string(msgpackparse(0zc0c0))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0zc0c0), 'B'))
"---
echo string(msgpackparse(0z0102))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0z0102), 'B'))
"---
echo string(msgpackparse(0za1))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0za1), 'B'))
"---
echo string(msgpackparse(0zd4))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0zd4), 'B'))
"---
echo string(msgpackparse(0zdb00))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0zdb00), 'B'))
"---
echo string(msgpackparse(0zc4))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0zc4), 'B'))
"---
echo string(msgpackparse(0zdd))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0zdd), 'B'))
"---
echo string(msgpackparse(0zde))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0zde), 'B'))
"---
echo string(msgpackparse(0zdf))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0zdf), 'B'))
"---
echo string(msgpackparse(0zdc))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0zdc), 'B'))
"---
echo string(msgpackparse(0z91919190))
"---
echo string(msgpackparse(msgpackdump(msgpackparse(0z91919190), 'B'))
"---
echo string(msgpackparse(['\xc0']))
"---
echo string(msgpackparse([]))
"---
echo string(msgpackparse(['a']))
"---
echo string(msgpackparse([1]))
"---
echo string(msgpackparse(0z))
"---
echo string(msgpackparse('x'))
"---
echo string(msgpackparse({}))
"---
echo string(msgpackparse(msgpackdump([1, 'a', [2, {'b': 3}], 1.5, v:true, v:null], 'B')))
"---
echo string(msgpackparse(msgpackdump([1, 'a'], 'B')))
"---
echo string(msgpackparse(msgpackdump([{'_TYPE': v:msgpack_types.integer, '_VAL': [1, 3, 2147483647, 2147483647]}], 'B')))
"---
echo string(msgpackparse(msgpackdump([[1,2,3],{'k':[4]}], 'B')))
"---
echo string(msgpackparse(msgpackdump(["a\nb"], 'B')))
"---
echo string(msgpackparse(msgpackdump([repeat('x', 300)], 'B')))
"---
echo msgpackparse()
"---
echo sort(keys(v:msgpack_types))
"---
echo v:msgpack_types.nil is v:msgpack_types.nil v:msgpack_types.nil is v:msgpack_types.map type(v:msgpack_types) islocked('v:msgpack_types') islocked('v:msgpack_types.nil')
"---
let v:msgpack_types = {}
"---
let v:msgpack_types.nil = 1
"---
call add(v:msgpack_types.nil, 1)
