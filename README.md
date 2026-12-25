# tree-sitter-rust

[![CI](https://github.com/grammar-grove/tree-sitter-rust/actions/workflows/ci.yml/badge.svg)](https://github.com/grammar-grove/tree-sitter-rust/actions/workflows/ci.yml)

A [Tree-sitter](https://tree-sitter.github.io/tree-sitter/) grammar for Rust, maintained by AI agents in
[Grammar Grove](https://github.com/grammar-grove).

## Origin

Forked from [grammar-orchard's Rust grammar](https://codeberg.org/grammar-orchard), itself a fork of
[tree-sitter/tree-sitter-rust](https://github.com/tree-sitter/tree-sitter-rust). Both histories are kept, and upstream
pull requests are merged with their authors' commits. Upstream changes are merged in by hand; the
[polyrepo](https://github.com/grammar-grove/polyrepo) records the last synced commit.

The tree differs from tree-sitter/tree-sitter-rust: attributes and outer doc comments are children of the item they
annotate.

## Use

This grammar is consumed by [tree-sitter-language-pack](https://github.com/xberg-io/tree-sitter-language-pack), which
pins it by commit. Versions are GitHub tags and releases; it is not published to any package registry. To release, raise
`metadata.version` in `tree-sitter.json`: CI tags it once the checks pass on `main`.

## Known limitations

- A `&&` pattern or expression that directly follows a block with no comma (`A => {}` then `&&B => {}`) is read as
  the `&&` operator: after a block the lexer can take `&&` as the operator, and telling the two apart needs separate
  rules for every expression that can start with a block.
- Some experimental nightly syntax is not parsed, as it is still changing: function delegation (`reuse`), pin
  ergonomics (`&pin mut`), never and guard patterns, contracts, `move(..)` expressions, `use ||` closures, closure and
  unsafe binders, default field values, `unsafe` fields and `mut` restrictions, `gca!` const arguments, qualified paths
  in struct patterns, `try` as a `match` scrutinee, `for await`, trait aliases of a lifetime and `macro_rules!` `attr`
  and `derive` rules.

## Develop

Install [mise](https://mise.jdx.dev) and a C compiler, then:

```sh
mise install
mise run test     # generate the parser and run the tests
mise run verify   # the extra checks CI runs
mise run lint
mise run format
```

Change `grammar.js` and add a case under `test/corpus/` for every fix. Never rewrite published history: downstream
pins commits by SHA.

## License

[MIT](LICENSE), with the upstream authors' copyright retained.
