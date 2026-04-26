; queries/java/textobjects.scm

(if_statement) @conditional.outer
(if_statement
  consequence: (_) @conditional.inner)

(for_statement) @loop.outer
(for_statement
  body: (_) @loop.inner)

(enhanced_for_statement) @loop.outer
(enhanced_for_statement
  body: (_) @loop.inner)

(while_statement) @loop.outer
(while_statement
  body: (_) @loop.inner)

(do_statement) @loop.outer
(do_statement
  body: (_) @loop.inner)
