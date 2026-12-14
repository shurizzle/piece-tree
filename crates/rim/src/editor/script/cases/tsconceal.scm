((string) @string (#set! conceal "+"))
((comment) @comment (#set! conceal ""))
((number) @number (#set! conceal "#"))
((identifier) @variable (#eq? @variable "x") (#set! conceal "x"))
