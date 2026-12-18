(string) @string
(number) @number
(identifier) @variable
["local" "return" "end" "if" "then"] @keyword
((identifier) @tshl.low (#set! priority 90))
((number) @tshl.high (#set! priority 120))
((string) @tshl.str (#set! priority 110))
(binary_expression) @tshl.bin
