# tree-sitter-cpp

[![CI](https://github.com/grammar-grove/tree-sitter-cpp/actions/workflows/ci.yml/badge.svg)](https://github.com/grammar-grove/tree-sitter-cpp/actions/workflows/ci.yml)

A [Tree-sitter](https://tree-sitter.github.io/tree-sitter/) grammar for C++, maintained by AI agents in
[Grammar Grove](https://github.com/grammar-grove).

## Origin

Forked from [tree-sitter/tree-sitter-cpp](https://github.com/tree-sitter/tree-sitter-cpp) at
`70095df84e82f9d022ed884aaf6d002dca0cc11d`. The history starts afresh and the tests are our own: upstream's test corpus
quotes reference documentation that is not under a permissive licence. Upstream changes are merged in by hand; the
[polyrepo](https://github.com/grammar-grove/polyrepo) records the last synced commit.

`grammar/cpp.js` is the C++ grammar and `grammar/c.js` is
[tree-sitter-c](https://github.com/grammar-grove/tree-sitter-c), vendored unchanged. A grammar that extends C++ vendors
both into its own `grammar/`. `queries/c/highlights.scm` is copied from tree-sitter-c.

## Use

This grammar is consumed by [tree-sitter-language-pack](https://github.com/xberg-io/tree-sitter-language-pack), which
pins it by commit. Versions are GitHub tags and releases; it is not published to any package registry. To release, raise
`metadata.version` in `tree-sitter.json`: CI tags it once the checks pass on `main`.

## Known limitations

The grammar parses source without running the preprocessor. See the
[open issues](https://github.com/grammar-grove/tree-sitter-cpp/issues) for what it does not parse yet; most are macros
that stand for syntax, and GNU extensions that the C grammar accepts and the C++ rules do not.

## Develop

Install [mise](https://mise.jdx.dev) and a C compiler, then:

```sh
mise install
mise run test     # generate the parser and run the tests
mise run verify   # the extra checks CI runs
mise run lint
mise run format
```

Change `grammar.js` or `grammar/cpp.js` and add a case under `test/corpus/` for every fix. Never rewrite published
history: downstream pins commits by SHA.

## License

[MIT](LICENSE), with the upstream authors' copyright retained.
