; Treesitter highlighting for todos filetype

; Headers (lines starting with #)
((text) @text.title
  (#match? @text.title "^#.*"))

; Checkbox - unchecked
((text) @text.todo.unchecked
  (#match? @text.todo.unchecked "\\[ \\]"))

; Checkbox - checked
((text) @text.todo.checked
  (#match? @text.todo.checked "\\[x\\]"))

; Numbers at start of line
((text) @number
  (#match? @number "^[0-9]+\\."))
