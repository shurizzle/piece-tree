try | echo 'line2byte(-1)' string(line2byte(-1)) | catch | echo 'line2byte(-1)' v:exception | endtry
try | echo 'line2byte(0)' string(line2byte(0)) | catch | echo 'line2byte(0)' v:exception | endtry
try | echo 'line2byte(1)' string(line2byte(1)) | catch | echo 'line2byte(1)' v:exception | endtry
try | echo 'line2byte(2)' string(line2byte(2)) | catch | echo 'line2byte(2)' v:exception | endtry
try | echo 'byte2line(-1)' string(byte2line(-1)) | catch | echo 'byte2line(-1)' v:exception | endtry
try | echo 'byte2line(0)' string(byte2line(0)) | catch | echo 'byte2line(0)' v:exception | endtry
try | echo 'byte2line(1)' string(byte2line(1)) | catch | echo 'byte2line(1)' v:exception | endtry
try | echo 'byte2line(2)' string(byte2line(2)) | catch | echo 'byte2line(2)' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])

try | echo 'line2byte(-1)' string(line2byte(-1)) | catch | echo 'line2byte(-1)' v:exception | endtry
try | echo 'line2byte(0)' string(line2byte(0)) | catch | echo 'line2byte(0)' v:exception | endtry
try | echo 'line2byte(1)' string(line2byte(1)) | catch | echo 'line2byte(1)' v:exception | endtry
try | echo 'line2byte(2)' string(line2byte(2)) | catch | echo 'line2byte(2)' v:exception | endtry
try | echo 'line2byte(3)' string(line2byte(3)) | catch | echo 'line2byte(3)' v:exception | endtry
try | echo 'line2byte(4)' string(line2byte(4)) | catch | echo 'line2byte(4)' v:exception | endtry
try | echo 'line2byte(5)' string(line2byte(5)) | catch | echo 'line2byte(5)' v:exception | endtry
try | echo 'line2byte(6)' string(line2byte(6)) | catch | echo 'line2byte(6)' v:exception | endtry
try | echo 'line2byte(7)' string(line2byte(7)) | catch | echo 'line2byte(7)' v:exception | endtry
try | echo 'line2byte(8)' string(line2byte(8)) | catch | echo 'line2byte(8)' v:exception | endtry
try | echo 'line2byte(9)' string(line2byte(9)) | catch | echo 'line2byte(9)' v:exception | endtry
try | echo 'line2byte("$")' string(line2byte("$")) | catch | echo 'line2byte("$")' v:exception | endtry
try | echo 'line2byte(".")' string(line2byte(".")) | catch | echo 'line2byte(".")' v:exception | endtry
try | echo 'line2byte("x")' string(line2byte("x")) | catch | echo 'line2byte("x")' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])

try | echo 'byte2line(-1)' string(byte2line(-1)) | catch | echo 'byte2line(-1)' v:exception | endtry
try | echo 'byte2line(0)' string(byte2line(0)) | catch | echo 'byte2line(0)' v:exception | endtry
try | echo 'byte2line(1)' string(byte2line(1)) | catch | echo 'byte2line(1)' v:exception | endtry
try | echo 'byte2line(2)' string(byte2line(2)) | catch | echo 'byte2line(2)' v:exception | endtry
try | echo 'byte2line(3)' string(byte2line(3)) | catch | echo 'byte2line(3)' v:exception | endtry
try | echo 'byte2line(4)' string(byte2line(4)) | catch | echo 'byte2line(4)' v:exception | endtry
try | echo 'byte2line(5)' string(byte2line(5)) | catch | echo 'byte2line(5)' v:exception | endtry
try | echo 'byte2line(6)' string(byte2line(6)) | catch | echo 'byte2line(6)' v:exception | endtry
try | echo 'byte2line(7)' string(byte2line(7)) | catch | echo 'byte2line(7)' v:exception | endtry
try | echo 'byte2line(8)' string(byte2line(8)) | catch | echo 'byte2line(8)' v:exception | endtry
try | echo 'byte2line(9)' string(byte2line(9)) | catch | echo 'byte2line(9)' v:exception | endtry
try | echo 'byte2line(10)' string(byte2line(10)) | catch | echo 'byte2line(10)' v:exception | endtry
try | echo 'byte2line(11)' string(byte2line(11)) | catch | echo 'byte2line(11)' v:exception | endtry
try | echo 'byte2line(12)' string(byte2line(12)) | catch | echo 'byte2line(12)' v:exception | endtry
try | echo 'byte2line(13)' string(byte2line(13)) | catch | echo 'byte2line(13)' v:exception | endtry
try | echo 'byte2line(14)' string(byte2line(14)) | catch | echo 'byte2line(14)' v:exception | endtry
try | echo 'byte2line(15)' string(byte2line(15)) | catch | echo 'byte2line(15)' v:exception | endtry
try | echo 'byte2line(16)' string(byte2line(16)) | catch | echo 'byte2line(16)' v:exception | endtry
try | echo 'byte2line(17)' string(byte2line(17)) | catch | echo 'byte2line(17)' v:exception | endtry
try | echo 'byte2line(18)' string(byte2line(18)) | catch | echo 'byte2line(18)' v:exception | endtry
try | echo 'byte2line(19)' string(byte2line(19)) | catch | echo 'byte2line(19)' v:exception | endtry
try | echo 'byte2line(20)' string(byte2line(20)) | catch | echo 'byte2line(20)' v:exception | endtry
try | echo 'byte2line(21)' string(byte2line(21)) | catch | echo 'byte2line(21)' v:exception | endtry
try | echo 'byte2line(22)' string(byte2line(22)) | catch | echo 'byte2line(22)' v:exception | endtry
try | echo 'byte2line(23)' string(byte2line(23)) | catch | echo 'byte2line(23)' v:exception | endtry
try | echo 'byte2line(24)' string(byte2line(24)) | catch | echo 'byte2line(24)' v:exception | endtry
try | echo 'byte2line(25)' string(byte2line(25)) | catch | echo 'byte2line(25)' v:exception | endtry
try | echo 'byte2line(26)' string(byte2line(26)) | catch | echo 'byte2line(26)' v:exception | endtry
try | echo 'byte2line(27)' string(byte2line(27)) | catch | echo 'byte2line(27)' v:exception | endtry
try | echo 'byte2line(28)' string(byte2line(28)) | catch | echo 'byte2line(28)' v:exception | endtry
try | echo 'byte2line(29)' string(byte2line(29)) | catch | echo 'byte2line(29)' v:exception | endtry
try | echo 'byte2line(30)' string(byte2line(30)) | catch | echo 'byte2line(30)' v:exception | endtry
try | echo 'byte2line(31)' string(byte2line(31)) | catch | echo 'byte2line(31)' v:exception | endtry
try | echo 'byte2line(32)' string(byte2line(32)) | catch | echo 'byte2line(32)' v:exception | endtry
try | echo 'byte2line(33)' string(byte2line(33)) | catch | echo 'byte2line(33)' v:exception | endtry
try | echo 'byte2line(34)' string(byte2line(34)) | catch | echo 'byte2line(34)' v:exception | endtry
try | echo 'byte2line(35)' string(byte2line(35)) | catch | echo 'byte2line(35)' v:exception | endtry
try | echo 'byte2line(36)' string(byte2line(36)) | catch | echo 'byte2line(36)' v:exception | endtry
try | echo 'byte2line(37)' string(byte2line(37)) | catch | echo 'byte2line(37)' v:exception | endtry
try | echo 'byte2line(38)' string(byte2line(38)) | catch | echo 'byte2line(38)' v:exception | endtry
try | echo 'byte2line(39)' string(byte2line(39)) | catch | echo 'byte2line(39)' v:exception | endtry
try | echo 'byte2line(40)' string(byte2line(40)) | catch | echo 'byte2line(40)' v:exception | endtry
try | echo 'byte2line(41)' string(byte2line(41)) | catch | echo 'byte2line(41)' v:exception | endtry
try | echo 'byte2line(42)' string(byte2line(42)) | catch | echo 'byte2line(42)' v:exception | endtry
try | echo 'byte2line(43)' string(byte2line(43)) | catch | echo 'byte2line(43)' v:exception | endtry
try | echo 'byte2line(44)' string(byte2line(44)) | catch | echo 'byte2line(44)' v:exception | endtry
try | echo 'byte2line(45)' string(byte2line(45)) | catch | echo 'byte2line(45)' v:exception | endtry
try | echo 'byte2line(46)' string(byte2line(46)) | catch | echo 'byte2line(46)' v:exception | endtry
try | echo 'byte2line(47)' string(byte2line(47)) | catch | echo 'byte2line(47)' v:exception | endtry
try | echo 'byte2line(48)' string(byte2line(48)) | catch | echo 'byte2line(48)' v:exception | endtry
try | echo 'byte2line(49)' string(byte2line(49)) | catch | echo 'byte2line(49)' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
set ff=dos
try | echo 'line2byte(-1)' string(line2byte(-1)) | catch | echo 'line2byte(-1)' v:exception | endtry
try | echo 'line2byte(0)' string(line2byte(0)) | catch | echo 'line2byte(0)' v:exception | endtry
try | echo 'line2byte(1)' string(line2byte(1)) | catch | echo 'line2byte(1)' v:exception | endtry
try | echo 'line2byte(2)' string(line2byte(2)) | catch | echo 'line2byte(2)' v:exception | endtry
try | echo 'line2byte(3)' string(line2byte(3)) | catch | echo 'line2byte(3)' v:exception | endtry
try | echo 'line2byte(4)' string(line2byte(4)) | catch | echo 'line2byte(4)' v:exception | endtry
try | echo 'line2byte(5)' string(line2byte(5)) | catch | echo 'line2byte(5)' v:exception | endtry
try | echo 'line2byte(6)' string(line2byte(6)) | catch | echo 'line2byte(6)' v:exception | endtry
try | echo 'line2byte(7)' string(line2byte(7)) | catch | echo 'line2byte(7)' v:exception | endtry
try | echo 'line2byte(8)' string(line2byte(8)) | catch | echo 'line2byte(8)' v:exception | endtry
try | echo 'line2byte(9)' string(line2byte(9)) | catch | echo 'line2byte(9)' v:exception | endtry
try | echo 'line2byte("$")' string(line2byte("$")) | catch | echo 'line2byte("$")' v:exception | endtry
try | echo 'line2byte(".")' string(line2byte(".")) | catch | echo 'line2byte(".")' v:exception | endtry
try | echo 'line2byte("x")' string(line2byte("x")) | catch | echo 'line2byte("x")' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
set ff=dos
try | echo 'byte2line(-1)' string(byte2line(-1)) | catch | echo 'byte2line(-1)' v:exception | endtry
try | echo 'byte2line(0)' string(byte2line(0)) | catch | echo 'byte2line(0)' v:exception | endtry
try | echo 'byte2line(1)' string(byte2line(1)) | catch | echo 'byte2line(1)' v:exception | endtry
try | echo 'byte2line(2)' string(byte2line(2)) | catch | echo 'byte2line(2)' v:exception | endtry
try | echo 'byte2line(3)' string(byte2line(3)) | catch | echo 'byte2line(3)' v:exception | endtry
try | echo 'byte2line(4)' string(byte2line(4)) | catch | echo 'byte2line(4)' v:exception | endtry
try | echo 'byte2line(5)' string(byte2line(5)) | catch | echo 'byte2line(5)' v:exception | endtry
try | echo 'byte2line(6)' string(byte2line(6)) | catch | echo 'byte2line(6)' v:exception | endtry
try | echo 'byte2line(7)' string(byte2line(7)) | catch | echo 'byte2line(7)' v:exception | endtry
try | echo 'byte2line(8)' string(byte2line(8)) | catch | echo 'byte2line(8)' v:exception | endtry
try | echo 'byte2line(9)' string(byte2line(9)) | catch | echo 'byte2line(9)' v:exception | endtry
try | echo 'byte2line(10)' string(byte2line(10)) | catch | echo 'byte2line(10)' v:exception | endtry
try | echo 'byte2line(11)' string(byte2line(11)) | catch | echo 'byte2line(11)' v:exception | endtry
try | echo 'byte2line(12)' string(byte2line(12)) | catch | echo 'byte2line(12)' v:exception | endtry
try | echo 'byte2line(13)' string(byte2line(13)) | catch | echo 'byte2line(13)' v:exception | endtry
try | echo 'byte2line(14)' string(byte2line(14)) | catch | echo 'byte2line(14)' v:exception | endtry
try | echo 'byte2line(15)' string(byte2line(15)) | catch | echo 'byte2line(15)' v:exception | endtry
try | echo 'byte2line(16)' string(byte2line(16)) | catch | echo 'byte2line(16)' v:exception | endtry
try | echo 'byte2line(17)' string(byte2line(17)) | catch | echo 'byte2line(17)' v:exception | endtry
try | echo 'byte2line(18)' string(byte2line(18)) | catch | echo 'byte2line(18)' v:exception | endtry
try | echo 'byte2line(19)' string(byte2line(19)) | catch | echo 'byte2line(19)' v:exception | endtry
try | echo 'byte2line(20)' string(byte2line(20)) | catch | echo 'byte2line(20)' v:exception | endtry
try | echo 'byte2line(21)' string(byte2line(21)) | catch | echo 'byte2line(21)' v:exception | endtry
try | echo 'byte2line(22)' string(byte2line(22)) | catch | echo 'byte2line(22)' v:exception | endtry
try | echo 'byte2line(23)' string(byte2line(23)) | catch | echo 'byte2line(23)' v:exception | endtry
try | echo 'byte2line(24)' string(byte2line(24)) | catch | echo 'byte2line(24)' v:exception | endtry
try | echo 'byte2line(25)' string(byte2line(25)) | catch | echo 'byte2line(25)' v:exception | endtry
try | echo 'byte2line(26)' string(byte2line(26)) | catch | echo 'byte2line(26)' v:exception | endtry
try | echo 'byte2line(27)' string(byte2line(27)) | catch | echo 'byte2line(27)' v:exception | endtry
try | echo 'byte2line(28)' string(byte2line(28)) | catch | echo 'byte2line(28)' v:exception | endtry
try | echo 'byte2line(29)' string(byte2line(29)) | catch | echo 'byte2line(29)' v:exception | endtry
try | echo 'byte2line(30)' string(byte2line(30)) | catch | echo 'byte2line(30)' v:exception | endtry
try | echo 'byte2line(31)' string(byte2line(31)) | catch | echo 'byte2line(31)' v:exception | endtry
try | echo 'byte2line(32)' string(byte2line(32)) | catch | echo 'byte2line(32)' v:exception | endtry
try | echo 'byte2line(33)' string(byte2line(33)) | catch | echo 'byte2line(33)' v:exception | endtry
try | echo 'byte2line(34)' string(byte2line(34)) | catch | echo 'byte2line(34)' v:exception | endtry
try | echo 'byte2line(35)' string(byte2line(35)) | catch | echo 'byte2line(35)' v:exception | endtry
try | echo 'byte2line(36)' string(byte2line(36)) | catch | echo 'byte2line(36)' v:exception | endtry
try | echo 'byte2line(37)' string(byte2line(37)) | catch | echo 'byte2line(37)' v:exception | endtry
try | echo 'byte2line(38)' string(byte2line(38)) | catch | echo 'byte2line(38)' v:exception | endtry
try | echo 'byte2line(39)' string(byte2line(39)) | catch | echo 'byte2line(39)' v:exception | endtry
try | echo 'byte2line(40)' string(byte2line(40)) | catch | echo 'byte2line(40)' v:exception | endtry
try | echo 'byte2line(41)' string(byte2line(41)) | catch | echo 'byte2line(41)' v:exception | endtry
try | echo 'byte2line(42)' string(byte2line(42)) | catch | echo 'byte2line(42)' v:exception | endtry
try | echo 'byte2line(43)' string(byte2line(43)) | catch | echo 'byte2line(43)' v:exception | endtry
try | echo 'byte2line(44)' string(byte2line(44)) | catch | echo 'byte2line(44)' v:exception | endtry
try | echo 'byte2line(45)' string(byte2line(45)) | catch | echo 'byte2line(45)' v:exception | endtry
try | echo 'byte2line(46)' string(byte2line(46)) | catch | echo 'byte2line(46)' v:exception | endtry
try | echo 'byte2line(47)' string(byte2line(47)) | catch | echo 'byte2line(47)' v:exception | endtry
try | echo 'byte2line(48)' string(byte2line(48)) | catch | echo 'byte2line(48)' v:exception | endtry
try | echo 'byte2line(49)' string(byte2line(49)) | catch | echo 'byte2line(49)' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
set noeol nofixeol
try | echo 'line2byte(-1)' string(line2byte(-1)) | catch | echo 'line2byte(-1)' v:exception | endtry
try | echo 'line2byte(0)' string(line2byte(0)) | catch | echo 'line2byte(0)' v:exception | endtry
try | echo 'line2byte(1)' string(line2byte(1)) | catch | echo 'line2byte(1)' v:exception | endtry
try | echo 'line2byte(2)' string(line2byte(2)) | catch | echo 'line2byte(2)' v:exception | endtry
try | echo 'line2byte(3)' string(line2byte(3)) | catch | echo 'line2byte(3)' v:exception | endtry
try | echo 'line2byte(4)' string(line2byte(4)) | catch | echo 'line2byte(4)' v:exception | endtry
try | echo 'line2byte(5)' string(line2byte(5)) | catch | echo 'line2byte(5)' v:exception | endtry
try | echo 'line2byte(6)' string(line2byte(6)) | catch | echo 'line2byte(6)' v:exception | endtry
try | echo 'line2byte(7)' string(line2byte(7)) | catch | echo 'line2byte(7)' v:exception | endtry
try | echo 'line2byte(8)' string(line2byte(8)) | catch | echo 'line2byte(8)' v:exception | endtry
try | echo 'line2byte(9)' string(line2byte(9)) | catch | echo 'line2byte(9)' v:exception | endtry
try | echo 'line2byte("$")' string(line2byte("$")) | catch | echo 'line2byte("$")' v:exception | endtry
try | echo 'line2byte(".")' string(line2byte(".")) | catch | echo 'line2byte(".")' v:exception | endtry
try | echo 'line2byte("x")' string(line2byte("x")) | catch | echo 'line2byte("x")' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
set noeol nofixeol
try | echo 'byte2line(-1)' string(byte2line(-1)) | catch | echo 'byte2line(-1)' v:exception | endtry
try | echo 'byte2line(0)' string(byte2line(0)) | catch | echo 'byte2line(0)' v:exception | endtry
try | echo 'byte2line(1)' string(byte2line(1)) | catch | echo 'byte2line(1)' v:exception | endtry
try | echo 'byte2line(2)' string(byte2line(2)) | catch | echo 'byte2line(2)' v:exception | endtry
try | echo 'byte2line(3)' string(byte2line(3)) | catch | echo 'byte2line(3)' v:exception | endtry
try | echo 'byte2line(4)' string(byte2line(4)) | catch | echo 'byte2line(4)' v:exception | endtry
try | echo 'byte2line(5)' string(byte2line(5)) | catch | echo 'byte2line(5)' v:exception | endtry
try | echo 'byte2line(6)' string(byte2line(6)) | catch | echo 'byte2line(6)' v:exception | endtry
try | echo 'byte2line(7)' string(byte2line(7)) | catch | echo 'byte2line(7)' v:exception | endtry
try | echo 'byte2line(8)' string(byte2line(8)) | catch | echo 'byte2line(8)' v:exception | endtry
try | echo 'byte2line(9)' string(byte2line(9)) | catch | echo 'byte2line(9)' v:exception | endtry
try | echo 'byte2line(10)' string(byte2line(10)) | catch | echo 'byte2line(10)' v:exception | endtry
try | echo 'byte2line(11)' string(byte2line(11)) | catch | echo 'byte2line(11)' v:exception | endtry
try | echo 'byte2line(12)' string(byte2line(12)) | catch | echo 'byte2line(12)' v:exception | endtry
try | echo 'byte2line(13)' string(byte2line(13)) | catch | echo 'byte2line(13)' v:exception | endtry
try | echo 'byte2line(14)' string(byte2line(14)) | catch | echo 'byte2line(14)' v:exception | endtry
try | echo 'byte2line(15)' string(byte2line(15)) | catch | echo 'byte2line(15)' v:exception | endtry
try | echo 'byte2line(16)' string(byte2line(16)) | catch | echo 'byte2line(16)' v:exception | endtry
try | echo 'byte2line(17)' string(byte2line(17)) | catch | echo 'byte2line(17)' v:exception | endtry
try | echo 'byte2line(18)' string(byte2line(18)) | catch | echo 'byte2line(18)' v:exception | endtry
try | echo 'byte2line(19)' string(byte2line(19)) | catch | echo 'byte2line(19)' v:exception | endtry
try | echo 'byte2line(20)' string(byte2line(20)) | catch | echo 'byte2line(20)' v:exception | endtry
try | echo 'byte2line(21)' string(byte2line(21)) | catch | echo 'byte2line(21)' v:exception | endtry
try | echo 'byte2line(22)' string(byte2line(22)) | catch | echo 'byte2line(22)' v:exception | endtry
try | echo 'byte2line(23)' string(byte2line(23)) | catch | echo 'byte2line(23)' v:exception | endtry
try | echo 'byte2line(24)' string(byte2line(24)) | catch | echo 'byte2line(24)' v:exception | endtry
try | echo 'byte2line(25)' string(byte2line(25)) | catch | echo 'byte2line(25)' v:exception | endtry
try | echo 'byte2line(26)' string(byte2line(26)) | catch | echo 'byte2line(26)' v:exception | endtry
try | echo 'byte2line(27)' string(byte2line(27)) | catch | echo 'byte2line(27)' v:exception | endtry
try | echo 'byte2line(28)' string(byte2line(28)) | catch | echo 'byte2line(28)' v:exception | endtry
try | echo 'byte2line(29)' string(byte2line(29)) | catch | echo 'byte2line(29)' v:exception | endtry
try | echo 'byte2line(30)' string(byte2line(30)) | catch | echo 'byte2line(30)' v:exception | endtry
try | echo 'byte2line(31)' string(byte2line(31)) | catch | echo 'byte2line(31)' v:exception | endtry
try | echo 'byte2line(32)' string(byte2line(32)) | catch | echo 'byte2line(32)' v:exception | endtry
try | echo 'byte2line(33)' string(byte2line(33)) | catch | echo 'byte2line(33)' v:exception | endtry
try | echo 'byte2line(34)' string(byte2line(34)) | catch | echo 'byte2line(34)' v:exception | endtry
try | echo 'byte2line(35)' string(byte2line(35)) | catch | echo 'byte2line(35)' v:exception | endtry
try | echo 'byte2line(36)' string(byte2line(36)) | catch | echo 'byte2line(36)' v:exception | endtry
try | echo 'byte2line(37)' string(byte2line(37)) | catch | echo 'byte2line(37)' v:exception | endtry
try | echo 'byte2line(38)' string(byte2line(38)) | catch | echo 'byte2line(38)' v:exception | endtry
try | echo 'byte2line(39)' string(byte2line(39)) | catch | echo 'byte2line(39)' v:exception | endtry
try | echo 'byte2line(40)' string(byte2line(40)) | catch | echo 'byte2line(40)' v:exception | endtry
try | echo 'byte2line(41)' string(byte2line(41)) | catch | echo 'byte2line(41)' v:exception | endtry
try | echo 'byte2line(42)' string(byte2line(42)) | catch | echo 'byte2line(42)' v:exception | endtry
try | echo 'byte2line(43)' string(byte2line(43)) | catch | echo 'byte2line(43)' v:exception | endtry
try | echo 'byte2line(44)' string(byte2line(44)) | catch | echo 'byte2line(44)' v:exception | endtry
try | echo 'byte2line(45)' string(byte2line(45)) | catch | echo 'byte2line(45)' v:exception | endtry
try | echo 'byte2line(46)' string(byte2line(46)) | catch | echo 'byte2line(46)' v:exception | endtry
try | echo 'byte2line(47)' string(byte2line(47)) | catch | echo 'byte2line(47)' v:exception | endtry
try | echo 'byte2line(48)' string(byte2line(48)) | catch | echo 'byte2line(48)' v:exception | endtry
try | echo 'byte2line(49)' string(byte2line(49)) | catch | echo 'byte2line(49)' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
set noeol fixeol
try | echo 'line2byte(-1)' string(line2byte(-1)) | catch | echo 'line2byte(-1)' v:exception | endtry
try | echo 'line2byte(0)' string(line2byte(0)) | catch | echo 'line2byte(0)' v:exception | endtry
try | echo 'line2byte(1)' string(line2byte(1)) | catch | echo 'line2byte(1)' v:exception | endtry
try | echo 'line2byte(2)' string(line2byte(2)) | catch | echo 'line2byte(2)' v:exception | endtry
try | echo 'line2byte(3)' string(line2byte(3)) | catch | echo 'line2byte(3)' v:exception | endtry
try | echo 'line2byte(4)' string(line2byte(4)) | catch | echo 'line2byte(4)' v:exception | endtry
try | echo 'line2byte(5)' string(line2byte(5)) | catch | echo 'line2byte(5)' v:exception | endtry
try | echo 'line2byte(6)' string(line2byte(6)) | catch | echo 'line2byte(6)' v:exception | endtry
try | echo 'line2byte(7)' string(line2byte(7)) | catch | echo 'line2byte(7)' v:exception | endtry
try | echo 'line2byte(8)' string(line2byte(8)) | catch | echo 'line2byte(8)' v:exception | endtry
try | echo 'line2byte(9)' string(line2byte(9)) | catch | echo 'line2byte(9)' v:exception | endtry
try | echo 'line2byte("$")' string(line2byte("$")) | catch | echo 'line2byte("$")' v:exception | endtry
try | echo 'line2byte(".")' string(line2byte(".")) | catch | echo 'line2byte(".")' v:exception | endtry
try | echo 'line2byte("x")' string(line2byte("x")) | catch | echo 'line2byte("x")' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
set noeol fixeol
try | echo 'byte2line(-1)' string(byte2line(-1)) | catch | echo 'byte2line(-1)' v:exception | endtry
try | echo 'byte2line(0)' string(byte2line(0)) | catch | echo 'byte2line(0)' v:exception | endtry
try | echo 'byte2line(1)' string(byte2line(1)) | catch | echo 'byte2line(1)' v:exception | endtry
try | echo 'byte2line(2)' string(byte2line(2)) | catch | echo 'byte2line(2)' v:exception | endtry
try | echo 'byte2line(3)' string(byte2line(3)) | catch | echo 'byte2line(3)' v:exception | endtry
try | echo 'byte2line(4)' string(byte2line(4)) | catch | echo 'byte2line(4)' v:exception | endtry
try | echo 'byte2line(5)' string(byte2line(5)) | catch | echo 'byte2line(5)' v:exception | endtry
try | echo 'byte2line(6)' string(byte2line(6)) | catch | echo 'byte2line(6)' v:exception | endtry
try | echo 'byte2line(7)' string(byte2line(7)) | catch | echo 'byte2line(7)' v:exception | endtry
try | echo 'byte2line(8)' string(byte2line(8)) | catch | echo 'byte2line(8)' v:exception | endtry
try | echo 'byte2line(9)' string(byte2line(9)) | catch | echo 'byte2line(9)' v:exception | endtry
try | echo 'byte2line(10)' string(byte2line(10)) | catch | echo 'byte2line(10)' v:exception | endtry
try | echo 'byte2line(11)' string(byte2line(11)) | catch | echo 'byte2line(11)' v:exception | endtry
try | echo 'byte2line(12)' string(byte2line(12)) | catch | echo 'byte2line(12)' v:exception | endtry
try | echo 'byte2line(13)' string(byte2line(13)) | catch | echo 'byte2line(13)' v:exception | endtry
try | echo 'byte2line(14)' string(byte2line(14)) | catch | echo 'byte2line(14)' v:exception | endtry
try | echo 'byte2line(15)' string(byte2line(15)) | catch | echo 'byte2line(15)' v:exception | endtry
try | echo 'byte2line(16)' string(byte2line(16)) | catch | echo 'byte2line(16)' v:exception | endtry
try | echo 'byte2line(17)' string(byte2line(17)) | catch | echo 'byte2line(17)' v:exception | endtry
try | echo 'byte2line(18)' string(byte2line(18)) | catch | echo 'byte2line(18)' v:exception | endtry
try | echo 'byte2line(19)' string(byte2line(19)) | catch | echo 'byte2line(19)' v:exception | endtry
try | echo 'byte2line(20)' string(byte2line(20)) | catch | echo 'byte2line(20)' v:exception | endtry
try | echo 'byte2line(21)' string(byte2line(21)) | catch | echo 'byte2line(21)' v:exception | endtry
try | echo 'byte2line(22)' string(byte2line(22)) | catch | echo 'byte2line(22)' v:exception | endtry
try | echo 'byte2line(23)' string(byte2line(23)) | catch | echo 'byte2line(23)' v:exception | endtry
try | echo 'byte2line(24)' string(byte2line(24)) | catch | echo 'byte2line(24)' v:exception | endtry
try | echo 'byte2line(25)' string(byte2line(25)) | catch | echo 'byte2line(25)' v:exception | endtry
try | echo 'byte2line(26)' string(byte2line(26)) | catch | echo 'byte2line(26)' v:exception | endtry
try | echo 'byte2line(27)' string(byte2line(27)) | catch | echo 'byte2line(27)' v:exception | endtry
try | echo 'byte2line(28)' string(byte2line(28)) | catch | echo 'byte2line(28)' v:exception | endtry
try | echo 'byte2line(29)' string(byte2line(29)) | catch | echo 'byte2line(29)' v:exception | endtry
try | echo 'byte2line(30)' string(byte2line(30)) | catch | echo 'byte2line(30)' v:exception | endtry
try | echo 'byte2line(31)' string(byte2line(31)) | catch | echo 'byte2line(31)' v:exception | endtry
try | echo 'byte2line(32)' string(byte2line(32)) | catch | echo 'byte2line(32)' v:exception | endtry
try | echo 'byte2line(33)' string(byte2line(33)) | catch | echo 'byte2line(33)' v:exception | endtry
try | echo 'byte2line(34)' string(byte2line(34)) | catch | echo 'byte2line(34)' v:exception | endtry
try | echo 'byte2line(35)' string(byte2line(35)) | catch | echo 'byte2line(35)' v:exception | endtry
try | echo 'byte2line(36)' string(byte2line(36)) | catch | echo 'byte2line(36)' v:exception | endtry
try | echo 'byte2line(37)' string(byte2line(37)) | catch | echo 'byte2line(37)' v:exception | endtry
try | echo 'byte2line(38)' string(byte2line(38)) | catch | echo 'byte2line(38)' v:exception | endtry
try | echo 'byte2line(39)' string(byte2line(39)) | catch | echo 'byte2line(39)' v:exception | endtry
try | echo 'byte2line(40)' string(byte2line(40)) | catch | echo 'byte2line(40)' v:exception | endtry
try | echo 'byte2line(41)' string(byte2line(41)) | catch | echo 'byte2line(41)' v:exception | endtry
try | echo 'byte2line(42)' string(byte2line(42)) | catch | echo 'byte2line(42)' v:exception | endtry
try | echo 'byte2line(43)' string(byte2line(43)) | catch | echo 'byte2line(43)' v:exception | endtry
try | echo 'byte2line(44)' string(byte2line(44)) | catch | echo 'byte2line(44)' v:exception | endtry
try | echo 'byte2line(45)' string(byte2line(45)) | catch | echo 'byte2line(45)' v:exception | endtry
try | echo 'byte2line(46)' string(byte2line(46)) | catch | echo 'byte2line(46)' v:exception | endtry
try | echo 'byte2line(47)' string(byte2line(47)) | catch | echo 'byte2line(47)' v:exception | endtry
try | echo 'byte2line(48)' string(byte2line(48)) | catch | echo 'byte2line(48)' v:exception | endtry
try | echo 'byte2line(49)' string(byte2line(49)) | catch | echo 'byte2line(49)' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
set ff=dos noeol nofixeol
try | echo 'line2byte(-1)' string(line2byte(-1)) | catch | echo 'line2byte(-1)' v:exception | endtry
try | echo 'line2byte(0)' string(line2byte(0)) | catch | echo 'line2byte(0)' v:exception | endtry
try | echo 'line2byte(1)' string(line2byte(1)) | catch | echo 'line2byte(1)' v:exception | endtry
try | echo 'line2byte(2)' string(line2byte(2)) | catch | echo 'line2byte(2)' v:exception | endtry
try | echo 'line2byte(3)' string(line2byte(3)) | catch | echo 'line2byte(3)' v:exception | endtry
try | echo 'line2byte(4)' string(line2byte(4)) | catch | echo 'line2byte(4)' v:exception | endtry
try | echo 'line2byte(5)' string(line2byte(5)) | catch | echo 'line2byte(5)' v:exception | endtry
try | echo 'line2byte(6)' string(line2byte(6)) | catch | echo 'line2byte(6)' v:exception | endtry
try | echo 'line2byte(7)' string(line2byte(7)) | catch | echo 'line2byte(7)' v:exception | endtry
try | echo 'line2byte(8)' string(line2byte(8)) | catch | echo 'line2byte(8)' v:exception | endtry
try | echo 'line2byte(9)' string(line2byte(9)) | catch | echo 'line2byte(9)' v:exception | endtry
try | echo 'line2byte("$")' string(line2byte("$")) | catch | echo 'line2byte("$")' v:exception | endtry
try | echo 'line2byte(".")' string(line2byte(".")) | catch | echo 'line2byte(".")' v:exception | endtry
try | echo 'line2byte("x")' string(line2byte("x")) | catch | echo 'line2byte("x")' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
set ff=dos noeol nofixeol
try | echo 'byte2line(-1)' string(byte2line(-1)) | catch | echo 'byte2line(-1)' v:exception | endtry
try | echo 'byte2line(0)' string(byte2line(0)) | catch | echo 'byte2line(0)' v:exception | endtry
try | echo 'byte2line(1)' string(byte2line(1)) | catch | echo 'byte2line(1)' v:exception | endtry
try | echo 'byte2line(2)' string(byte2line(2)) | catch | echo 'byte2line(2)' v:exception | endtry
try | echo 'byte2line(3)' string(byte2line(3)) | catch | echo 'byte2line(3)' v:exception | endtry
try | echo 'byte2line(4)' string(byte2line(4)) | catch | echo 'byte2line(4)' v:exception | endtry
try | echo 'byte2line(5)' string(byte2line(5)) | catch | echo 'byte2line(5)' v:exception | endtry
try | echo 'byte2line(6)' string(byte2line(6)) | catch | echo 'byte2line(6)' v:exception | endtry
try | echo 'byte2line(7)' string(byte2line(7)) | catch | echo 'byte2line(7)' v:exception | endtry
try | echo 'byte2line(8)' string(byte2line(8)) | catch | echo 'byte2line(8)' v:exception | endtry
try | echo 'byte2line(9)' string(byte2line(9)) | catch | echo 'byte2line(9)' v:exception | endtry
try | echo 'byte2line(10)' string(byte2line(10)) | catch | echo 'byte2line(10)' v:exception | endtry
try | echo 'byte2line(11)' string(byte2line(11)) | catch | echo 'byte2line(11)' v:exception | endtry
try | echo 'byte2line(12)' string(byte2line(12)) | catch | echo 'byte2line(12)' v:exception | endtry
try | echo 'byte2line(13)' string(byte2line(13)) | catch | echo 'byte2line(13)' v:exception | endtry
try | echo 'byte2line(14)' string(byte2line(14)) | catch | echo 'byte2line(14)' v:exception | endtry
try | echo 'byte2line(15)' string(byte2line(15)) | catch | echo 'byte2line(15)' v:exception | endtry
try | echo 'byte2line(16)' string(byte2line(16)) | catch | echo 'byte2line(16)' v:exception | endtry
try | echo 'byte2line(17)' string(byte2line(17)) | catch | echo 'byte2line(17)' v:exception | endtry
try | echo 'byte2line(18)' string(byte2line(18)) | catch | echo 'byte2line(18)' v:exception | endtry
try | echo 'byte2line(19)' string(byte2line(19)) | catch | echo 'byte2line(19)' v:exception | endtry
try | echo 'byte2line(20)' string(byte2line(20)) | catch | echo 'byte2line(20)' v:exception | endtry
try | echo 'byte2line(21)' string(byte2line(21)) | catch | echo 'byte2line(21)' v:exception | endtry
try | echo 'byte2line(22)' string(byte2line(22)) | catch | echo 'byte2line(22)' v:exception | endtry
try | echo 'byte2line(23)' string(byte2line(23)) | catch | echo 'byte2line(23)' v:exception | endtry
try | echo 'byte2line(24)' string(byte2line(24)) | catch | echo 'byte2line(24)' v:exception | endtry
try | echo 'byte2line(25)' string(byte2line(25)) | catch | echo 'byte2line(25)' v:exception | endtry
try | echo 'byte2line(26)' string(byte2line(26)) | catch | echo 'byte2line(26)' v:exception | endtry
try | echo 'byte2line(27)' string(byte2line(27)) | catch | echo 'byte2line(27)' v:exception | endtry
try | echo 'byte2line(28)' string(byte2line(28)) | catch | echo 'byte2line(28)' v:exception | endtry
try | echo 'byte2line(29)' string(byte2line(29)) | catch | echo 'byte2line(29)' v:exception | endtry
try | echo 'byte2line(30)' string(byte2line(30)) | catch | echo 'byte2line(30)' v:exception | endtry
try | echo 'byte2line(31)' string(byte2line(31)) | catch | echo 'byte2line(31)' v:exception | endtry
try | echo 'byte2line(32)' string(byte2line(32)) | catch | echo 'byte2line(32)' v:exception | endtry
try | echo 'byte2line(33)' string(byte2line(33)) | catch | echo 'byte2line(33)' v:exception | endtry
try | echo 'byte2line(34)' string(byte2line(34)) | catch | echo 'byte2line(34)' v:exception | endtry
try | echo 'byte2line(35)' string(byte2line(35)) | catch | echo 'byte2line(35)' v:exception | endtry
try | echo 'byte2line(36)' string(byte2line(36)) | catch | echo 'byte2line(36)' v:exception | endtry
try | echo 'byte2line(37)' string(byte2line(37)) | catch | echo 'byte2line(37)' v:exception | endtry
try | echo 'byte2line(38)' string(byte2line(38)) | catch | echo 'byte2line(38)' v:exception | endtry
try | echo 'byte2line(39)' string(byte2line(39)) | catch | echo 'byte2line(39)' v:exception | endtry
try | echo 'byte2line(40)' string(byte2line(40)) | catch | echo 'byte2line(40)' v:exception | endtry
try | echo 'byte2line(41)' string(byte2line(41)) | catch | echo 'byte2line(41)' v:exception | endtry
try | echo 'byte2line(42)' string(byte2line(42)) | catch | echo 'byte2line(42)' v:exception | endtry
try | echo 'byte2line(43)' string(byte2line(43)) | catch | echo 'byte2line(43)' v:exception | endtry
try | echo 'byte2line(44)' string(byte2line(44)) | catch | echo 'byte2line(44)' v:exception | endtry
try | echo 'byte2line(45)' string(byte2line(45)) | catch | echo 'byte2line(45)' v:exception | endtry
try | echo 'byte2line(46)' string(byte2line(46)) | catch | echo 'byte2line(46)' v:exception | endtry
try | echo 'byte2line(47)' string(byte2line(47)) | catch | echo 'byte2line(47)' v:exception | endtry
try | echo 'byte2line(48)' string(byte2line(48)) | catch | echo 'byte2line(48)' v:exception | endtry
try | echo 'byte2line(49)' string(byte2line(49)) | catch | echo 'byte2line(49)' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
set ff=mac
try | echo 'line2byte(-1)' string(line2byte(-1)) | catch | echo 'line2byte(-1)' v:exception | endtry
try | echo 'line2byte(0)' string(line2byte(0)) | catch | echo 'line2byte(0)' v:exception | endtry
try | echo 'line2byte(1)' string(line2byte(1)) | catch | echo 'line2byte(1)' v:exception | endtry
try | echo 'line2byte(2)' string(line2byte(2)) | catch | echo 'line2byte(2)' v:exception | endtry
try | echo 'line2byte(3)' string(line2byte(3)) | catch | echo 'line2byte(3)' v:exception | endtry
try | echo 'line2byte(4)' string(line2byte(4)) | catch | echo 'line2byte(4)' v:exception | endtry
try | echo 'line2byte(5)' string(line2byte(5)) | catch | echo 'line2byte(5)' v:exception | endtry
try | echo 'line2byte(6)' string(line2byte(6)) | catch | echo 'line2byte(6)' v:exception | endtry
try | echo 'line2byte(7)' string(line2byte(7)) | catch | echo 'line2byte(7)' v:exception | endtry
try | echo 'line2byte(8)' string(line2byte(8)) | catch | echo 'line2byte(8)' v:exception | endtry
try | echo 'line2byte(9)' string(line2byte(9)) | catch | echo 'line2byte(9)' v:exception | endtry
try | echo 'line2byte("$")' string(line2byte("$")) | catch | echo 'line2byte("$")' v:exception | endtry
try | echo 'line2byte(".")' string(line2byte(".")) | catch | echo 'line2byte(".")' v:exception | endtry
try | echo 'line2byte("x")' string(line2byte("x")) | catch | echo 'line2byte("x")' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
set ff=mac
try | echo 'byte2line(-1)' string(byte2line(-1)) | catch | echo 'byte2line(-1)' v:exception | endtry
try | echo 'byte2line(0)' string(byte2line(0)) | catch | echo 'byte2line(0)' v:exception | endtry
try | echo 'byte2line(1)' string(byte2line(1)) | catch | echo 'byte2line(1)' v:exception | endtry
try | echo 'byte2line(2)' string(byte2line(2)) | catch | echo 'byte2line(2)' v:exception | endtry
try | echo 'byte2line(3)' string(byte2line(3)) | catch | echo 'byte2line(3)' v:exception | endtry
try | echo 'byte2line(4)' string(byte2line(4)) | catch | echo 'byte2line(4)' v:exception | endtry
try | echo 'byte2line(5)' string(byte2line(5)) | catch | echo 'byte2line(5)' v:exception | endtry
try | echo 'byte2line(6)' string(byte2line(6)) | catch | echo 'byte2line(6)' v:exception | endtry
try | echo 'byte2line(7)' string(byte2line(7)) | catch | echo 'byte2line(7)' v:exception | endtry
try | echo 'byte2line(8)' string(byte2line(8)) | catch | echo 'byte2line(8)' v:exception | endtry
try | echo 'byte2line(9)' string(byte2line(9)) | catch | echo 'byte2line(9)' v:exception | endtry
try | echo 'byte2line(10)' string(byte2line(10)) | catch | echo 'byte2line(10)' v:exception | endtry
try | echo 'byte2line(11)' string(byte2line(11)) | catch | echo 'byte2line(11)' v:exception | endtry
try | echo 'byte2line(12)' string(byte2line(12)) | catch | echo 'byte2line(12)' v:exception | endtry
try | echo 'byte2line(13)' string(byte2line(13)) | catch | echo 'byte2line(13)' v:exception | endtry
try | echo 'byte2line(14)' string(byte2line(14)) | catch | echo 'byte2line(14)' v:exception | endtry
try | echo 'byte2line(15)' string(byte2line(15)) | catch | echo 'byte2line(15)' v:exception | endtry
try | echo 'byte2line(16)' string(byte2line(16)) | catch | echo 'byte2line(16)' v:exception | endtry
try | echo 'byte2line(17)' string(byte2line(17)) | catch | echo 'byte2line(17)' v:exception | endtry
try | echo 'byte2line(18)' string(byte2line(18)) | catch | echo 'byte2line(18)' v:exception | endtry
try | echo 'byte2line(19)' string(byte2line(19)) | catch | echo 'byte2line(19)' v:exception | endtry
try | echo 'byte2line(20)' string(byte2line(20)) | catch | echo 'byte2line(20)' v:exception | endtry
try | echo 'byte2line(21)' string(byte2line(21)) | catch | echo 'byte2line(21)' v:exception | endtry
try | echo 'byte2line(22)' string(byte2line(22)) | catch | echo 'byte2line(22)' v:exception | endtry
try | echo 'byte2line(23)' string(byte2line(23)) | catch | echo 'byte2line(23)' v:exception | endtry
try | echo 'byte2line(24)' string(byte2line(24)) | catch | echo 'byte2line(24)' v:exception | endtry
try | echo 'byte2line(25)' string(byte2line(25)) | catch | echo 'byte2line(25)' v:exception | endtry
try | echo 'byte2line(26)' string(byte2line(26)) | catch | echo 'byte2line(26)' v:exception | endtry
try | echo 'byte2line(27)' string(byte2line(27)) | catch | echo 'byte2line(27)' v:exception | endtry
try | echo 'byte2line(28)' string(byte2line(28)) | catch | echo 'byte2line(28)' v:exception | endtry
try | echo 'byte2line(29)' string(byte2line(29)) | catch | echo 'byte2line(29)' v:exception | endtry
try | echo 'byte2line(30)' string(byte2line(30)) | catch | echo 'byte2line(30)' v:exception | endtry
try | echo 'byte2line(31)' string(byte2line(31)) | catch | echo 'byte2line(31)' v:exception | endtry
try | echo 'byte2line(32)' string(byte2line(32)) | catch | echo 'byte2line(32)' v:exception | endtry
try | echo 'byte2line(33)' string(byte2line(33)) | catch | echo 'byte2line(33)' v:exception | endtry
try | echo 'byte2line(34)' string(byte2line(34)) | catch | echo 'byte2line(34)' v:exception | endtry
try | echo 'byte2line(35)' string(byte2line(35)) | catch | echo 'byte2line(35)' v:exception | endtry
try | echo 'byte2line(36)' string(byte2line(36)) | catch | echo 'byte2line(36)' v:exception | endtry
try | echo 'byte2line(37)' string(byte2line(37)) | catch | echo 'byte2line(37)' v:exception | endtry
try | echo 'byte2line(38)' string(byte2line(38)) | catch | echo 'byte2line(38)' v:exception | endtry
try | echo 'byte2line(39)' string(byte2line(39)) | catch | echo 'byte2line(39)' v:exception | endtry
try | echo 'byte2line(40)' string(byte2line(40)) | catch | echo 'byte2line(40)' v:exception | endtry
try | echo 'byte2line(41)' string(byte2line(41)) | catch | echo 'byte2line(41)' v:exception | endtry
try | echo 'byte2line(42)' string(byte2line(42)) | catch | echo 'byte2line(42)' v:exception | endtry
try | echo 'byte2line(43)' string(byte2line(43)) | catch | echo 'byte2line(43)' v:exception | endtry
try | echo 'byte2line(44)' string(byte2line(44)) | catch | echo 'byte2line(44)' v:exception | endtry
try | echo 'byte2line(45)' string(byte2line(45)) | catch | echo 'byte2line(45)' v:exception | endtry
try | echo 'byte2line(46)' string(byte2line(46)) | catch | echo 'byte2line(46)' v:exception | endtry
try | echo 'byte2line(47)' string(byte2line(47)) | catch | echo 'byte2line(47)' v:exception | endtry
try | echo 'byte2line(48)' string(byte2line(48)) | catch | echo 'byte2line(48)' v:exception | endtry
try | echo 'byte2line(49)' string(byte2line(49)) | catch | echo 'byte2line(49)' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
set binary noeol
try | echo 'line2byte(-1)' string(line2byte(-1)) | catch | echo 'line2byte(-1)' v:exception | endtry
try | echo 'line2byte(0)' string(line2byte(0)) | catch | echo 'line2byte(0)' v:exception | endtry
try | echo 'line2byte(1)' string(line2byte(1)) | catch | echo 'line2byte(1)' v:exception | endtry
try | echo 'line2byte(2)' string(line2byte(2)) | catch | echo 'line2byte(2)' v:exception | endtry
try | echo 'line2byte(3)' string(line2byte(3)) | catch | echo 'line2byte(3)' v:exception | endtry
try | echo 'line2byte(4)' string(line2byte(4)) | catch | echo 'line2byte(4)' v:exception | endtry
try | echo 'line2byte(5)' string(line2byte(5)) | catch | echo 'line2byte(5)' v:exception | endtry
try | echo 'line2byte(6)' string(line2byte(6)) | catch | echo 'line2byte(6)' v:exception | endtry
try | echo 'line2byte(7)' string(line2byte(7)) | catch | echo 'line2byte(7)' v:exception | endtry
try | echo 'line2byte(8)' string(line2byte(8)) | catch | echo 'line2byte(8)' v:exception | endtry
try | echo 'line2byte(9)' string(line2byte(9)) | catch | echo 'line2byte(9)' v:exception | endtry
try | echo 'line2byte("$")' string(line2byte("$")) | catch | echo 'line2byte("$")' v:exception | endtry
try | echo 'line2byte(".")' string(line2byte(".")) | catch | echo 'line2byte(".")' v:exception | endtry
try | echo 'line2byte("x")' string(line2byte("x")) | catch | echo 'line2byte("x")' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
set binary noeol
try | echo 'byte2line(-1)' string(byte2line(-1)) | catch | echo 'byte2line(-1)' v:exception | endtry
try | echo 'byte2line(0)' string(byte2line(0)) | catch | echo 'byte2line(0)' v:exception | endtry
try | echo 'byte2line(1)' string(byte2line(1)) | catch | echo 'byte2line(1)' v:exception | endtry
try | echo 'byte2line(2)' string(byte2line(2)) | catch | echo 'byte2line(2)' v:exception | endtry
try | echo 'byte2line(3)' string(byte2line(3)) | catch | echo 'byte2line(3)' v:exception | endtry
try | echo 'byte2line(4)' string(byte2line(4)) | catch | echo 'byte2line(4)' v:exception | endtry
try | echo 'byte2line(5)' string(byte2line(5)) | catch | echo 'byte2line(5)' v:exception | endtry
try | echo 'byte2line(6)' string(byte2line(6)) | catch | echo 'byte2line(6)' v:exception | endtry
try | echo 'byte2line(7)' string(byte2line(7)) | catch | echo 'byte2line(7)' v:exception | endtry
try | echo 'byte2line(8)' string(byte2line(8)) | catch | echo 'byte2line(8)' v:exception | endtry
try | echo 'byte2line(9)' string(byte2line(9)) | catch | echo 'byte2line(9)' v:exception | endtry
try | echo 'byte2line(10)' string(byte2line(10)) | catch | echo 'byte2line(10)' v:exception | endtry
try | echo 'byte2line(11)' string(byte2line(11)) | catch | echo 'byte2line(11)' v:exception | endtry
try | echo 'byte2line(12)' string(byte2line(12)) | catch | echo 'byte2line(12)' v:exception | endtry
try | echo 'byte2line(13)' string(byte2line(13)) | catch | echo 'byte2line(13)' v:exception | endtry
try | echo 'byte2line(14)' string(byte2line(14)) | catch | echo 'byte2line(14)' v:exception | endtry
try | echo 'byte2line(15)' string(byte2line(15)) | catch | echo 'byte2line(15)' v:exception | endtry
try | echo 'byte2line(16)' string(byte2line(16)) | catch | echo 'byte2line(16)' v:exception | endtry
try | echo 'byte2line(17)' string(byte2line(17)) | catch | echo 'byte2line(17)' v:exception | endtry
try | echo 'byte2line(18)' string(byte2line(18)) | catch | echo 'byte2line(18)' v:exception | endtry
try | echo 'byte2line(19)' string(byte2line(19)) | catch | echo 'byte2line(19)' v:exception | endtry
try | echo 'byte2line(20)' string(byte2line(20)) | catch | echo 'byte2line(20)' v:exception | endtry
try | echo 'byte2line(21)' string(byte2line(21)) | catch | echo 'byte2line(21)' v:exception | endtry
try | echo 'byte2line(22)' string(byte2line(22)) | catch | echo 'byte2line(22)' v:exception | endtry
try | echo 'byte2line(23)' string(byte2line(23)) | catch | echo 'byte2line(23)' v:exception | endtry
try | echo 'byte2line(24)' string(byte2line(24)) | catch | echo 'byte2line(24)' v:exception | endtry
try | echo 'byte2line(25)' string(byte2line(25)) | catch | echo 'byte2line(25)' v:exception | endtry
try | echo 'byte2line(26)' string(byte2line(26)) | catch | echo 'byte2line(26)' v:exception | endtry
try | echo 'byte2line(27)' string(byte2line(27)) | catch | echo 'byte2line(27)' v:exception | endtry
try | echo 'byte2line(28)' string(byte2line(28)) | catch | echo 'byte2line(28)' v:exception | endtry
try | echo 'byte2line(29)' string(byte2line(29)) | catch | echo 'byte2line(29)' v:exception | endtry
try | echo 'byte2line(30)' string(byte2line(30)) | catch | echo 'byte2line(30)' v:exception | endtry
try | echo 'byte2line(31)' string(byte2line(31)) | catch | echo 'byte2line(31)' v:exception | endtry
try | echo 'byte2line(32)' string(byte2line(32)) | catch | echo 'byte2line(32)' v:exception | endtry
try | echo 'byte2line(33)' string(byte2line(33)) | catch | echo 'byte2line(33)' v:exception | endtry
try | echo 'byte2line(34)' string(byte2line(34)) | catch | echo 'byte2line(34)' v:exception | endtry
try | echo 'byte2line(35)' string(byte2line(35)) | catch | echo 'byte2line(35)' v:exception | endtry
try | echo 'byte2line(36)' string(byte2line(36)) | catch | echo 'byte2line(36)' v:exception | endtry
try | echo 'byte2line(37)' string(byte2line(37)) | catch | echo 'byte2line(37)' v:exception | endtry
try | echo 'byte2line(38)' string(byte2line(38)) | catch | echo 'byte2line(38)' v:exception | endtry
try | echo 'byte2line(39)' string(byte2line(39)) | catch | echo 'byte2line(39)' v:exception | endtry
try | echo 'byte2line(40)' string(byte2line(40)) | catch | echo 'byte2line(40)' v:exception | endtry
try | echo 'byte2line(41)' string(byte2line(41)) | catch | echo 'byte2line(41)' v:exception | endtry
try | echo 'byte2line(42)' string(byte2line(42)) | catch | echo 'byte2line(42)' v:exception | endtry
try | echo 'byte2line(43)' string(byte2line(43)) | catch | echo 'byte2line(43)' v:exception | endtry
try | echo 'byte2line(44)' string(byte2line(44)) | catch | echo 'byte2line(44)' v:exception | endtry
try | echo 'byte2line(45)' string(byte2line(45)) | catch | echo 'byte2line(45)' v:exception | endtry
try | echo 'byte2line(46)' string(byte2line(46)) | catch | echo 'byte2line(46)' v:exception | endtry
try | echo 'byte2line(47)' string(byte2line(47)) | catch | echo 'byte2line(47)' v:exception | endtry
try | echo 'byte2line(48)' string(byte2line(48)) | catch | echo 'byte2line(48)' v:exception | endtry
try | echo 'byte2line(49)' string(byte2line(49)) | catch | echo 'byte2line(49)' v:exception | endtry
"---
call setline(1, 'ab')
%d
try | echo 'line2byte(1)' string(line2byte(1)) | catch | echo 'line2byte(1)' v:exception | endtry
try | echo 'line2byte(2)' string(line2byte(2)) | catch | echo 'line2byte(2)' v:exception | endtry
try | echo 'byte2line(1)' string(byte2line(1)) | catch | echo 'byte2line(1)' v:exception | endtry
try | echo 'byte2line(2)' string(byte2line(2)) | catch | echo 'byte2line(2)' v:exception | endtry
"---
call setline(1, '')
try | echo 'line2byte(1)' string(line2byte(1)) | catch | echo 'line2byte(1)' v:exception | endtry
try | echo 'line2byte(2)' string(line2byte(2)) | catch | echo 'line2byte(2)' v:exception | endtry
try | echo 'byte2line(1)' string(byte2line(1)) | catch | echo 'byte2line(1)' v:exception | endtry
try | echo 'byte2line(2)' string(byte2line(2)) | catch | echo 'byte2line(2)' v:exception | endtry
"---
try | echo 'line2byte([])' string(line2byte([])) | catch | echo 'line2byte([])' v:exception | endtry
try | echo 'line2byte({})' string(line2byte({})) | catch | echo 'line2byte({})' v:exception | endtry
try | echo 'line2byte(1.5)' string(line2byte(1.5)) | catch | echo 'line2byte(1.5)' v:exception | endtry
try | echo 'byte2line([])' string(byte2line([])) | catch | echo 'byte2line([])' v:exception | endtry
try | echo 'byte2line(''3'')' string(byte2line('3')) | catch | echo 'byte2line(''3'')' v:exception | endtry
try | echo 'byte2line(v:null)' string(byte2line(v:null)) | catch | echo 'byte2line(v:null)' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
try | echo 'nextnonblank(-1)' string(nextnonblank(-1)) | catch | echo 'nextnonblank(-1)' v:exception | endtry
try | echo 'nextnonblank(0)' string(nextnonblank(0)) | catch | echo 'nextnonblank(0)' v:exception | endtry
try | echo 'nextnonblank(1)' string(nextnonblank(1)) | catch | echo 'nextnonblank(1)' v:exception | endtry
try | echo 'nextnonblank(2)' string(nextnonblank(2)) | catch | echo 'nextnonblank(2)' v:exception | endtry
try | echo 'nextnonblank(3)' string(nextnonblank(3)) | catch | echo 'nextnonblank(3)' v:exception | endtry
try | echo 'nextnonblank(4)' string(nextnonblank(4)) | catch | echo 'nextnonblank(4)' v:exception | endtry
try | echo 'nextnonblank(5)' string(nextnonblank(5)) | catch | echo 'nextnonblank(5)' v:exception | endtry
try | echo 'nextnonblank(6)' string(nextnonblank(6)) | catch | echo 'nextnonblank(6)' v:exception | endtry
try | echo 'nextnonblank(7)' string(nextnonblank(7)) | catch | echo 'nextnonblank(7)' v:exception | endtry
try | echo 'nextnonblank(8)' string(nextnonblank(8)) | catch | echo 'nextnonblank(8)' v:exception | endtry
try | echo 'nextnonblank(9)' string(nextnonblank(9)) | catch | echo 'nextnonblank(9)' v:exception | endtry
try | echo 'prevnonblank(-1)' string(prevnonblank(-1)) | catch | echo 'prevnonblank(-1)' v:exception | endtry
try | echo 'prevnonblank(0)' string(prevnonblank(0)) | catch | echo 'prevnonblank(0)' v:exception | endtry
try | echo 'prevnonblank(1)' string(prevnonblank(1)) | catch | echo 'prevnonblank(1)' v:exception | endtry
try | echo 'prevnonblank(2)' string(prevnonblank(2)) | catch | echo 'prevnonblank(2)' v:exception | endtry
try | echo 'prevnonblank(3)' string(prevnonblank(3)) | catch | echo 'prevnonblank(3)' v:exception | endtry
try | echo 'prevnonblank(4)' string(prevnonblank(4)) | catch | echo 'prevnonblank(4)' v:exception | endtry
try | echo 'prevnonblank(5)' string(prevnonblank(5)) | catch | echo 'prevnonblank(5)' v:exception | endtry
try | echo 'prevnonblank(6)' string(prevnonblank(6)) | catch | echo 'prevnonblank(6)' v:exception | endtry
try | echo 'prevnonblank(7)' string(prevnonblank(7)) | catch | echo 'prevnonblank(7)' v:exception | endtry
try | echo 'prevnonblank(8)' string(prevnonblank(8)) | catch | echo 'prevnonblank(8)' v:exception | endtry
try | echo 'prevnonblank(9)' string(prevnonblank(9)) | catch | echo 'prevnonblank(9)' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(5, 1)
try | echo 'nextnonblank(''.'')' string(nextnonblank('.')) | catch | echo 'nextnonblank(''.'')' v:exception | endtry
try | echo 'prevnonblank(''.'')' string(prevnonblank('.')) | catch | echo 'prevnonblank(''.'')' v:exception | endtry
try | echo 'nextnonblank(''$'')' string(nextnonblank('$')) | catch | echo 'nextnonblank(''$'')' v:exception | endtry
try | echo 'prevnonblank(''$'')' string(prevnonblank('$')) | catch | echo 'prevnonblank(''$'')' v:exception | endtry
try | echo 'nextnonblank(''x'')' string(nextnonblank('x')) | catch | echo 'nextnonblank(''x'')' v:exception | endtry
try | echo 'prevnonblank([])' string(prevnonblank([])) | catch | echo 'prevnonblank([])' v:exception | endtry
try | echo 'nextnonblank({})' string(nextnonblank({})) | catch | echo 'nextnonblank({})' v:exception | endtry
"---
try | echo 'nextnonblank(1)' string(nextnonblank(1)) | catch | echo 'nextnonblank(1)' v:exception | endtry
try | echo 'prevnonblank(1)' string(prevnonblank(1)) | catch | echo 'prevnonblank(1)' v:exception | endtry
try | echo 'nextnonblank(0)' string(nextnonblank(0)) | catch | echo 'nextnonblank(0)' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(1, 1)
try | echo 'col(''.'')' string(col('.')) | catch | echo 'col(''.'')' v:exception | endtry
try | echo 'charcol(''.'')' string(charcol('.')) | catch | echo 'charcol(''.'')' v:exception | endtry
try | echo 'charcol(''$'')' string(charcol('$')) | catch | echo 'charcol(''$'')' v:exception | endtry
try | echo 'getcharpos(''.'')' string(getcharpos('.')) | catch | echo 'getcharpos(''.'')' v:exception | endtry
try | echo 'getcursorcharpos()' string(getcursorcharpos()) | catch | echo 'getcursorcharpos()' v:exception | endtry
try | echo 'getcursorcharpos(0)' string(getcursorcharpos(0)) | catch | echo 'getcursorcharpos(0)' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
try | echo 'charcol([4, 3])' string(charcol([4, 3])) | catch | echo 'charcol([4, 3])' v:exception | endtry
try | echo 'charcol([4, ''$''])' string(charcol([4, '$'])) | catch | echo 'charcol([4, ''$''])' v:exception | endtry
try | echo 'charcol([6, 4])' string(charcol([6, 4])) | catch | echo 'charcol([6, 4])' v:exception | endtry
try | echo 'charcol([6, 5])' string(charcol([6, 5])) | catch | echo 'charcol([6, 5])' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(1, 4)
try | echo 'col(''.'')' string(col('.')) | catch | echo 'col(''.'')' v:exception | endtry
try | echo 'charcol(''.'')' string(charcol('.')) | catch | echo 'charcol(''.'')' v:exception | endtry
try | echo 'charcol(''$'')' string(charcol('$')) | catch | echo 'charcol(''$'')' v:exception | endtry
try | echo 'getcharpos(''.'')' string(getcharpos('.')) | catch | echo 'getcharpos(''.'')' v:exception | endtry
try | echo 'getcursorcharpos()' string(getcursorcharpos()) | catch | echo 'getcursorcharpos()' v:exception | endtry
try | echo 'getcursorcharpos(0)' string(getcursorcharpos(0)) | catch | echo 'getcursorcharpos(0)' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
try | echo 'charcol([4, 3])' string(charcol([4, 3])) | catch | echo 'charcol([4, 3])' v:exception | endtry
try | echo 'charcol([4, ''$''])' string(charcol([4, '$'])) | catch | echo 'charcol([4, ''$''])' v:exception | endtry
try | echo 'charcol([6, 4])' string(charcol([6, 4])) | catch | echo 'charcol([6, 4])' v:exception | endtry
try | echo 'charcol([6, 5])' string(charcol([6, 5])) | catch | echo 'charcol([6, 5])' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(3, 3)
try | echo 'col(''.'')' string(col('.')) | catch | echo 'col(''.'')' v:exception | endtry
try | echo 'charcol(''.'')' string(charcol('.')) | catch | echo 'charcol(''.'')' v:exception | endtry
try | echo 'charcol(''$'')' string(charcol('$')) | catch | echo 'charcol(''$'')' v:exception | endtry
try | echo 'getcharpos(''.'')' string(getcharpos('.')) | catch | echo 'getcharpos(''.'')' v:exception | endtry
try | echo 'getcursorcharpos()' string(getcursorcharpos()) | catch | echo 'getcursorcharpos()' v:exception | endtry
try | echo 'getcursorcharpos(0)' string(getcursorcharpos(0)) | catch | echo 'getcursorcharpos(0)' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
try | echo 'charcol([4, 3])' string(charcol([4, 3])) | catch | echo 'charcol([4, 3])' v:exception | endtry
try | echo 'charcol([4, ''$''])' string(charcol([4, '$'])) | catch | echo 'charcol([4, ''$''])' v:exception | endtry
try | echo 'charcol([6, 4])' string(charcol([6, 4])) | catch | echo 'charcol([6, 4])' v:exception | endtry
try | echo 'charcol([6, 5])' string(charcol([6, 5])) | catch | echo 'charcol([6, 5])' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(4, 2)
try | echo 'col(''.'')' string(col('.')) | catch | echo 'col(''.'')' v:exception | endtry
try | echo 'charcol(''.'')' string(charcol('.')) | catch | echo 'charcol(''.'')' v:exception | endtry
try | echo 'charcol(''$'')' string(charcol('$')) | catch | echo 'charcol(''$'')' v:exception | endtry
try | echo 'getcharpos(''.'')' string(getcharpos('.')) | catch | echo 'getcharpos(''.'')' v:exception | endtry
try | echo 'getcursorcharpos()' string(getcursorcharpos()) | catch | echo 'getcursorcharpos()' v:exception | endtry
try | echo 'getcursorcharpos(0)' string(getcursorcharpos(0)) | catch | echo 'getcursorcharpos(0)' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
try | echo 'charcol([4, 3])' string(charcol([4, 3])) | catch | echo 'charcol([4, 3])' v:exception | endtry
try | echo 'charcol([4, ''$''])' string(charcol([4, '$'])) | catch | echo 'charcol([4, ''$''])' v:exception | endtry
try | echo 'charcol([6, 4])' string(charcol([6, 4])) | catch | echo 'charcol([6, 4])' v:exception | endtry
try | echo 'charcol([6, 5])' string(charcol([6, 5])) | catch | echo 'charcol([6, 5])' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(4, 3)
try | echo 'col(''.'')' string(col('.')) | catch | echo 'col(''.'')' v:exception | endtry
try | echo 'charcol(''.'')' string(charcol('.')) | catch | echo 'charcol(''.'')' v:exception | endtry
try | echo 'charcol(''$'')' string(charcol('$')) | catch | echo 'charcol(''$'')' v:exception | endtry
try | echo 'getcharpos(''.'')' string(getcharpos('.')) | catch | echo 'getcharpos(''.'')' v:exception | endtry
try | echo 'getcursorcharpos()' string(getcursorcharpos()) | catch | echo 'getcursorcharpos()' v:exception | endtry
try | echo 'getcursorcharpos(0)' string(getcursorcharpos(0)) | catch | echo 'getcursorcharpos(0)' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
try | echo 'charcol([4, 3])' string(charcol([4, 3])) | catch | echo 'charcol([4, 3])' v:exception | endtry
try | echo 'charcol([4, ''$''])' string(charcol([4, '$'])) | catch | echo 'charcol([4, ''$''])' v:exception | endtry
try | echo 'charcol([6, 4])' string(charcol([6, 4])) | catch | echo 'charcol([6, 4])' v:exception | endtry
try | echo 'charcol([6, 5])' string(charcol([6, 5])) | catch | echo 'charcol([6, 5])' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(4, 8)
try | echo 'col(''.'')' string(col('.')) | catch | echo 'col(''.'')' v:exception | endtry
try | echo 'charcol(''.'')' string(charcol('.')) | catch | echo 'charcol(''.'')' v:exception | endtry
try | echo 'charcol(''$'')' string(charcol('$')) | catch | echo 'charcol(''$'')' v:exception | endtry
try | echo 'getcharpos(''.'')' string(getcharpos('.')) | catch | echo 'getcharpos(''.'')' v:exception | endtry
try | echo 'getcursorcharpos()' string(getcursorcharpos()) | catch | echo 'getcursorcharpos()' v:exception | endtry
try | echo 'getcursorcharpos(0)' string(getcursorcharpos(0)) | catch | echo 'getcursorcharpos(0)' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
try | echo 'charcol([4, 3])' string(charcol([4, 3])) | catch | echo 'charcol([4, 3])' v:exception | endtry
try | echo 'charcol([4, ''$''])' string(charcol([4, '$'])) | catch | echo 'charcol([4, ''$''])' v:exception | endtry
try | echo 'charcol([6, 4])' string(charcol([6, 4])) | catch | echo 'charcol([6, 4])' v:exception | endtry
try | echo 'charcol([6, 5])' string(charcol([6, 5])) | catch | echo 'charcol([6, 5])' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(6, 2)
try | echo 'col(''.'')' string(col('.')) | catch | echo 'col(''.'')' v:exception | endtry
try | echo 'charcol(''.'')' string(charcol('.')) | catch | echo 'charcol(''.'')' v:exception | endtry
try | echo 'charcol(''$'')' string(charcol('$')) | catch | echo 'charcol(''$'')' v:exception | endtry
try | echo 'getcharpos(''.'')' string(getcharpos('.')) | catch | echo 'getcharpos(''.'')' v:exception | endtry
try | echo 'getcursorcharpos()' string(getcursorcharpos()) | catch | echo 'getcursorcharpos()' v:exception | endtry
try | echo 'getcursorcharpos(0)' string(getcursorcharpos(0)) | catch | echo 'getcursorcharpos(0)' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
try | echo 'charcol([4, 3])' string(charcol([4, 3])) | catch | echo 'charcol([4, 3])' v:exception | endtry
try | echo 'charcol([4, ''$''])' string(charcol([4, '$'])) | catch | echo 'charcol([4, ''$''])' v:exception | endtry
try | echo 'charcol([6, 4])' string(charcol([6, 4])) | catch | echo 'charcol([6, 4])' v:exception | endtry
try | echo 'charcol([6, 5])' string(charcol([6, 5])) | catch | echo 'charcol([6, 5])' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(6, 3)
try | echo 'col(''.'')' string(col('.')) | catch | echo 'col(''.'')' v:exception | endtry
try | echo 'charcol(''.'')' string(charcol('.')) | catch | echo 'charcol(''.'')' v:exception | endtry
try | echo 'charcol(''$'')' string(charcol('$')) | catch | echo 'charcol(''$'')' v:exception | endtry
try | echo 'getcharpos(''.'')' string(getcharpos('.')) | catch | echo 'getcharpos(''.'')' v:exception | endtry
try | echo 'getcursorcharpos()' string(getcursorcharpos()) | catch | echo 'getcursorcharpos()' v:exception | endtry
try | echo 'getcursorcharpos(0)' string(getcursorcharpos(0)) | catch | echo 'getcursorcharpos(0)' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
try | echo 'charcol([4, 3])' string(charcol([4, 3])) | catch | echo 'charcol([4, 3])' v:exception | endtry
try | echo 'charcol([4, ''$''])' string(charcol([4, '$'])) | catch | echo 'charcol([4, ''$''])' v:exception | endtry
try | echo 'charcol([6, 4])' string(charcol([6, 4])) | catch | echo 'charcol([6, 4])' v:exception | endtry
try | echo 'charcol([6, 5])' string(charcol([6, 5])) | catch | echo 'charcol([6, 5])' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(6, 4)
try | echo 'col(''.'')' string(col('.')) | catch | echo 'col(''.'')' v:exception | endtry
try | echo 'charcol(''.'')' string(charcol('.')) | catch | echo 'charcol(''.'')' v:exception | endtry
try | echo 'charcol(''$'')' string(charcol('$')) | catch | echo 'charcol(''$'')' v:exception | endtry
try | echo 'getcharpos(''.'')' string(getcharpos('.')) | catch | echo 'getcharpos(''.'')' v:exception | endtry
try | echo 'getcursorcharpos()' string(getcursorcharpos()) | catch | echo 'getcursorcharpos()' v:exception | endtry
try | echo 'getcursorcharpos(0)' string(getcursorcharpos(0)) | catch | echo 'getcursorcharpos(0)' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
try | echo 'charcol([4, 3])' string(charcol([4, 3])) | catch | echo 'charcol([4, 3])' v:exception | endtry
try | echo 'charcol([4, ''$''])' string(charcol([4, '$'])) | catch | echo 'charcol([4, ''$''])' v:exception | endtry
try | echo 'charcol([6, 4])' string(charcol([6, 4])) | catch | echo 'charcol([6, 4])' v:exception | endtry
try | echo 'charcol([6, 5])' string(charcol([6, 5])) | catch | echo 'charcol([6, 5])' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(7, 1)
try | echo 'col(''.'')' string(col('.')) | catch | echo 'col(''.'')' v:exception | endtry
try | echo 'charcol(''.'')' string(charcol('.')) | catch | echo 'charcol(''.'')' v:exception | endtry
try | echo 'charcol(''$'')' string(charcol('$')) | catch | echo 'charcol(''$'')' v:exception | endtry
try | echo 'getcharpos(''.'')' string(getcharpos('.')) | catch | echo 'getcharpos(''.'')' v:exception | endtry
try | echo 'getcursorcharpos()' string(getcursorcharpos()) | catch | echo 'getcursorcharpos()' v:exception | endtry
try | echo 'getcursorcharpos(0)' string(getcursorcharpos(0)) | catch | echo 'getcursorcharpos(0)' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
try | echo 'charcol([4, 3])' string(charcol([4, 3])) | catch | echo 'charcol([4, 3])' v:exception | endtry
try | echo 'charcol([4, ''$''])' string(charcol([4, '$'])) | catch | echo 'charcol([4, ''$''])' v:exception | endtry
try | echo 'charcol([6, 4])' string(charcol([6, 4])) | catch | echo 'charcol([6, 4])' v:exception | endtry
try | echo 'charcol([6, 5])' string(charcol([6, 5])) | catch | echo 'charcol([6, 5])' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(7, 2)
try | echo 'col(''.'')' string(col('.')) | catch | echo 'col(''.'')' v:exception | endtry
try | echo 'charcol(''.'')' string(charcol('.')) | catch | echo 'charcol(''.'')' v:exception | endtry
try | echo 'charcol(''$'')' string(charcol('$')) | catch | echo 'charcol(''$'')' v:exception | endtry
try | echo 'getcharpos(''.'')' string(getcharpos('.')) | catch | echo 'getcharpos(''.'')' v:exception | endtry
try | echo 'getcursorcharpos()' string(getcursorcharpos()) | catch | echo 'getcursorcharpos()' v:exception | endtry
try | echo 'getcursorcharpos(0)' string(getcursorcharpos(0)) | catch | echo 'getcursorcharpos(0)' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
try | echo 'charcol([4, 3])' string(charcol([4, 3])) | catch | echo 'charcol([4, 3])' v:exception | endtry
try | echo 'charcol([4, ''$''])' string(charcol([4, '$'])) | catch | echo 'charcol([4, ''$''])' v:exception | endtry
try | echo 'charcol([6, 4])' string(charcol([6, 4])) | catch | echo 'charcol([6, 4])' v:exception | endtry
try | echo 'charcol([6, 5])' string(charcol([6, 5])) | catch | echo 'charcol([6, 5])' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(2, 1)
try | echo 'col(''.'')' string(col('.')) | catch | echo 'col(''.'')' v:exception | endtry
try | echo 'charcol(''.'')' string(charcol('.')) | catch | echo 'charcol(''.'')' v:exception | endtry
try | echo 'charcol(''$'')' string(charcol('$')) | catch | echo 'charcol(''$'')' v:exception | endtry
try | echo 'getcharpos(''.'')' string(getcharpos('.')) | catch | echo 'getcharpos(''.'')' v:exception | endtry
try | echo 'getcursorcharpos()' string(getcursorcharpos()) | catch | echo 'getcursorcharpos()' v:exception | endtry
try | echo 'getcursorcharpos(0)' string(getcursorcharpos(0)) | catch | echo 'getcursorcharpos(0)' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
try | echo 'charcol([4, 3])' string(charcol([4, 3])) | catch | echo 'charcol([4, 3])' v:exception | endtry
try | echo 'charcol([4, ''$''])' string(charcol([4, '$'])) | catch | echo 'charcol([4, ''$''])' v:exception | endtry
try | echo 'charcol([6, 4])' string(charcol([6, 4])) | catch | echo 'charcol([6, 4])' v:exception | endtry
try | echo 'charcol([6, 5])' string(charcol([6, 5])) | catch | echo 'charcol([6, 5])' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(2, 1)
try | echo 'setcursorcharpos(1, 1)' string(setcursorcharpos(1, 1)) | catch | echo 'setcursorcharpos(1, 1)' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
try | echo 'getcursorcharpos()' string(getcursorcharpos()) | catch | echo 'getcursorcharpos()' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(4, 1)
try | echo 'setcursorcharpos([1, 1])' string(setcursorcharpos([1, 1])) | catch | echo 'setcursorcharpos([1, 1])' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(4, 1)
try | echo 'setcharpos(''.'', [0, 1, 1, 0])' string(setcharpos('.', [0, 1, 1, 0])) | catch | echo 'setcharpos(''.'', [0, 1, 1, 0])' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
try | echo 'getcharpos(''.'')' string(getcharpos('.')) | catch | echo 'getcharpos(''.'')' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
try | echo 'setcharpos("''a", [0, 1, 1, 0])' string(setcharpos("'a", [0, 1, 1, 0])) | catch | echo 'setcharpos("''a", [0, 1, 1, 0])' v:exception | endtry
try | echo 'getpos("''a")' string(getpos("'a")) | catch | echo 'getpos("''a")' v:exception | endtry
try | echo 'getcharpos("''a")' string(getcharpos("'a")) | catch | echo 'getcharpos("''a")' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(2, 1)
try | echo 'setcursorcharpos(1, 5)' string(setcursorcharpos(1, 5)) | catch | echo 'setcursorcharpos(1, 5)' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
try | echo 'getcursorcharpos()' string(getcursorcharpos()) | catch | echo 'getcursorcharpos()' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(4, 1)
try | echo 'setcursorcharpos([1, 5])' string(setcursorcharpos([1, 5])) | catch | echo 'setcursorcharpos([1, 5])' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(4, 1)
try | echo 'setcharpos(''.'', [0, 1, 5, 0])' string(setcharpos('.', [0, 1, 5, 0])) | catch | echo 'setcharpos(''.'', [0, 1, 5, 0])' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
try | echo 'getcharpos(''.'')' string(getcharpos('.')) | catch | echo 'getcharpos(''.'')' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
try | echo 'setcharpos("''a", [0, 1, 5, 0])' string(setcharpos("'a", [0, 1, 5, 0])) | catch | echo 'setcharpos("''a", [0, 1, 5, 0])' v:exception | endtry
try | echo 'getpos("''a")' string(getpos("'a")) | catch | echo 'getpos("''a")' v:exception | endtry
try | echo 'getcharpos("''a")' string(getcharpos("'a")) | catch | echo 'getcharpos("''a")' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(2, 1)
try | echo 'setcursorcharpos(4, 2)' string(setcursorcharpos(4, 2)) | catch | echo 'setcursorcharpos(4, 2)' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
try | echo 'getcursorcharpos()' string(getcursorcharpos()) | catch | echo 'getcursorcharpos()' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(4, 1)
try | echo 'setcursorcharpos([4, 2])' string(setcursorcharpos([4, 2])) | catch | echo 'setcursorcharpos([4, 2])' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(4, 1)
try | echo 'setcharpos(''.'', [0, 4, 2, 0])' string(setcharpos('.', [0, 4, 2, 0])) | catch | echo 'setcharpos(''.'', [0, 4, 2, 0])' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
try | echo 'getcharpos(''.'')' string(getcharpos('.')) | catch | echo 'getcharpos(''.'')' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
try | echo 'setcharpos("''a", [0, 4, 2, 0])' string(setcharpos("'a", [0, 4, 2, 0])) | catch | echo 'setcharpos("''a", [0, 4, 2, 0])' v:exception | endtry
try | echo 'getpos("''a")' string(getpos("'a")) | catch | echo 'getpos("''a")' v:exception | endtry
try | echo 'getcharpos("''a")' string(getcharpos("'a")) | catch | echo 'getcharpos("''a")' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(2, 1)
try | echo 'setcursorcharpos(4, 6)' string(setcursorcharpos(4, 6)) | catch | echo 'setcursorcharpos(4, 6)' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
try | echo 'getcursorcharpos()' string(getcursorcharpos()) | catch | echo 'getcursorcharpos()' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(4, 1)
try | echo 'setcursorcharpos([4, 6])' string(setcursorcharpos([4, 6])) | catch | echo 'setcursorcharpos([4, 6])' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(4, 1)
try | echo 'setcharpos(''.'', [0, 4, 6, 0])' string(setcharpos('.', [0, 4, 6, 0])) | catch | echo 'setcharpos(''.'', [0, 4, 6, 0])' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
try | echo 'getcharpos(''.'')' string(getcharpos('.')) | catch | echo 'getcharpos(''.'')' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
try | echo 'setcharpos("''a", [0, 4, 6, 0])' string(setcharpos("'a", [0, 4, 6, 0])) | catch | echo 'setcharpos("''a", [0, 4, 6, 0])' v:exception | endtry
try | echo 'getpos("''a")' string(getpos("'a")) | catch | echo 'getpos("''a")' v:exception | endtry
try | echo 'getcharpos("''a")' string(getcharpos("'a")) | catch | echo 'getcharpos("''a")' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(2, 1)
try | echo 'setcursorcharpos(4, 12)' string(setcursorcharpos(4, 12)) | catch | echo 'setcursorcharpos(4, 12)' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
try | echo 'getcursorcharpos()' string(getcursorcharpos()) | catch | echo 'getcursorcharpos()' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(4, 1)
try | echo 'setcursorcharpos([4, 12])' string(setcursorcharpos([4, 12])) | catch | echo 'setcursorcharpos([4, 12])' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(4, 1)
try | echo 'setcharpos(''.'', [0, 4, 12, 0])' string(setcharpos('.', [0, 4, 12, 0])) | catch | echo 'setcharpos(''.'', [0, 4, 12, 0])' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
try | echo 'getcharpos(''.'')' string(getcharpos('.')) | catch | echo 'getcharpos(''.'')' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
try | echo 'setcharpos("''a", [0, 4, 12, 0])' string(setcharpos("'a", [0, 4, 12, 0])) | catch | echo 'setcharpos("''a", [0, 4, 12, 0])' v:exception | endtry
try | echo 'getpos("''a")' string(getpos("'a")) | catch | echo 'getpos("''a")' v:exception | endtry
try | echo 'getcharpos("''a")' string(getcharpos("'a")) | catch | echo 'getcharpos("''a")' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(2, 1)
try | echo 'setcursorcharpos(6, 2)' string(setcursorcharpos(6, 2)) | catch | echo 'setcursorcharpos(6, 2)' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
try | echo 'getcursorcharpos()' string(getcursorcharpos()) | catch | echo 'getcursorcharpos()' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(4, 1)
try | echo 'setcursorcharpos([6, 2])' string(setcursorcharpos([6, 2])) | catch | echo 'setcursorcharpos([6, 2])' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(4, 1)
try | echo 'setcharpos(''.'', [0, 6, 2, 0])' string(setcharpos('.', [0, 6, 2, 0])) | catch | echo 'setcharpos(''.'', [0, 6, 2, 0])' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
try | echo 'getcharpos(''.'')' string(getcharpos('.')) | catch | echo 'getcharpos(''.'')' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
try | echo 'setcharpos("''a", [0, 6, 2, 0])' string(setcharpos("'a", [0, 6, 2, 0])) | catch | echo 'setcharpos("''a", [0, 6, 2, 0])' v:exception | endtry
try | echo 'getpos("''a")' string(getpos("'a")) | catch | echo 'getpos("''a")' v:exception | endtry
try | echo 'getcharpos("''a")' string(getcharpos("'a")) | catch | echo 'getcharpos("''a")' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(2, 1)
try | echo 'setcursorcharpos(6, 3)' string(setcursorcharpos(6, 3)) | catch | echo 'setcursorcharpos(6, 3)' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
try | echo 'getcursorcharpos()' string(getcursorcharpos()) | catch | echo 'getcursorcharpos()' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(4, 1)
try | echo 'setcursorcharpos([6, 3])' string(setcursorcharpos([6, 3])) | catch | echo 'setcursorcharpos([6, 3])' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(4, 1)
try | echo 'setcharpos(''.'', [0, 6, 3, 0])' string(setcharpos('.', [0, 6, 3, 0])) | catch | echo 'setcharpos(''.'', [0, 6, 3, 0])' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
try | echo 'getcharpos(''.'')' string(getcharpos('.')) | catch | echo 'getcharpos(''.'')' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
try | echo 'setcharpos("''a", [0, 6, 3, 0])' string(setcharpos("'a", [0, 6, 3, 0])) | catch | echo 'setcharpos("''a", [0, 6, 3, 0])' v:exception | endtry
try | echo 'getpos("''a")' string(getpos("'a")) | catch | echo 'getpos("''a")' v:exception | endtry
try | echo 'getcharpos("''a")' string(getcharpos("'a")) | catch | echo 'getcharpos("''a")' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(2, 1)
try | echo 'setcursorcharpos(6, 5)' string(setcursorcharpos(6, 5)) | catch | echo 'setcursorcharpos(6, 5)' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
try | echo 'getcursorcharpos()' string(getcursorcharpos()) | catch | echo 'getcursorcharpos()' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(4, 1)
try | echo 'setcursorcharpos([6, 5])' string(setcursorcharpos([6, 5])) | catch | echo 'setcursorcharpos([6, 5])' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(4, 1)
try | echo 'setcharpos(''.'', [0, 6, 5, 0])' string(setcharpos('.', [0, 6, 5, 0])) | catch | echo 'setcharpos(''.'', [0, 6, 5, 0])' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
try | echo 'getcharpos(''.'')' string(getcharpos('.')) | catch | echo 'getcharpos(''.'')' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
try | echo 'setcharpos("''a", [0, 6, 5, 0])' string(setcharpos("'a", [0, 6, 5, 0])) | catch | echo 'setcharpos("''a", [0, 6, 5, 0])' v:exception | endtry
try | echo 'getpos("''a")' string(getpos("'a")) | catch | echo 'getpos("''a")' v:exception | endtry
try | echo 'getcharpos("''a")' string(getcharpos("'a")) | catch | echo 'getcharpos("''a")' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(2, 1)
try | echo 'setcursorcharpos(6, 9)' string(setcursorcharpos(6, 9)) | catch | echo 'setcursorcharpos(6, 9)' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
try | echo 'getcursorcharpos()' string(getcursorcharpos()) | catch | echo 'getcursorcharpos()' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(4, 1)
try | echo 'setcursorcharpos([6, 9])' string(setcursorcharpos([6, 9])) | catch | echo 'setcursorcharpos([6, 9])' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(4, 1)
try | echo 'setcharpos(''.'', [0, 6, 9, 0])' string(setcharpos('.', [0, 6, 9, 0])) | catch | echo 'setcharpos(''.'', [0, 6, 9, 0])' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
try | echo 'getcharpos(''.'')' string(getcharpos('.')) | catch | echo 'getcharpos(''.'')' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
try | echo 'setcharpos("''a", [0, 6, 9, 0])' string(setcharpos("'a", [0, 6, 9, 0])) | catch | echo 'setcharpos("''a", [0, 6, 9, 0])' v:exception | endtry
try | echo 'getpos("''a")' string(getpos("'a")) | catch | echo 'getpos("''a")' v:exception | endtry
try | echo 'getcharpos("''a")' string(getcharpos("'a")) | catch | echo 'getcharpos("''a")' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(2, 1)
try | echo 'setcursorcharpos(7, 2)' string(setcursorcharpos(7, 2)) | catch | echo 'setcursorcharpos(7, 2)' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
try | echo 'getcursorcharpos()' string(getcursorcharpos()) | catch | echo 'getcursorcharpos()' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(4, 1)
try | echo 'setcursorcharpos([7, 2])' string(setcursorcharpos([7, 2])) | catch | echo 'setcursorcharpos([7, 2])' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(4, 1)
try | echo 'setcharpos(''.'', [0, 7, 2, 0])' string(setcharpos('.', [0, 7, 2, 0])) | catch | echo 'setcharpos(''.'', [0, 7, 2, 0])' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
try | echo 'getcharpos(''.'')' string(getcharpos('.')) | catch | echo 'getcharpos(''.'')' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
try | echo 'setcharpos("''a", [0, 7, 2, 0])' string(setcharpos("'a", [0, 7, 2, 0])) | catch | echo 'setcharpos("''a", [0, 7, 2, 0])' v:exception | endtry
try | echo 'getpos("''a")' string(getpos("'a")) | catch | echo 'getpos("''a")' v:exception | endtry
try | echo 'getcharpos("''a")' string(getcharpos("'a")) | catch | echo 'getcharpos("''a")' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(2, 1)
try | echo 'setcursorcharpos(7, 3)' string(setcursorcharpos(7, 3)) | catch | echo 'setcursorcharpos(7, 3)' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
try | echo 'getcursorcharpos()' string(getcursorcharpos()) | catch | echo 'getcursorcharpos()' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(4, 1)
try | echo 'setcursorcharpos([7, 3])' string(setcursorcharpos([7, 3])) | catch | echo 'setcursorcharpos([7, 3])' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(4, 1)
try | echo 'setcharpos(''.'', [0, 7, 3, 0])' string(setcharpos('.', [0, 7, 3, 0])) | catch | echo 'setcharpos(''.'', [0, 7, 3, 0])' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
try | echo 'getcharpos(''.'')' string(getcharpos('.')) | catch | echo 'getcharpos(''.'')' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
try | echo 'setcharpos("''a", [0, 7, 3, 0])' string(setcharpos("'a", [0, 7, 3, 0])) | catch | echo 'setcharpos("''a", [0, 7, 3, 0])' v:exception | endtry
try | echo 'getpos("''a")' string(getpos("'a")) | catch | echo 'getpos("''a")' v:exception | endtry
try | echo 'getcharpos("''a")' string(getcharpos("'a")) | catch | echo 'getcharpos("''a")' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(2, 1)
try | echo 'setcursorcharpos(0, 3)' string(setcursorcharpos(0, 3)) | catch | echo 'setcursorcharpos(0, 3)' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
try | echo 'getcursorcharpos()' string(getcursorcharpos()) | catch | echo 'getcursorcharpos()' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(4, 1)
try | echo 'setcursorcharpos([0, 3])' string(setcursorcharpos([0, 3])) | catch | echo 'setcursorcharpos([0, 3])' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(4, 1)
try | echo 'setcharpos(''.'', [0, 0, 3, 0])' string(setcharpos('.', [0, 0, 3, 0])) | catch | echo 'setcharpos(''.'', [0, 0, 3, 0])' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
try | echo 'getcharpos(''.'')' string(getcharpos('.')) | catch | echo 'getcharpos(''.'')' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
try | echo 'setcharpos("''a", [0, 0, 3, 0])' string(setcharpos("'a", [0, 0, 3, 0])) | catch | echo 'setcharpos("''a", [0, 0, 3, 0])' v:exception | endtry
try | echo 'getpos("''a")' string(getpos("'a")) | catch | echo 'getpos("''a")' v:exception | endtry
try | echo 'getcharpos("''a")' string(getcharpos("'a")) | catch | echo 'getcharpos("''a")' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(2, 1)
try | echo 'setcursorcharpos(9, 1)' string(setcursorcharpos(9, 1)) | catch | echo 'setcursorcharpos(9, 1)' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
try | echo 'getcursorcharpos()' string(getcursorcharpos()) | catch | echo 'getcursorcharpos()' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(4, 1)
try | echo 'setcursorcharpos([9, 1])' string(setcursorcharpos([9, 1])) | catch | echo 'setcursorcharpos([9, 1])' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(4, 1)
try | echo 'setcharpos(''.'', [0, 9, 1, 0])' string(setcharpos('.', [0, 9, 1, 0])) | catch | echo 'setcharpos(''.'', [0, 9, 1, 0])' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
try | echo 'getcharpos(''.'')' string(getcharpos('.')) | catch | echo 'getcharpos(''.'')' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
try | echo 'setcharpos("''a", [0, 9, 1, 0])' string(setcharpos("'a", [0, 9, 1, 0])) | catch | echo 'setcharpos("''a", [0, 9, 1, 0])' v:exception | endtry
try | echo 'getpos("''a")' string(getpos("'a")) | catch | echo 'getpos("''a")' v:exception | endtry
try | echo 'getcharpos("''a")' string(getcharpos("'a")) | catch | echo 'getcharpos("''a")' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(2, 1)
try | echo 'setcursorcharpos(4, 0)' string(setcursorcharpos(4, 0)) | catch | echo 'setcursorcharpos(4, 0)' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
try | echo 'getcursorcharpos()' string(getcursorcharpos()) | catch | echo 'getcursorcharpos()' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(4, 1)
try | echo 'setcursorcharpos([4, 0])' string(setcursorcharpos([4, 0])) | catch | echo 'setcursorcharpos([4, 0])' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(4, 1)
try | echo 'setcharpos(''.'', [0, 4, 0, 0])' string(setcharpos('.', [0, 4, 0, 0])) | catch | echo 'setcharpos(''.'', [0, 4, 0, 0])' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
try | echo 'getcharpos(''.'')' string(getcharpos('.')) | catch | echo 'getcharpos(''.'')' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
try | echo 'setcharpos("''a", [0, 4, 0, 0])' string(setcharpos("'a", [0, 4, 0, 0])) | catch | echo 'setcharpos("''a", [0, 4, 0, 0])' v:exception | endtry
try | echo 'getpos("''a")' string(getpos("'a")) | catch | echo 'getpos("''a")' v:exception | endtry
try | echo 'getcharpos("''a")' string(getcharpos("'a")) | catch | echo 'getcharpos("''a")' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(2, 1)
try | echo 'setcursorcharpos(4, -1)' string(setcursorcharpos(4, -1)) | catch | echo 'setcursorcharpos(4, -1)' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
try | echo 'getcursorcharpos()' string(getcursorcharpos()) | catch | echo 'getcursorcharpos()' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(4, 1)
try | echo 'setcursorcharpos([4, -1])' string(setcursorcharpos([4, -1])) | catch | echo 'setcursorcharpos([4, -1])' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(4, 1)
try | echo 'setcharpos(''.'', [0, 4, -1, 0])' string(setcharpos('.', [0, 4, -1, 0])) | catch | echo 'setcharpos(''.'', [0, 4, -1, 0])' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
try | echo 'getcharpos(''.'')' string(getcharpos('.')) | catch | echo 'getcharpos(''.'')' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
try | echo 'setcharpos("''a", [0, 4, -1, 0])' string(setcharpos("'a", [0, 4, -1, 0])) | catch | echo 'setcharpos("''a", [0, 4, -1, 0])' v:exception | endtry
try | echo 'getpos("''a")' string(getpos("'a")) | catch | echo 'getpos("''a")' v:exception | endtry
try | echo 'getcharpos("''a")' string(getcharpos("'a")) | catch | echo 'getcharpos("''a")' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
try | echo 'setcursorcharpos([])' string(setcursorcharpos([])) | catch | echo 'setcursorcharpos([])' v:exception | endtry
try | echo 'setcursorcharpos({})' string(setcursorcharpos({})) | catch | echo 'setcursorcharpos({})' v:exception | endtry
try | echo 'setcursorcharpos(1)' string(setcursorcharpos(1)) | catch | echo 'setcursorcharpos(1)' v:exception | endtry
try | echo 'setcursorcharpos(''x'', 1)' string(setcursorcharpos('x', 1)) | catch | echo 'setcursorcharpos(''x'', 1)' v:exception | endtry
try | echo 'setcursorcharpos(4, [])' string(setcursorcharpos(4, [])) | catch | echo 'setcursorcharpos(4, [])' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
try | echo 'setcursorcharpos([4, 3, 0, 5])' string(setcursorcharpos([4, 3, 0, 5])) | catch | echo 'setcursorcharpos([4, 3, 0, 5])' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
try | echo 'setcursorcharpos([4, 3, 0])' string(setcursorcharpos([4, 3, 0])) | catch | echo 'setcursorcharpos([4, 3, 0])' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
try | echo 'setcursorcharpos([4])' string(setcursorcharpos([4])) | catch | echo 'setcursorcharpos([4])' v:exception | endtry
try | echo 'setcursorcharpos([4, 1, 2, 3, 4])' string(setcursorcharpos([4, 1, 2, 3, 4])) | catch | echo 'setcursorcharpos([4, 1, 2, 3, 4])' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
try | echo 'setcharpos(''.'', [0, 4, 3])' string(setcharpos('.', [0, 4, 3])) | catch | echo 'setcharpos(''.'', [0, 4, 3])' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
try | echo 'setcharpos(''.'', [0, 4, 3, 0, 6])' string(setcharpos('.', [0, 4, 3, 0, 6])) | catch | echo 'setcharpos(''.'', [0, 4, 3, 0, 6])' v:exception | endtry
try | echo 'getcurpos()' string(getcurpos()) | catch | echo 'getcurpos()' v:exception | endtry
try | echo 'setcharpos(''.'', [99, 4, 3])' string(setcharpos('.', [99, 4, 3])) | catch | echo 'setcharpos(''.'', [99, 4, 3])' v:exception | endtry
try | echo 'setcharpos(''x'', [0, 4, 3])' string(setcharpos('x', [0, 4, 3])) | catch | echo 'setcharpos(''x'', [0, 4, 3])' v:exception | endtry
try | echo 'setcharpos(''.'', [])' string(setcharpos('.', [])) | catch | echo 'setcharpos(''.'', [])' v:exception | endtry
try | echo 'setcharpos(''.'', 1)' string(setcharpos('.', 1)) | catch | echo 'setcharpos(''.'', 1)' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
normal! 4G0llmb
normal! 6G$mc
try | echo 'getcharpos("''b")' string(getcharpos("'b")) | catch | echo 'getcharpos("''b")' v:exception | endtry
try | echo 'getpos("''b")' string(getpos("'b")) | catch | echo 'getpos("''b")' v:exception | endtry
try | echo 'getcharpos("''c")' string(getcharpos("'c")) | catch | echo 'getcharpos("''c")' v:exception | endtry
try | echo 'charcol("''c")' string(charcol("'c")) | catch | echo 'charcol("''c")' v:exception | endtry
try | echo 'charcol("''z")' string(charcol("'z")) | catch | echo 'charcol("''z")' v:exception | endtry
try | echo 'getcharpos("''z")' string(getcharpos("'z")) | catch | echo 'getcharpos("''z")' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
normal! 4G0lvjl
try | echo 'getcharpos("''<")' string(getcharpos("'<")) | catch | echo 'getcharpos("''<")' v:exception | endtry
try | echo 'getcharpos("''>")' string(getcharpos("'>")) | catch | echo 'getcharpos("''>")' v:exception | endtry
try | echo 'charcol("''>")' string(charcol("'>")) | catch | echo 'charcol("''>")' v:exception | endtry
try | echo 'getpos("''>")' string(getpos("'>")) | catch | echo 'getpos("''>")' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
normal! 4G0lVj
try | echo 'getcharpos("''<")' string(getcharpos("'<")) | catch | echo 'getcharpos("''<")' v:exception | endtry
try | echo 'getcharpos("''>")' string(getcharpos("'>")) | catch | echo 'getcharpos("''>")' v:exception | endtry
try | echo 'charcol("''>")' string(charcol("'>")) | catch | echo 'charcol("''>")' v:exception | endtry
try | echo 'getpos("''>")' string(getpos("'>")) | catch | echo 'getpos("''>")' v:exception | endtry
try | echo 'col("''>")' string(col("'>")) | catch | echo 'col("''>")' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
normal! 6G$
try | echo 'getcharpos(''v'')' string(getcharpos('v')) | catch | echo 'getcharpos(''v'')' v:exception | endtry
try | echo 'getcharpos(''$'')' string(getcharpos('$')) | catch | echo 'getcharpos(''$'')' v:exception | endtry
try | echo 'getcharpos(''w0'')' string(getcharpos('w0')) | catch | echo 'getcharpos(''w0'')' v:exception | endtry
try | echo 'getcharpos(''w$'')' string(getcharpos('w$')) | catch | echo 'getcharpos(''w$'')' v:exception | endtry
try | echo 'getcharpos([6, 2])' string(getcharpos([6, 2])) | catch | echo 'getcharpos([6, 2])' v:exception | endtry
try | echo 'getcharpos([])' string(getcharpos([])) | catch | echo 'getcharpos([])' v:exception | endtry
try | echo 'getcharpos({})' string(getcharpos({})) | catch | echo 'getcharpos({})' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
call cursor(4, 3)
try | echo 'charcol(''.'', win_getid())' string(charcol('.', win_getid())) | catch | echo 'charcol(''.'', win_getid())' v:exception | endtry
try | echo 'charcol(''.'', 9999)' string(charcol('.', 9999)) | catch | echo 'charcol(''.'', 9999)' v:exception | endtry
try | echo 'charcol(''.'', [])' string(charcol('.', [])) | catch | echo 'charcol(''.'', [])' v:exception | endtry
try | echo 'charcol([], 1000)' string(charcol([], 1000)) | catch | echo 'charcol([], 1000)' v:exception | endtry
try | echo 'charcol(1)' string(charcol(1)) | catch | echo 'charcol(1)' v:exception | endtry
try | echo 'charcol({})' string(charcol({})) | catch | echo 'charcol({})' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
split
call cursor(6, 4)
wincmd w
try | echo 'getcursorcharpos(win_getid(2))' string(getcursorcharpos(win_getid(2))) | catch | echo 'getcursorcharpos(win_getid(2))' v:exception | endtry
try | echo 'getcursorcharpos(win_getid(1))' string(getcursorcharpos(win_getid(1))) | catch | echo 'getcursorcharpos(win_getid(1))' v:exception | endtry
try | echo 'getcursorcharpos(2)' string(getcursorcharpos(2)) | catch | echo 'getcursorcharpos(2)' v:exception | endtry
try | echo 'getcursorcharpos(99)' string(getcursorcharpos(99)) | catch | echo 'getcursorcharpos(99)' v:exception | endtry
try | echo 'charcol(''.'', win_getid(1))' string(charcol('.', win_getid(1))) | catch | echo 'charcol(''.'', win_getid(1))' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 4G0fö\<Cmd>let g:r = [getcharpos('v'), charcol('.')]\r"
echo g:r
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 6G0lvl\<Cmd>let g:r = [getcharpos('v'), getcharpos('.'), charcol('v')]\r"
echo g:r
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
try | echo 'virtcol2col(0, 0, 0)' string(virtcol2col(0, 0, 0)) | catch | echo 'virtcol2col(0, 0, 0)' v:exception | endtry
try | echo 'virtcol2col(0, 0, 1)' string(virtcol2col(0, 0, 1)) | catch | echo 'virtcol2col(0, 0, 1)' v:exception | endtry
try | echo 'virtcol2col(0, 0, 2)' string(virtcol2col(0, 0, 2)) | catch | echo 'virtcol2col(0, 0, 2)' v:exception | endtry
try | echo 'virtcol2col(0, 0, 3)' string(virtcol2col(0, 0, 3)) | catch | echo 'virtcol2col(0, 0, 3)' v:exception | endtry
try | echo 'virtcol2col(0, 0, 4)' string(virtcol2col(0, 0, 4)) | catch | echo 'virtcol2col(0, 0, 4)' v:exception | endtry
try | echo 'virtcol2col(0, 0, 5)' string(virtcol2col(0, 0, 5)) | catch | echo 'virtcol2col(0, 0, 5)' v:exception | endtry
try | echo 'virtcol2col(0, 0, 8)' string(virtcol2col(0, 0, 8)) | catch | echo 'virtcol2col(0, 0, 8)' v:exception | endtry
try | echo 'virtcol2col(0, 0, 9)' string(virtcol2col(0, 0, 9)) | catch | echo 'virtcol2col(0, 0, 9)' v:exception | endtry
try | echo 'virtcol2col(0, 0, 10)' string(virtcol2col(0, 0, 10)) | catch | echo 'virtcol2col(0, 0, 10)' v:exception | endtry
try | echo 'virtcol2col(0, 0, 16)' string(virtcol2col(0, 0, 16)) | catch | echo 'virtcol2col(0, 0, 16)' v:exception | endtry
try | echo 'virtcol2col(0, 0, 17)' string(virtcol2col(0, 0, 17)) | catch | echo 'virtcol2col(0, 0, 17)' v:exception | endtry
try | echo 'virtcol2col(0, 0, 18)' string(virtcol2col(0, 0, 18)) | catch | echo 'virtcol2col(0, 0, 18)' v:exception | endtry
try | echo 'virtcol2col(0, 0, 30)' string(virtcol2col(0, 0, 30)) | catch | echo 'virtcol2col(0, 0, 30)' v:exception | endtry
try | echo 'virtcol2col(0, 1, 0)' string(virtcol2col(0, 1, 0)) | catch | echo 'virtcol2col(0, 1, 0)' v:exception | endtry
try | echo 'virtcol2col(0, 1, 1)' string(virtcol2col(0, 1, 1)) | catch | echo 'virtcol2col(0, 1, 1)' v:exception | endtry
try | echo 'virtcol2col(0, 1, 2)' string(virtcol2col(0, 1, 2)) | catch | echo 'virtcol2col(0, 1, 2)' v:exception | endtry
try | echo 'virtcol2col(0, 1, 3)' string(virtcol2col(0, 1, 3)) | catch | echo 'virtcol2col(0, 1, 3)' v:exception | endtry
try | echo 'virtcol2col(0, 1, 4)' string(virtcol2col(0, 1, 4)) | catch | echo 'virtcol2col(0, 1, 4)' v:exception | endtry
try | echo 'virtcol2col(0, 1, 5)' string(virtcol2col(0, 1, 5)) | catch | echo 'virtcol2col(0, 1, 5)' v:exception | endtry
try | echo 'virtcol2col(0, 1, 8)' string(virtcol2col(0, 1, 8)) | catch | echo 'virtcol2col(0, 1, 8)' v:exception | endtry
try | echo 'virtcol2col(0, 1, 9)' string(virtcol2col(0, 1, 9)) | catch | echo 'virtcol2col(0, 1, 9)' v:exception | endtry
try | echo 'virtcol2col(0, 1, 10)' string(virtcol2col(0, 1, 10)) | catch | echo 'virtcol2col(0, 1, 10)' v:exception | endtry
try | echo 'virtcol2col(0, 1, 16)' string(virtcol2col(0, 1, 16)) | catch | echo 'virtcol2col(0, 1, 16)' v:exception | endtry
try | echo 'virtcol2col(0, 1, 17)' string(virtcol2col(0, 1, 17)) | catch | echo 'virtcol2col(0, 1, 17)' v:exception | endtry
try | echo 'virtcol2col(0, 1, 18)' string(virtcol2col(0, 1, 18)) | catch | echo 'virtcol2col(0, 1, 18)' v:exception | endtry
try | echo 'virtcol2col(0, 1, 30)' string(virtcol2col(0, 1, 30)) | catch | echo 'virtcol2col(0, 1, 30)' v:exception | endtry
try | echo 'virtcol2col(0, 2, 0)' string(virtcol2col(0, 2, 0)) | catch | echo 'virtcol2col(0, 2, 0)' v:exception | endtry
try | echo 'virtcol2col(0, 2, 1)' string(virtcol2col(0, 2, 1)) | catch | echo 'virtcol2col(0, 2, 1)' v:exception | endtry
try | echo 'virtcol2col(0, 2, 2)' string(virtcol2col(0, 2, 2)) | catch | echo 'virtcol2col(0, 2, 2)' v:exception | endtry
try | echo 'virtcol2col(0, 2, 3)' string(virtcol2col(0, 2, 3)) | catch | echo 'virtcol2col(0, 2, 3)' v:exception | endtry
try | echo 'virtcol2col(0, 2, 4)' string(virtcol2col(0, 2, 4)) | catch | echo 'virtcol2col(0, 2, 4)' v:exception | endtry
try | echo 'virtcol2col(0, 2, 5)' string(virtcol2col(0, 2, 5)) | catch | echo 'virtcol2col(0, 2, 5)' v:exception | endtry
try | echo 'virtcol2col(0, 2, 8)' string(virtcol2col(0, 2, 8)) | catch | echo 'virtcol2col(0, 2, 8)' v:exception | endtry
try | echo 'virtcol2col(0, 2, 9)' string(virtcol2col(0, 2, 9)) | catch | echo 'virtcol2col(0, 2, 9)' v:exception | endtry
try | echo 'virtcol2col(0, 2, 10)' string(virtcol2col(0, 2, 10)) | catch | echo 'virtcol2col(0, 2, 10)' v:exception | endtry
try | echo 'virtcol2col(0, 2, 16)' string(virtcol2col(0, 2, 16)) | catch | echo 'virtcol2col(0, 2, 16)' v:exception | endtry
try | echo 'virtcol2col(0, 2, 17)' string(virtcol2col(0, 2, 17)) | catch | echo 'virtcol2col(0, 2, 17)' v:exception | endtry
try | echo 'virtcol2col(0, 2, 18)' string(virtcol2col(0, 2, 18)) | catch | echo 'virtcol2col(0, 2, 18)' v:exception | endtry
try | echo 'virtcol2col(0, 2, 30)' string(virtcol2col(0, 2, 30)) | catch | echo 'virtcol2col(0, 2, 30)' v:exception | endtry
try | echo 'virtcol2col(0, 3, 0)' string(virtcol2col(0, 3, 0)) | catch | echo 'virtcol2col(0, 3, 0)' v:exception | endtry
try | echo 'virtcol2col(0, 3, 1)' string(virtcol2col(0, 3, 1)) | catch | echo 'virtcol2col(0, 3, 1)' v:exception | endtry
try | echo 'virtcol2col(0, 3, 2)' string(virtcol2col(0, 3, 2)) | catch | echo 'virtcol2col(0, 3, 2)' v:exception | endtry
try | echo 'virtcol2col(0, 3, 3)' string(virtcol2col(0, 3, 3)) | catch | echo 'virtcol2col(0, 3, 3)' v:exception | endtry
try | echo 'virtcol2col(0, 3, 4)' string(virtcol2col(0, 3, 4)) | catch | echo 'virtcol2col(0, 3, 4)' v:exception | endtry
try | echo 'virtcol2col(0, 3, 5)' string(virtcol2col(0, 3, 5)) | catch | echo 'virtcol2col(0, 3, 5)' v:exception | endtry
try | echo 'virtcol2col(0, 3, 8)' string(virtcol2col(0, 3, 8)) | catch | echo 'virtcol2col(0, 3, 8)' v:exception | endtry
try | echo 'virtcol2col(0, 3, 9)' string(virtcol2col(0, 3, 9)) | catch | echo 'virtcol2col(0, 3, 9)' v:exception | endtry
try | echo 'virtcol2col(0, 3, 10)' string(virtcol2col(0, 3, 10)) | catch | echo 'virtcol2col(0, 3, 10)' v:exception | endtry
try | echo 'virtcol2col(0, 3, 16)' string(virtcol2col(0, 3, 16)) | catch | echo 'virtcol2col(0, 3, 16)' v:exception | endtry
try | echo 'virtcol2col(0, 3, 17)' string(virtcol2col(0, 3, 17)) | catch | echo 'virtcol2col(0, 3, 17)' v:exception | endtry
try | echo 'virtcol2col(0, 3, 18)' string(virtcol2col(0, 3, 18)) | catch | echo 'virtcol2col(0, 3, 18)' v:exception | endtry
try | echo 'virtcol2col(0, 3, 30)' string(virtcol2col(0, 3, 30)) | catch | echo 'virtcol2col(0, 3, 30)' v:exception | endtry
try | echo 'virtcol2col(0, 4, 0)' string(virtcol2col(0, 4, 0)) | catch | echo 'virtcol2col(0, 4, 0)' v:exception | endtry
try | echo 'virtcol2col(0, 4, 1)' string(virtcol2col(0, 4, 1)) | catch | echo 'virtcol2col(0, 4, 1)' v:exception | endtry
try | echo 'virtcol2col(0, 4, 2)' string(virtcol2col(0, 4, 2)) | catch | echo 'virtcol2col(0, 4, 2)' v:exception | endtry
try | echo 'virtcol2col(0, 4, 3)' string(virtcol2col(0, 4, 3)) | catch | echo 'virtcol2col(0, 4, 3)' v:exception | endtry
try | echo 'virtcol2col(0, 4, 4)' string(virtcol2col(0, 4, 4)) | catch | echo 'virtcol2col(0, 4, 4)' v:exception | endtry
try | echo 'virtcol2col(0, 4, 5)' string(virtcol2col(0, 4, 5)) | catch | echo 'virtcol2col(0, 4, 5)' v:exception | endtry
try | echo 'virtcol2col(0, 4, 8)' string(virtcol2col(0, 4, 8)) | catch | echo 'virtcol2col(0, 4, 8)' v:exception | endtry
try | echo 'virtcol2col(0, 4, 9)' string(virtcol2col(0, 4, 9)) | catch | echo 'virtcol2col(0, 4, 9)' v:exception | endtry
try | echo 'virtcol2col(0, 4, 10)' string(virtcol2col(0, 4, 10)) | catch | echo 'virtcol2col(0, 4, 10)' v:exception | endtry
try | echo 'virtcol2col(0, 4, 16)' string(virtcol2col(0, 4, 16)) | catch | echo 'virtcol2col(0, 4, 16)' v:exception | endtry
try | echo 'virtcol2col(0, 4, 17)' string(virtcol2col(0, 4, 17)) | catch | echo 'virtcol2col(0, 4, 17)' v:exception | endtry
try | echo 'virtcol2col(0, 4, 18)' string(virtcol2col(0, 4, 18)) | catch | echo 'virtcol2col(0, 4, 18)' v:exception | endtry
try | echo 'virtcol2col(0, 4, 30)' string(virtcol2col(0, 4, 30)) | catch | echo 'virtcol2col(0, 4, 30)' v:exception | endtry
try | echo 'virtcol2col(0, 5, 0)' string(virtcol2col(0, 5, 0)) | catch | echo 'virtcol2col(0, 5, 0)' v:exception | endtry
try | echo 'virtcol2col(0, 5, 1)' string(virtcol2col(0, 5, 1)) | catch | echo 'virtcol2col(0, 5, 1)' v:exception | endtry
try | echo 'virtcol2col(0, 5, 2)' string(virtcol2col(0, 5, 2)) | catch | echo 'virtcol2col(0, 5, 2)' v:exception | endtry
try | echo 'virtcol2col(0, 5, 3)' string(virtcol2col(0, 5, 3)) | catch | echo 'virtcol2col(0, 5, 3)' v:exception | endtry
try | echo 'virtcol2col(0, 5, 4)' string(virtcol2col(0, 5, 4)) | catch | echo 'virtcol2col(0, 5, 4)' v:exception | endtry
try | echo 'virtcol2col(0, 5, 5)' string(virtcol2col(0, 5, 5)) | catch | echo 'virtcol2col(0, 5, 5)' v:exception | endtry
try | echo 'virtcol2col(0, 5, 8)' string(virtcol2col(0, 5, 8)) | catch | echo 'virtcol2col(0, 5, 8)' v:exception | endtry
try | echo 'virtcol2col(0, 5, 9)' string(virtcol2col(0, 5, 9)) | catch | echo 'virtcol2col(0, 5, 9)' v:exception | endtry
try | echo 'virtcol2col(0, 5, 10)' string(virtcol2col(0, 5, 10)) | catch | echo 'virtcol2col(0, 5, 10)' v:exception | endtry
try | echo 'virtcol2col(0, 5, 16)' string(virtcol2col(0, 5, 16)) | catch | echo 'virtcol2col(0, 5, 16)' v:exception | endtry
try | echo 'virtcol2col(0, 5, 17)' string(virtcol2col(0, 5, 17)) | catch | echo 'virtcol2col(0, 5, 17)' v:exception | endtry
try | echo 'virtcol2col(0, 5, 18)' string(virtcol2col(0, 5, 18)) | catch | echo 'virtcol2col(0, 5, 18)' v:exception | endtry
try | echo 'virtcol2col(0, 5, 30)' string(virtcol2col(0, 5, 30)) | catch | echo 'virtcol2col(0, 5, 30)' v:exception | endtry
try | echo 'virtcol2col(0, 6, 0)' string(virtcol2col(0, 6, 0)) | catch | echo 'virtcol2col(0, 6, 0)' v:exception | endtry
try | echo 'virtcol2col(0, 6, 1)' string(virtcol2col(0, 6, 1)) | catch | echo 'virtcol2col(0, 6, 1)' v:exception | endtry
try | echo 'virtcol2col(0, 6, 2)' string(virtcol2col(0, 6, 2)) | catch | echo 'virtcol2col(0, 6, 2)' v:exception | endtry
try | echo 'virtcol2col(0, 6, 3)' string(virtcol2col(0, 6, 3)) | catch | echo 'virtcol2col(0, 6, 3)' v:exception | endtry
try | echo 'virtcol2col(0, 6, 4)' string(virtcol2col(0, 6, 4)) | catch | echo 'virtcol2col(0, 6, 4)' v:exception | endtry
try | echo 'virtcol2col(0, 6, 5)' string(virtcol2col(0, 6, 5)) | catch | echo 'virtcol2col(0, 6, 5)' v:exception | endtry
try | echo 'virtcol2col(0, 6, 8)' string(virtcol2col(0, 6, 8)) | catch | echo 'virtcol2col(0, 6, 8)' v:exception | endtry
try | echo 'virtcol2col(0, 6, 9)' string(virtcol2col(0, 6, 9)) | catch | echo 'virtcol2col(0, 6, 9)' v:exception | endtry
try | echo 'virtcol2col(0, 6, 10)' string(virtcol2col(0, 6, 10)) | catch | echo 'virtcol2col(0, 6, 10)' v:exception | endtry
try | echo 'virtcol2col(0, 6, 16)' string(virtcol2col(0, 6, 16)) | catch | echo 'virtcol2col(0, 6, 16)' v:exception | endtry
try | echo 'virtcol2col(0, 6, 17)' string(virtcol2col(0, 6, 17)) | catch | echo 'virtcol2col(0, 6, 17)' v:exception | endtry
try | echo 'virtcol2col(0, 6, 18)' string(virtcol2col(0, 6, 18)) | catch | echo 'virtcol2col(0, 6, 18)' v:exception | endtry
try | echo 'virtcol2col(0, 6, 30)' string(virtcol2col(0, 6, 30)) | catch | echo 'virtcol2col(0, 6, 30)' v:exception | endtry
try | echo 'virtcol2col(0, 7, 0)' string(virtcol2col(0, 7, 0)) | catch | echo 'virtcol2col(0, 7, 0)' v:exception | endtry
try | echo 'virtcol2col(0, 7, 1)' string(virtcol2col(0, 7, 1)) | catch | echo 'virtcol2col(0, 7, 1)' v:exception | endtry
try | echo 'virtcol2col(0, 7, 2)' string(virtcol2col(0, 7, 2)) | catch | echo 'virtcol2col(0, 7, 2)' v:exception | endtry
try | echo 'virtcol2col(0, 7, 3)' string(virtcol2col(0, 7, 3)) | catch | echo 'virtcol2col(0, 7, 3)' v:exception | endtry
try | echo 'virtcol2col(0, 7, 4)' string(virtcol2col(0, 7, 4)) | catch | echo 'virtcol2col(0, 7, 4)' v:exception | endtry
try | echo 'virtcol2col(0, 7, 5)' string(virtcol2col(0, 7, 5)) | catch | echo 'virtcol2col(0, 7, 5)' v:exception | endtry
try | echo 'virtcol2col(0, 7, 8)' string(virtcol2col(0, 7, 8)) | catch | echo 'virtcol2col(0, 7, 8)' v:exception | endtry
try | echo 'virtcol2col(0, 7, 9)' string(virtcol2col(0, 7, 9)) | catch | echo 'virtcol2col(0, 7, 9)' v:exception | endtry
try | echo 'virtcol2col(0, 7, 10)' string(virtcol2col(0, 7, 10)) | catch | echo 'virtcol2col(0, 7, 10)' v:exception | endtry
try | echo 'virtcol2col(0, 7, 16)' string(virtcol2col(0, 7, 16)) | catch | echo 'virtcol2col(0, 7, 16)' v:exception | endtry
try | echo 'virtcol2col(0, 7, 17)' string(virtcol2col(0, 7, 17)) | catch | echo 'virtcol2col(0, 7, 17)' v:exception | endtry
try | echo 'virtcol2col(0, 7, 18)' string(virtcol2col(0, 7, 18)) | catch | echo 'virtcol2col(0, 7, 18)' v:exception | endtry
try | echo 'virtcol2col(0, 7, 30)' string(virtcol2col(0, 7, 30)) | catch | echo 'virtcol2col(0, 7, 30)' v:exception | endtry
try | echo 'virtcol2col(0, 8, 0)' string(virtcol2col(0, 8, 0)) | catch | echo 'virtcol2col(0, 8, 0)' v:exception | endtry
try | echo 'virtcol2col(0, 8, 1)' string(virtcol2col(0, 8, 1)) | catch | echo 'virtcol2col(0, 8, 1)' v:exception | endtry
try | echo 'virtcol2col(0, 8, 2)' string(virtcol2col(0, 8, 2)) | catch | echo 'virtcol2col(0, 8, 2)' v:exception | endtry
try | echo 'virtcol2col(0, 8, 3)' string(virtcol2col(0, 8, 3)) | catch | echo 'virtcol2col(0, 8, 3)' v:exception | endtry
try | echo 'virtcol2col(0, 8, 4)' string(virtcol2col(0, 8, 4)) | catch | echo 'virtcol2col(0, 8, 4)' v:exception | endtry
try | echo 'virtcol2col(0, 8, 5)' string(virtcol2col(0, 8, 5)) | catch | echo 'virtcol2col(0, 8, 5)' v:exception | endtry
try | echo 'virtcol2col(0, 8, 8)' string(virtcol2col(0, 8, 8)) | catch | echo 'virtcol2col(0, 8, 8)' v:exception | endtry
try | echo 'virtcol2col(0, 8, 9)' string(virtcol2col(0, 8, 9)) | catch | echo 'virtcol2col(0, 8, 9)' v:exception | endtry
try | echo 'virtcol2col(0, 8, 10)' string(virtcol2col(0, 8, 10)) | catch | echo 'virtcol2col(0, 8, 10)' v:exception | endtry
try | echo 'virtcol2col(0, 8, 16)' string(virtcol2col(0, 8, 16)) | catch | echo 'virtcol2col(0, 8, 16)' v:exception | endtry
try | echo 'virtcol2col(0, 8, 17)' string(virtcol2col(0, 8, 17)) | catch | echo 'virtcol2col(0, 8, 17)' v:exception | endtry
try | echo 'virtcol2col(0, 8, 18)' string(virtcol2col(0, 8, 18)) | catch | echo 'virtcol2col(0, 8, 18)' v:exception | endtry
try | echo 'virtcol2col(0, 8, 30)' string(virtcol2col(0, 8, 30)) | catch | echo 'virtcol2col(0, 8, 30)' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
set ts=4
try | echo 'virtcol2col(0, 3, 0)' string(virtcol2col(0, 3, 0)) | catch | echo 'virtcol2col(0, 3, 0)' v:exception | endtry
try | echo 'virtcol2col(0, 3, 1)' string(virtcol2col(0, 3, 1)) | catch | echo 'virtcol2col(0, 3, 1)' v:exception | endtry
try | echo 'virtcol2col(0, 3, 2)' string(virtcol2col(0, 3, 2)) | catch | echo 'virtcol2col(0, 3, 2)' v:exception | endtry
try | echo 'virtcol2col(0, 3, 3)' string(virtcol2col(0, 3, 3)) | catch | echo 'virtcol2col(0, 3, 3)' v:exception | endtry
try | echo 'virtcol2col(0, 3, 4)' string(virtcol2col(0, 3, 4)) | catch | echo 'virtcol2col(0, 3, 4)' v:exception | endtry
try | echo 'virtcol2col(0, 3, 5)' string(virtcol2col(0, 3, 5)) | catch | echo 'virtcol2col(0, 3, 5)' v:exception | endtry
try | echo 'virtcol2col(0, 3, 6)' string(virtcol2col(0, 3, 6)) | catch | echo 'virtcol2col(0, 3, 6)' v:exception | endtry
try | echo 'virtcol2col(0, 3, 7)' string(virtcol2col(0, 3, 7)) | catch | echo 'virtcol2col(0, 3, 7)' v:exception | endtry
try | echo 'virtcol2col(0, 3, 8)' string(virtcol2col(0, 3, 8)) | catch | echo 'virtcol2col(0, 3, 8)' v:exception | endtry
try | echo 'virtcol2col(0, 3, 9)' string(virtcol2col(0, 3, 9)) | catch | echo 'virtcol2col(0, 3, 9)' v:exception | endtry
try | echo 'virtcol2col(0, 3, 10)' string(virtcol2col(0, 3, 10)) | catch | echo 'virtcol2col(0, 3, 10)' v:exception | endtry
try | echo 'virtcol2col(0, 3, 11)' string(virtcol2col(0, 3, 11)) | catch | echo 'virtcol2col(0, 3, 11)' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
try | echo 'virtcol2col(99, 1, 1)' string(virtcol2col(99, 1, 1)) | catch | echo 'virtcol2col(99, 1, 1)' v:exception | endtry
try | echo 'virtcol2col(-1, 1, 1)' string(virtcol2col(-1, 1, 1)) | catch | echo 'virtcol2col(-1, 1, 1)' v:exception | endtry
try | echo 'virtcol2col(1, 1, 1)' string(virtcol2col(1, 1, 1)) | catch | echo 'virtcol2col(1, 1, 1)' v:exception | endtry
try | echo 'virtcol2col(win_getid(), 1, 1)' string(virtcol2col(win_getid(), 1, 1)) | catch | echo 'virtcol2col(win_getid(), 1, 1)' v:exception | endtry
try | echo 'virtcol2col([], 1, 1)' string(virtcol2col([], 1, 1)) | catch | echo 'virtcol2col([], 1, 1)' v:exception | endtry
try | echo 'virtcol2col(''1'', 1, 1)' string(virtcol2col('1', 1, 1)) | catch | echo 'virtcol2col(''1'', 1, 1)' v:exception | endtry
try | echo 'virtcol2col(1.5, 1, 1)' string(virtcol2col(1.5, 1, 1)) | catch | echo 'virtcol2col(1.5, 1, 1)' v:exception | endtry
try | echo 'virtcol2col(0, [], 1)' string(virtcol2col(0, [], 1)) | catch | echo 'virtcol2col(0, [], 1)' v:exception | endtry
try | echo 'virtcol2col(0, 1, ''2'')' string(virtcol2col(0, 1, '2')) | catch | echo 'virtcol2col(0, 1, ''2'')' v:exception | endtry
try | echo 'virtcol2col(0, -1, 1)' string(virtcol2col(0, -1, 1)) | catch | echo 'virtcol2col(0, -1, 1)' v:exception | endtry
try | echo 'virtcol2col(0, 1, -1)' string(virtcol2col(0, 1, -1)) | catch | echo 'virtcol2col(0, 1, -1)' v:exception | endtry
"---

try | echo 'shiftwidth()' string(shiftwidth()) | catch | echo 'shiftwidth()' v:exception | endtry
try | echo 'shiftwidth(0)' string(shiftwidth(0)) | catch | echo 'shiftwidth(0)' v:exception | endtry
try | echo 'shiftwidth(1)' string(shiftwidth(1)) | catch | echo 'shiftwidth(1)' v:exception | endtry
try | echo 'shiftwidth(2)' string(shiftwidth(2)) | catch | echo 'shiftwidth(2)' v:exception | endtry
try | echo 'shiftwidth(5)' string(shiftwidth(5)) | catch | echo 'shiftwidth(5)' v:exception | endtry
try | echo 'shiftwidth(6)' string(shiftwidth(6)) | catch | echo 'shiftwidth(6)' v:exception | endtry
try | echo 'shiftwidth(11)' string(shiftwidth(11)) | catch | echo 'shiftwidth(11)' v:exception | endtry
try | echo 'shiftwidth(12)' string(shiftwidth(12)) | catch | echo 'shiftwidth(12)' v:exception | endtry
try | echo 'shiftwidth(100)' string(shiftwidth(100)) | catch | echo 'shiftwidth(100)' v:exception | endtry
try | echo 'shiftwidth(-1)' string(shiftwidth(-1)) | catch | echo 'shiftwidth(-1)' v:exception | endtry
try | echo 'shiftwidth([])' string(shiftwidth([])) | catch | echo 'shiftwidth([])' v:exception | endtry
try | echo 'shiftwidth(''3'')' string(shiftwidth('3')) | catch | echo 'shiftwidth(''3'')' v:exception | endtry
try | echo 'shiftwidth(1.5)' string(shiftwidth(1.5)) | catch | echo 'shiftwidth(1.5)' v:exception | endtry
"---
set sw=3
try | echo 'shiftwidth()' string(shiftwidth()) | catch | echo 'shiftwidth()' v:exception | endtry
try | echo 'shiftwidth(0)' string(shiftwidth(0)) | catch | echo 'shiftwidth(0)' v:exception | endtry
try | echo 'shiftwidth(1)' string(shiftwidth(1)) | catch | echo 'shiftwidth(1)' v:exception | endtry
try | echo 'shiftwidth(2)' string(shiftwidth(2)) | catch | echo 'shiftwidth(2)' v:exception | endtry
try | echo 'shiftwidth(5)' string(shiftwidth(5)) | catch | echo 'shiftwidth(5)' v:exception | endtry
try | echo 'shiftwidth(6)' string(shiftwidth(6)) | catch | echo 'shiftwidth(6)' v:exception | endtry
try | echo 'shiftwidth(11)' string(shiftwidth(11)) | catch | echo 'shiftwidth(11)' v:exception | endtry
try | echo 'shiftwidth(12)' string(shiftwidth(12)) | catch | echo 'shiftwidth(12)' v:exception | endtry
try | echo 'shiftwidth(100)' string(shiftwidth(100)) | catch | echo 'shiftwidth(100)' v:exception | endtry
try | echo 'shiftwidth(-1)' string(shiftwidth(-1)) | catch | echo 'shiftwidth(-1)' v:exception | endtry
try | echo 'shiftwidth([])' string(shiftwidth([])) | catch | echo 'shiftwidth([])' v:exception | endtry
try | echo 'shiftwidth(''3'')' string(shiftwidth('3')) | catch | echo 'shiftwidth(''3'')' v:exception | endtry
try | echo 'shiftwidth(1.5)' string(shiftwidth(1.5)) | catch | echo 'shiftwidth(1.5)' v:exception | endtry
"---
set sw=0 ts=5
try | echo 'shiftwidth()' string(shiftwidth()) | catch | echo 'shiftwidth()' v:exception | endtry
try | echo 'shiftwidth(0)' string(shiftwidth(0)) | catch | echo 'shiftwidth(0)' v:exception | endtry
try | echo 'shiftwidth(1)' string(shiftwidth(1)) | catch | echo 'shiftwidth(1)' v:exception | endtry
try | echo 'shiftwidth(2)' string(shiftwidth(2)) | catch | echo 'shiftwidth(2)' v:exception | endtry
try | echo 'shiftwidth(5)' string(shiftwidth(5)) | catch | echo 'shiftwidth(5)' v:exception | endtry
try | echo 'shiftwidth(6)' string(shiftwidth(6)) | catch | echo 'shiftwidth(6)' v:exception | endtry
try | echo 'shiftwidth(11)' string(shiftwidth(11)) | catch | echo 'shiftwidth(11)' v:exception | endtry
try | echo 'shiftwidth(12)' string(shiftwidth(12)) | catch | echo 'shiftwidth(12)' v:exception | endtry
try | echo 'shiftwidth(100)' string(shiftwidth(100)) | catch | echo 'shiftwidth(100)' v:exception | endtry
try | echo 'shiftwidth(-1)' string(shiftwidth(-1)) | catch | echo 'shiftwidth(-1)' v:exception | endtry
try | echo 'shiftwidth([])' string(shiftwidth([])) | catch | echo 'shiftwidth([])' v:exception | endtry
try | echo 'shiftwidth(''3'')' string(shiftwidth('3')) | catch | echo 'shiftwidth(''3'')' v:exception | endtry
try | echo 'shiftwidth(1.5)' string(shiftwidth(1.5)) | catch | echo 'shiftwidth(1.5)' v:exception | endtry
"---
set sw=0 vts=2,4,6
try | echo 'shiftwidth()' string(shiftwidth()) | catch | echo 'shiftwidth()' v:exception | endtry
try | echo 'shiftwidth(0)' string(shiftwidth(0)) | catch | echo 'shiftwidth(0)' v:exception | endtry
try | echo 'shiftwidth(1)' string(shiftwidth(1)) | catch | echo 'shiftwidth(1)' v:exception | endtry
try | echo 'shiftwidth(2)' string(shiftwidth(2)) | catch | echo 'shiftwidth(2)' v:exception | endtry
try | echo 'shiftwidth(5)' string(shiftwidth(5)) | catch | echo 'shiftwidth(5)' v:exception | endtry
try | echo 'shiftwidth(6)' string(shiftwidth(6)) | catch | echo 'shiftwidth(6)' v:exception | endtry
try | echo 'shiftwidth(11)' string(shiftwidth(11)) | catch | echo 'shiftwidth(11)' v:exception | endtry
try | echo 'shiftwidth(12)' string(shiftwidth(12)) | catch | echo 'shiftwidth(12)' v:exception | endtry
try | echo 'shiftwidth(100)' string(shiftwidth(100)) | catch | echo 'shiftwidth(100)' v:exception | endtry
try | echo 'shiftwidth(-1)' string(shiftwidth(-1)) | catch | echo 'shiftwidth(-1)' v:exception | endtry
try | echo 'shiftwidth([])' string(shiftwidth([])) | catch | echo 'shiftwidth([])' v:exception | endtry
try | echo 'shiftwidth(''3'')' string(shiftwidth('3')) | catch | echo 'shiftwidth(''3'')' v:exception | endtry
try | echo 'shiftwidth(1.5)' string(shiftwidth(1.5)) | catch | echo 'shiftwidth(1.5)' v:exception | endtry
"---
set sw=2 vts=2,4,6
try | echo 'shiftwidth()' string(shiftwidth()) | catch | echo 'shiftwidth()' v:exception | endtry
try | echo 'shiftwidth(0)' string(shiftwidth(0)) | catch | echo 'shiftwidth(0)' v:exception | endtry
try | echo 'shiftwidth(1)' string(shiftwidth(1)) | catch | echo 'shiftwidth(1)' v:exception | endtry
try | echo 'shiftwidth(2)' string(shiftwidth(2)) | catch | echo 'shiftwidth(2)' v:exception | endtry
try | echo 'shiftwidth(5)' string(shiftwidth(5)) | catch | echo 'shiftwidth(5)' v:exception | endtry
try | echo 'shiftwidth(6)' string(shiftwidth(6)) | catch | echo 'shiftwidth(6)' v:exception | endtry
try | echo 'shiftwidth(11)' string(shiftwidth(11)) | catch | echo 'shiftwidth(11)' v:exception | endtry
try | echo 'shiftwidth(12)' string(shiftwidth(12)) | catch | echo 'shiftwidth(12)' v:exception | endtry
try | echo 'shiftwidth(100)' string(shiftwidth(100)) | catch | echo 'shiftwidth(100)' v:exception | endtry
try | echo 'shiftwidth(-1)' string(shiftwidth(-1)) | catch | echo 'shiftwidth(-1)' v:exception | endtry
try | echo 'shiftwidth([])' string(shiftwidth([])) | catch | echo 'shiftwidth([])' v:exception | endtry
try | echo 'shiftwidth(''3'')' string(shiftwidth('3')) | catch | echo 'shiftwidth(''3'')' v:exception | endtry
try | echo 'shiftwidth(1.5)' string(shiftwidth(1.5)) | catch | echo 'shiftwidth(1.5)' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
try | echo 'getcharsearch()' string(SortD(getcharsearch())) | catch | echo 'getcharsearch()' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
normal! 1G0fd
try | echo 'getcharsearch()' string(SortD(getcharsearch())) | catch | echo 'getcharsearch()' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
normal! 1G0Fa
try | echo 'getcharsearch()' string(SortD(getcharsearch())) | catch | echo 'getcharsearch()' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
normal! 1G0td
try | echo 'getcharsearch()' string(SortD(getcharsearch())) | catch | echo 'getcharsearch()' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
normal! 1G0Ta
try | echo 'getcharsearch()' string(SortD(getcharsearch())) | catch | echo 'getcharsearch()' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
normal! 4G0fö
try | echo 'getcharsearch()' string(SortD(getcharsearch())) | catch | echo 'getcharsearch()' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
normal! 1G0f日
try | echo 'getcharsearch()' string(SortD(getcharsearch())) | catch | echo 'getcharsearch()' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
normal! 1G0fd;
try | echo 'getcharsearch()' string(SortD(getcharsearch())) | catch | echo 'getcharsearch()' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
normal! 4G0fx
try | echo 'getcharsearch()' string(SortD(getcharsearch())) | catch | echo 'getcharsearch()' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
normal! 1G0fd
try | echo 'setcharsearch({''char'': ''b''})' string(setcharsearch({'char': 'b'})) | catch | echo 'setcharsearch({''char'': ''b''})' v:exception | endtry
try | echo 'getcharsearch()' string(SortD(getcharsearch())) | catch | echo 'getcharsearch()' v:exception | endtry
normal! 1G$;
try | echo 'col(''.'')' string(col('.')) | catch | echo 'col(''.'')' v:exception | endtry
normal! 1G0,
try | echo 'col(''.'')' string(col('.')) | catch | echo 'col(''.'')' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
normal! 1G0fd
try | echo 'setcharsearch({''char'': ''''})' string(setcharsearch({'char': ''})) | catch | echo 'setcharsearch({''char'': ''''})' v:exception | endtry
try | echo 'getcharsearch()' string(SortD(getcharsearch())) | catch | echo 'getcharsearch()' v:exception | endtry
normal! 1G$;
try | echo 'col(''.'')' string(col('.')) | catch | echo 'col(''.'')' v:exception | endtry
normal! 1G0,
try | echo 'col(''.'')' string(col('.')) | catch | echo 'col(''.'')' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
normal! 1G0fd
try | echo 'setcharsearch({''char'': ''xy''})' string(setcharsearch({'char': 'xy'})) | catch | echo 'setcharsearch({''char'': ''xy''})' v:exception | endtry
try | echo 'getcharsearch()' string(SortD(getcharsearch())) | catch | echo 'getcharsearch()' v:exception | endtry
normal! 1G$;
try | echo 'col(''.'')' string(col('.')) | catch | echo 'col(''.'')' v:exception | endtry
normal! 1G0,
try | echo 'col(''.'')' string(col('.')) | catch | echo 'col(''.'')' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
normal! 1G0fd
try | echo 'setcharsearch({''char'': ''日''})' string(setcharsearch({'char': '日'})) | catch | echo 'setcharsearch({''char'': ''日''})' v:exception | endtry
try | echo 'getcharsearch()' string(SortD(getcharsearch())) | catch | echo 'getcharsearch()' v:exception | endtry
normal! 1G$;
try | echo 'col(''.'')' string(col('.')) | catch | echo 'col(''.'')' v:exception | endtry
normal! 1G0,
try | echo 'col(''.'')' string(col('.')) | catch | echo 'col(''.'')' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
normal! 1G0fd
try | echo 'setcharsearch({''forward'': 0})' string(setcharsearch({'forward': 0})) | catch | echo 'setcharsearch({''forward'': 0})' v:exception | endtry
try | echo 'getcharsearch()' string(SortD(getcharsearch())) | catch | echo 'getcharsearch()' v:exception | endtry
normal! 1G$;
try | echo 'col(''.'')' string(col('.')) | catch | echo 'col(''.'')' v:exception | endtry
normal! 1G0,
try | echo 'col(''.'')' string(col('.')) | catch | echo 'col(''.'')' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
normal! 1G0fd
try | echo 'setcharsearch({''until'': 0})' string(setcharsearch({'until': 0})) | catch | echo 'setcharsearch({''until'': 0})' v:exception | endtry
try | echo 'getcharsearch()' string(SortD(getcharsearch())) | catch | echo 'getcharsearch()' v:exception | endtry
normal! 1G$;
try | echo 'col(''.'')' string(col('.')) | catch | echo 'col(''.'')' v:exception | endtry
normal! 1G0,
try | echo 'col(''.'')' string(col('.')) | catch | echo 'col(''.'')' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
normal! 1G0fd
try | echo 'setcharsearch({''until'': 1, ''forward'': 0, ''char'': ''a''})' string(setcharsearch({'until': 1, 'forward': 0, 'char': 'a'})) | catch | echo 'setcharsearch({''until'': 1, ''forward'': 0, ''char'': ''a''})' v:exception | endtry
try | echo 'getcharsearch()' string(SortD(getcharsearch())) | catch | echo 'getcharsearch()' v:exception | endtry
normal! 1G$;
try | echo 'col(''.'')' string(col('.')) | catch | echo 'col(''.'')' v:exception | endtry
normal! 1G0,
try | echo 'col(''.'')' string(col('.')) | catch | echo 'col(''.'')' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
normal! 1G0fd
try | echo 'setcharsearch({})' string(setcharsearch({})) | catch | echo 'setcharsearch({})' v:exception | endtry
try | echo 'getcharsearch()' string(SortD(getcharsearch())) | catch | echo 'getcharsearch()' v:exception | endtry
normal! 1G$;
try | echo 'col(''.'')' string(col('.')) | catch | echo 'col(''.'')' v:exception | endtry
normal! 1G0,
try | echo 'col(''.'')' string(col('.')) | catch | echo 'col(''.'')' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
normal! 1G0fd
try | echo 'setcharsearch({''char'': 5})' string(setcharsearch({'char': 5})) | catch | echo 'setcharsearch({''char'': 5})' v:exception | endtry
try | echo 'getcharsearch()' string(SortD(getcharsearch())) | catch | echo 'getcharsearch()' v:exception | endtry
normal! 1G$;
try | echo 'col(''.'')' string(col('.')) | catch | echo 'col(''.'')' v:exception | endtry
normal! 1G0,
try | echo 'col(''.'')' string(col('.')) | catch | echo 'col(''.'')' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
normal! 1G0fd
try | echo 'setcharsearch({''char'': []})' string(setcharsearch({'char': []})) | catch | echo 'setcharsearch({''char'': []})' v:exception | endtry
try | echo 'getcharsearch()' string(SortD(getcharsearch())) | catch | echo 'getcharsearch()' v:exception | endtry
normal! 1G$;
try | echo 'col(''.'')' string(col('.')) | catch | echo 'col(''.'')' v:exception | endtry
normal! 1G0,
try | echo 'col(''.'')' string(col('.')) | catch | echo 'col(''.'')' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
normal! 1G0fd
try | echo 'setcharsearch({''forward'': []})' string(setcharsearch({'forward': []})) | catch | echo 'setcharsearch({''forward'': []})' v:exception | endtry
try | echo 'getcharsearch()' string(SortD(getcharsearch())) | catch | echo 'getcharsearch()' v:exception | endtry
normal! 1G$;
try | echo 'col(''.'')' string(col('.')) | catch | echo 'col(''.'')' v:exception | endtry
normal! 1G0,
try | echo 'col(''.'')' string(col('.')) | catch | echo 'col(''.'')' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
normal! 1G0fd
try | echo 'setcharsearch({''forward'': ''x''})' string(setcharsearch({'forward': 'x'})) | catch | echo 'setcharsearch({''forward'': ''x''})' v:exception | endtry
try | echo 'getcharsearch()' string(SortD(getcharsearch())) | catch | echo 'getcharsearch()' v:exception | endtry
normal! 1G$;
try | echo 'col(''.'')' string(col('.')) | catch | echo 'col(''.'')' v:exception | endtry
normal! 1G0,
try | echo 'col(''.'')' string(col('.')) | catch | echo 'col(''.'')' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
try | echo 'setcharsearch([])' string(setcharsearch([])) | catch | echo 'setcharsearch([])' v:exception | endtry
try | echo 'setcharsearch(1)' string(setcharsearch(1)) | catch | echo 'setcharsearch(1)' v:exception | endtry
try | echo 'setcharsearch(''x'')' string(setcharsearch('x')) | catch | echo 'setcharsearch(''x'')' v:exception | endtry
try | echo 'setcharsearch(v:null)' string(setcharsearch(v:null)) | catch | echo 'setcharsearch(v:null)' v:exception | endtry
try | echo 'getcharsearch()' string(SortD(getcharsearch())) | catch | echo 'getcharsearch()' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
try | echo 'setcharsearch({''char'': ''c''})' string(setcharsearch({'char': 'c'})) | catch | echo 'setcharsearch({''char'': ''c''})' v:exception | endtry
normal! 1G0;
try | echo 'col(''.'')' string(col('.')) | catch | echo 'col(''.'')' v:exception | endtry
normal! ,
try | echo 'col(''.'')' string(col('.')) | catch | echo 'col(''.'')' v:exception | endtry
"---
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
try | echo 'setcharsearch({''char'': ''c'', ''until'': 0})' string(setcharsearch({'char': 'c', 'until': 0})) | catch | echo 'setcharsearch({''char'': ''c'', ''until'': 0})' v:exception | endtry
normal! 1G0;
try | echo 'col(''.'')' string(col('.')) | catch | echo 'col(''.'')' v:exception | endtry
normal! $,
try | echo 'col(''.'')' string(col('.')) | catch | echo 'col(''.'')' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
try | echo 'getmarklist()' string(SortD(getmarklist())) | catch | echo 'getmarklist()' v:exception | endtry
try | echo 'getmarklist(''%'')' string(SortD(getmarklist('%'))) | catch | echo 'getmarklist(''%'')' v:exception | endtry
try | echo 'getmarklist(1)' string(SortD(getmarklist(1))) | catch | echo 'getmarklist(1)' v:exception | endtry
try | echo 'getmarklist(99)' string(SortD(getmarklist(99))) | catch | echo 'getmarklist(99)' v:exception | endtry
try | echo 'getmarklist([])' string(SortD(getmarklist([]))) | catch | echo 'getmarklist([])' v:exception | endtry
try | echo 'getmarklist(''nosuch'')' string(SortD(getmarklist('nosuch'))) | catch | echo 'getmarklist(''nosuch'')' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
normal! 4G0lma
normal! 6G$mz
normal! 1GmA
try | echo 'getmarklist(''%'')' string(SortD(getmarklist('%'))) | catch | echo 'getmarklist(''%'')' v:exception | endtry
try | echo 'getmarklist()' string(SortD(getmarklist())) | catch | echo 'getmarklist()' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
file /nonexistent/a
normal! 4G0lma
normal! 6G$mz
normal! 1GmA
normal! 3Gm5
try | echo 'getmarklist()' string(SortD(getmarklist())) | catch | echo 'getmarklist()' v:exception | endtry
try | echo 'getmarklist(bufnr())' string(SortD(getmarklist(bufnr()))) | catch | echo 'getmarklist(bufnr())' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
normal! 4G0lvj
normal! 2Gdd
normal! 3Gx
try | echo 'getmarklist('''')' string(SortD(getmarklist(''))) | catch | echo 'getmarklist('''')' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
file /nonexistent/a
normal! 4GmB
enew
call setline(1, 'x')
file /nonexistent/b
normal! mCmc
try | echo 'getmarklist()' string(SortD(getmarklist())) | catch | echo 'getmarklist()' v:exception | endtry
try | echo 'getmarklist(1)' string(SortD(getmarklist(1))) | catch | echo 'getmarklist(1)' v:exception | endtry
try | echo 'getmarklist(2)' string(SortD(getmarklist(2))) | catch | echo 'getmarklist(2)' v:exception | endtry
try | echo 'getmarklist(''%'')' string(SortD(getmarklist('%'))) | catch | echo 'getmarklist(''%'')' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
normal! 4GmB
enew!
try | echo 'getmarklist()' string(SortD(getmarklist())) | catch | echo 'getmarklist()' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
normal! 3GV
try | echo 'getmarklist(''%'')' string(SortD(getmarklist('%'))) | catch | echo 'getmarklist(''%'')' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
normal! 7G
normal! 2G
try | echo 'getmarklist(''%'')' string(SortD(getmarklist('%'))) | catch | echo 'getmarklist(''%'')' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])

call cursor(1, 1)
try | echo 'wordcount()' string(SortD(wordcount())) | catch | echo 'wordcount()' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])

call cursor(1, 3)
try | echo 'wordcount()' string(SortD(wordcount())) | catch | echo 'wordcount()' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])

call cursor(1, 9)
try | echo 'wordcount()' string(SortD(wordcount())) | catch | echo 'wordcount()' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])

call cursor(3, 3)
try | echo 'wordcount()' string(SortD(wordcount())) | catch | echo 'wordcount()' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])

call cursor(4, 8)
try | echo 'wordcount()' string(SortD(wordcount())) | catch | echo 'wordcount()' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])

call cursor(6, 3)
try | echo 'wordcount()' string(SortD(wordcount())) | catch | echo 'wordcount()' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])

call cursor(7, 1)
try | echo 'wordcount()' string(SortD(wordcount())) | catch | echo 'wordcount()' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])

call cursor(7, 8)
try | echo 'wordcount()' string(SortD(wordcount())) | catch | echo 'wordcount()' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
set ff=dos
call cursor(1, 1)
try | echo 'wordcount()' string(SortD(wordcount())) | catch | echo 'wordcount()' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
set ff=dos
call cursor(1, 3)
try | echo 'wordcount()' string(SortD(wordcount())) | catch | echo 'wordcount()' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
set ff=dos
call cursor(1, 9)
try | echo 'wordcount()' string(SortD(wordcount())) | catch | echo 'wordcount()' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
set ff=dos
call cursor(3, 3)
try | echo 'wordcount()' string(SortD(wordcount())) | catch | echo 'wordcount()' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
set ff=dos
call cursor(4, 8)
try | echo 'wordcount()' string(SortD(wordcount())) | catch | echo 'wordcount()' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
set ff=dos
call cursor(6, 3)
try | echo 'wordcount()' string(SortD(wordcount())) | catch | echo 'wordcount()' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
set ff=dos
call cursor(7, 1)
try | echo 'wordcount()' string(SortD(wordcount())) | catch | echo 'wordcount()' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
set ff=dos
call cursor(7, 8)
try | echo 'wordcount()' string(SortD(wordcount())) | catch | echo 'wordcount()' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
set noeol nofixeol
call cursor(1, 1)
try | echo 'wordcount()' string(SortD(wordcount())) | catch | echo 'wordcount()' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
set noeol nofixeol
call cursor(1, 3)
try | echo 'wordcount()' string(SortD(wordcount())) | catch | echo 'wordcount()' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
set noeol nofixeol
call cursor(1, 9)
try | echo 'wordcount()' string(SortD(wordcount())) | catch | echo 'wordcount()' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
set noeol nofixeol
call cursor(3, 3)
try | echo 'wordcount()' string(SortD(wordcount())) | catch | echo 'wordcount()' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
set noeol nofixeol
call cursor(4, 8)
try | echo 'wordcount()' string(SortD(wordcount())) | catch | echo 'wordcount()' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
set noeol nofixeol
call cursor(6, 3)
try | echo 'wordcount()' string(SortD(wordcount())) | catch | echo 'wordcount()' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
set noeol nofixeol
call cursor(7, 1)
try | echo 'wordcount()' string(SortD(wordcount())) | catch | echo 'wordcount()' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
set noeol nofixeol
call cursor(7, 8)
try | echo 'wordcount()' string(SortD(wordcount())) | catch | echo 'wordcount()' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
set ff=dos noeol nofixeol
call cursor(1, 1)
try | echo 'wordcount()' string(SortD(wordcount())) | catch | echo 'wordcount()' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
set ff=dos noeol nofixeol
call cursor(1, 3)
try | echo 'wordcount()' string(SortD(wordcount())) | catch | echo 'wordcount()' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
set ff=dos noeol nofixeol
call cursor(1, 9)
try | echo 'wordcount()' string(SortD(wordcount())) | catch | echo 'wordcount()' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
set ff=dos noeol nofixeol
call cursor(3, 3)
try | echo 'wordcount()' string(SortD(wordcount())) | catch | echo 'wordcount()' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
set ff=dos noeol nofixeol
call cursor(4, 8)
try | echo 'wordcount()' string(SortD(wordcount())) | catch | echo 'wordcount()' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
set ff=dos noeol nofixeol
call cursor(6, 3)
try | echo 'wordcount()' string(SortD(wordcount())) | catch | echo 'wordcount()' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
set ff=dos noeol nofixeol
call cursor(7, 1)
try | echo 'wordcount()' string(SortD(wordcount())) | catch | echo 'wordcount()' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
set ff=dos noeol nofixeol
call cursor(7, 8)
try | echo 'wordcount()' string(SortD(wordcount())) | catch | echo 'wordcount()' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
try | echo 'wordcount()' string(SortD(wordcount())) | catch | echo 'wordcount()' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, '')
try | echo 'wordcount()' string(SortD(wordcount())) | catch | echo 'wordcount()' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ['a', 'b'])
%d
try | echo 'wordcount()' string(SortD(wordcount())) | catch | echo 'wordcount()' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ['one two', 'three'])
set binary noeol
try | echo 'wordcount()' string(SortD(wordcount())) | catch | echo 'wordcount()' v:exception | endtry
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 1G0v\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 1G3lv\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 4G2lv\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 6G$v\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 3G$v\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 1G0vl\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 1G3lvl\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 4G2lvl\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 6G$vl\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 3G$vl\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 1G0vj\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 1G3lvj\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 4G2lvj\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 6G$vj\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 3G$vj\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 1G0vjj$\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 1G3lvjj$\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 4G2lvjj$\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 6G$vjj$\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 3G$vjj$\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 1G0V\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 1G3lV\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 4G2lV\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 6G$V\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 3G$V\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 1G0Vj\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 1G3lVj\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 4G2lVj\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 6G$Vj\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 3G$Vj\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 1G0Vjjj\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 1G3lVjjj\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 4G2lVjjj\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 6G$Vjjj\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 3G$Vjjj\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 1G0\<C-v>j\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 1G3l\<C-v>j\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 4G2l\<C-v>j\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 6G$\<C-v>j\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 3G$\<C-v>j\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 1G0\<C-v>jjl\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 1G3l\<C-v>jjl\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 4G2l\<C-v>jjl\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 6G$\<C-v>jjl\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 3G$\<C-v>jjl\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 1G0\<C-v>jj$\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 1G3l\<C-v>jj$\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 4G2l\<C-v>jj$\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 6G$\<C-v>jj$\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 3G$\<C-v>jj$\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 1G0v$\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 1G3lv$\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 4G2lv$\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 6G$v$\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 3G$v$\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 1G0vG\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 1G3lvG\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 4G2lvG\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 6G$vG\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
exe "normal! 3G$vG\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
set selection=exclusive
exe "normal! 1G3lvl\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
set selection=exclusive
exe "normal! 1G3lvj\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
set selection=exclusive
exe "normal! 1G3l\<C-v>jl\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
set selection=old
exe "normal! 1G3lvl\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
set selection=old
exe "normal! 1G3lvj\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
set selection=old
exe "normal! 1G3l\<C-v>jl\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
set noeol nofixeol
exe "normal! 5GVG\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
"---
function! SortD(v)
  return type(a:v) == v:t_dict ? sort(items(a:v)) : type(a:v) == v:t_list ? map(copy(a:v), {_, x -> SortD(x)}) : a:v
endfunction
call setline(1, ["  abc def", "", "\t\tx", "héllo wörld", "   ", "a日本b", "e\u0301t end"])
set noeol nofixeol
exe "normal! 7G0v$\<Cmd>let g:w = wordcount()\r"
echo SortD(g:w)
