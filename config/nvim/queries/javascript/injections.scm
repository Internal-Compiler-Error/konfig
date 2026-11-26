; extends

; python.eval(`...`) / python.exec(`...`)
(call_expression
  function: (member_expression
    object: (identifier) @_obj (#eq? @_obj "python")
    property: (property_identifier) @_fn (#any-of? @_fn "eval" "exec"))
  arguments: (arguments
    [(template_string) (string)] @injection.content)
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.include-children)
  (#set! injection.language "python"))

; pyodide.runPython(`...`) / anything.runPythonAsync(`...`)
(call_expression
  function: (member_expression
    property: (property_identifier) @_fn (#any-of? @_fn "runPython" "runPythonAsync"))
  arguments: (arguments
    .
    [(template_string) (string)] @injection.content)
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.include-children)
  (#set! injection.language "python"))

; /* python */ `...`   or   /* sql */ "..."
((comment) @injection.language
  .
  [(template_string) (string)] @injection.content
  (#lua-match? @injection.language "^/%*%s*[%w_]+%s*%*/$")
  (#gsub! @injection.language "^/%*%s*([%w_]+)%s*%*/$" "%1")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.include-children))
