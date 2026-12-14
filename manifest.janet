# Protobuf language plugin — IntelliJ-style bundle.
#
# One plugin owns everything about protobuf: highlighting, completion,
# major mode.
(plugin/define
  {:name "protobuf"
   :version "0.1.0"
   :description "Protocol Buffers language support — syntax highlighting"
   :author "MagmaIDE"
   :homepage "https://github.com/MagmaIDE/plugin-protobuf"
   :entry "main.janet"
   :languages ["protobuf"]
   :extensions {"protobuf" ["proto"]}
   :grammar-symbols {"protobuf" "tree_sitter_proto"}
   :capabilities [:editor-access]})
