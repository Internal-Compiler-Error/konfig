; extends

(call
  function: (attribute
    object: (identifier) @_obj (#eq? @_obj "pm")
    attribute: (identifier) @_fn (#any-of? @_fn "eval" "exec"))
  arguments: (argument_list
               (string
                 (string_content) @injection.content)
                 (#set! injection.language "javascript")))

; pyodide.runPython("...") / anything.runPythonAsync("""...""")
(call
  function: (attribute
    attribute: (identifier) @_fn (#any-of? @_fn "runPython" "runPythonAsync"))
  arguments: (argument_list
    .
    (string
      (string_content) @injection.content))
  (#set! injection.language "python"))

; x = "..."  # language=javascript
((expression_statement
  (assignment
    right: (string (string_content) @injection.content)))
  .
  (comment) @injection.language
  (#lua-match? @injection.language "^#%s*language=[%w_]+%s*$")
  (#gsub! @injection.language "^#%s*language=([%w_]+)%s*$" "%1"))

; f("...")  # language=sql
((expression_statement
  (call
    arguments: (argument_list . (string (string_content) @injection.content))))
  .
  (comment) @injection.language
  (#lua-match? @injection.language "^#%s*language=[%w_]+%s*$")
  (#gsub! @injection.language "^#%s*language=([%w_]+)%s*$" "%1"))
