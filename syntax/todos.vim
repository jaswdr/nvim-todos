" Syntax highlighting for todos filetype

if exists("b:current_syntax")
  finish
endif

" Headers (lines starting with #)
syntax match TodoHeader "^#.*$"

" Checkbox - unchecked
syntax match TodoUnchecked "\[ \]"

" Checkbox - checked
syntax match TodoChecked "\[x\]"

" Numbers at start of todo items
syntax match TodoNumber "^\d\+\."

" Instructions
syntax match TodoInstruction "^Press.*$"

" Highlight links
highlight default link TodoHeader Title
highlight default link TodoUnchecked Todo
highlight default link TodoChecked Comment
highlight default link TodoNumber Number
highlight default link TodoInstruction Comment

let b:current_syntax = "todos"
