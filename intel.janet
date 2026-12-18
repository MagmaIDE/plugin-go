# Pure-Janet JetBrains-style language intelligence for go.

(def- go-keywords ["break" "case" "chan" "const" "continue" "default" "defer" "else" "fallthrough" "for" "func" "go" "goto" "if" "import" "interface" "map" "package" "range" "return" "select" "struct" "switch" "type" "var" "true" "false" "nil" "iota"])
(def- go-stdlib ["fmt.Println" "fmt.Errorf" "fmt.Sprintf" "errors.New" "make" "append" "len" "cap" "copy" "delete" "close" "panic" "recover" "context.Background"])
(def- go-symbol-rules [["func " "function"] ["type " "struct"] ["package " "module"] ["const " "constant"]])
(def- go-import-prefixes ["import "])

(lang-intel/define "go"
  {:keywords go-keywords
    :completions (janet-intel/context-completions "go" go-stdlib)
    :formatter (fn [text &] (janet-format/brace text {:indent 4}))
    :analyze (fn [buf path text]
               (janet-intel/analyze-text "go" buf path text go-symbol-rules go-import-prefixes))
    :hover (janet-intel/hover-with-ast "go")
    :inspections [(janet-intel/todo-inspection "go")
                  (janet-intel/trailing-ws-inspection "go")]
    :intentions [(janet-intel/flip-eq-intention "go")
                 (janet-intel/doc-comment-intention "go" "//")]})
