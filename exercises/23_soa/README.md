# Structure of arrays

`#soa[N]T`, `#soa[]T` and `#soa[dynamic]T` store each field of a struct in
its own array, which is friendlier to the CPU cache when a loop only touches
some of the fields. You still index it like a normal array, and you can also
get one field of every element at once.

## Further information

- [Odin overview: SOA data types](https://odin-lang.org/docs/overview/#soa-data-types)
