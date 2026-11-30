# Compile time

`when` is an `if` that is decided at compile time; the branch that isn't taken
is not even type checked. It replaces Go's build tags. `#assert` stops the
build when a condition is false, and `#config` reads values given with
`-define:NAME=value` on the command line.

## Further information

- [Odin overview: when statement](https://odin-lang.org/docs/overview/#when-statement)
- [Odin overview: Built-in procedures and directives](https://odin-lang.org/docs/overview/#directives)
