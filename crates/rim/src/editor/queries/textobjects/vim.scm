; An empty function has no body node.
(function_definition) @function.around
(function_definition (body) @function.inside)
(lambda_expression) @function.around
(parameters (_) @parameter.inside @parameter.around)
; shortcut: no parameter object for call arguments (the grammar has no node holding them), when the grammar has one
