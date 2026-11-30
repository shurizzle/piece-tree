[
  (mod_item)
  (foreign_mod_item)
  (function_item)
  (struct_item)
  (trait_item)
  (enum_item)
  (impl_item)
  (union_item)
  (macro_definition)
  (macro_invocation)
  (match_expression)
  (if_expression)
  (loop_expression)
  (for_expression)
  (while_expression)
  (closure_expression)
  (unsafe_block)
  (array_expression)
  (tuple_expression)
  (struct_expression)
  (use_list)
  (block_comment)
] @fold

(match_arm
  value: (block) @fold)

(use_declaration)+ @fold
