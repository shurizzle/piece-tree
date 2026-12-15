(string) @string
(comment) @comment
(number) @number
["local" "return" "function" "end" "if" "then" "for" "do"] @keyword
((identifier) @variable (#eq? @variable "x"))
