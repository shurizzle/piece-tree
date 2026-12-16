(string) @string
(comment) @comment
(number) @number
["local" "return" "function" "end" "if" "then" "for" "do"] @keyword
((identifier) @variable (#eq? @variable "x"))
(function_call) @tshl.call
(function_call name: (identifier) @tshl.name)
((identifier) @tshl.low (#set! priority 90))
((string) @tshl.high (#set! priority 120))
((number) @tshl.cap (#set! @tshl.cap priority 80))
(binary_expression) @tshl.bin
(binary_expression left: (_) @tshl.left)
