# Distinct types

In Go, `type Celsius float64` creates a new type and `type Celsius = float64`
an alias. In Odin, `Celsius :: f64` is an alias, and `Celsius :: distinct f64`
creates a new type that doesn't mix with `f64` unless you convert it. Use
`distinct` to let the compiler catch mix-ups of units, ids and handles.

## Further information

- [Odin overview: Distinct types](https://odin-lang.org/docs/overview/#distinct-types)
- [Odin overview: Type conversion](https://odin-lang.org/docs/overview/#type-conversion)
