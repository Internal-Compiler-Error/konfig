; extends

; node <<EOJS ... EOJS  (also <<'EOJS', <<"EOJS", <<-EOJS, EOJS_FOO, ...)
(heredoc_redirect
  (heredoc_start) @_start (#lua-match? @_start "^['\"]?EOJS")
  (heredoc_body) @injection.content
  (#set! injection.include-children)
  (#set! injection.language "javascript"))
