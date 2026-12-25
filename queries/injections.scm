((macro_invocation
  (token_tree) @injection.content)
 (#set! injection.language "rust")
 (#set! injection.include-children))

((macro_rule
  (token_tree) @injection.content)
 (#set! injection.language "rust")
 (#set! injection.include-children))

; Cargo frontmatter is TOML; the info string names the tool, not the language.
((frontmatter
  (frontmatter_content) @injection.content)
  (#set! injection.language "toml"))
