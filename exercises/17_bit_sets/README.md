# Bit sets

A `bit_set[Enum]` stores one bit for every value of an enum, or for every
number in a small range. It replaces the hand-written `1 << iota` flags you
know from Go, and it supports set operations: `in`, `not_in`, `+`, `-`, `&`,
`<=` and `card`.

## Further information

- [Odin overview: bit_set](https://odin-lang.org/docs/overview/#bit-sets)
