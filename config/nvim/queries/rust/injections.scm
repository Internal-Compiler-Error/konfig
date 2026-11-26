; extends

; sqlx::query!("...") / sqlx::query_as!(T, "...")
(macro_invocation
  macro: (scoped_identifier
    path: (identifier) @_path (#eq? @_path "sqlx")
    name: (identifier) @_name (#any-of? @_name "query" "query_as"))
  (token_tree
    (string_literal
      (string_content) @injection.content))
  (#set! injection.language "sql"))
