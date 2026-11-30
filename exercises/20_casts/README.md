# Casts

Odin has three kinds of conversions: `T(x)` (or `cast(T)x`) converts a value,
`transmute(T)x` reinterprets the bits of a value as another type of the same
size, and `auto_cast x` converts to whatever type is needed. Variables are
zeroed, unless you write `= ---`.

## Further information

- [Odin overview: Type conversion](https://odin-lang.org/docs/overview/#type-conversion)
- [Odin overview: Zero values](https://odin-lang.org/docs/overview/#zero-values)
