; The body of a function is its `item`s (after the arguments and the docstring): one match, joined into one range.
(fn_form) @function.around
(fn_form item: _+ @function.inside)
(lambda_form) @function.around
(lambda_form item: _+ @function.inside)
(macro_form) @function.around
(macro_form item: _+ @function.inside)
(sequence_arguments (_) @parameter.inside @parameter.around)
