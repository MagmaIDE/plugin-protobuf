# Pure-Janet JetBrains-style language intelligence for protobuf.

(def- protobuf-keywords ["syntax" "edition" "package" "import" "public" "option" "message" "enum" "service" "rpc" "returns" "stream" "oneof" "map" "repeated" "optional" "required" "reserved" "extensions" "extend" "string" "bytes" "bool" "int32" "int64" "uint32" "uint64" "sint32" "sint64" "float" "double"])
(def- protobuf-stdlib ["google.protobuf.Timestamp" "google.protobuf.Empty" "google.protobuf.Any" "google.protobuf.Struct"])
(def- protobuf-symbol-rules [["message " "struct"] ["enum " "enum"] ["service " "interface"] ["rpc " "method"] ["package " "module"]])
(def- protobuf-import-prefixes ["import "])

(lang-intel/define "protobuf"
  {:keywords protobuf-keywords
    :completions (janet-intel/context-completions "protobuf" protobuf-stdlib)
    :formatter (fn [text &] (janet-format/brace text {:indent 2}))
    :analyze (fn [buf path text]
               (janet-intel/analyze-text "protobuf" buf path text protobuf-symbol-rules protobuf-import-prefixes))
    :hover (janet-intel/hover-with-ast "protobuf")
    :inspections [(janet-intel/todo-inspection "protobuf")
                  (janet-intel/trailing-ws-inspection "protobuf")]
    :intentions [(janet-intel/flip-eq-intention "protobuf")
                 (janet-intel/doc-comment-intention "protobuf" "//")]})
