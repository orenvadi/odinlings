// parapoly1
//
// Odin's generics are called parametric polymorphism ("parapoly"). Compare:
//
//     Go:    func Contains[T comparable](list []T, x T) bool
//     Odin:  contains :: proc(list: []$T, x: T) -> bool
//
// The `$` marks the place where `T` is declared, and the compiler works `T`
// out from the argument. Later uses of `T` are written without the `$`.
//
// Odin can do a few things that Go generics can't:
//
//   - Be generic over a compile-time VALUE, not only a type. `[$N]T` is an
//     array of any length, and `N` can be used inside the procedure.
//   - Take a type as an ordinary argument, `$T: typeid`, like `make` does.
//   - Check any compile-time condition with a `where` clause, for example
//     `where intrinsics.type_is_numeric(T)` or `where N > 0`.
package main

import "base:intrinsics"
import "core:testing"

// TODO: This only works for ints, but the tests also call it with strings.
// Make it work for a slice of any type: declare `$T` as the element type and
// use `T` for `x`.
contains :: proc(list: []int, x: int) -> bool {
	for item in list {
		if item == x {
			return true
		}
	}
	return false
}

// `N` and `T` are both worked out from the array that is passed in.
//
// TODO: This works for an array of ints, but not for an array of floats. The
// running total has the wrong type.
sum :: proc(arr: [$N]$T) -> T where intrinsics.type_is_numeric(T) {
	total: int
	for x in arr {
		total += x
	}
	return total
}

// Here `N` is passed explicitly, and it decides the size of the result.
filled :: proc($N: int, value: $T) -> [N]T where N > 0 {
	result: [N]T
	for &x in result {
		x = value
	}
	return result
}

// A type can be passed like any other argument.
biggest_value :: proc($T: typeid) -> T where intrinsics.type_is_integer(T) {
	return max(T)
}

main :: proc() {
	// You can optionally experiment here.
}

// Don't change the tests!

@(test)
test_contains :: proc(t: ^testing.T) {
	testing.expect(t, contains([]int{1, 2, 3}, 2))
	testing.expect(t, !contains([]int{1, 2, 3}, 4))
	testing.expect(t, contains([]string{"go", "odin", "c"}, "odin"))
}

@(test)
test_sum :: proc(t: ^testing.T) {
	testing.expect_value(t, sum([4]int{1, 2, 3, 4}), 10)
	testing.expect_value(t, sum([3]f32{0.5, 0.25, 0.25}), 1)
}

@(test)
test_filled :: proc(t: ^testing.T) {
	hellos := filled(3, "hello")
	testing.expect_value(t, len(hellos), 3)
	testing.expect_value(t, hellos[2], "hello")
}

@(test)
test_biggest_value :: proc(t: ^testing.T) {
	testing.expect_value(t, biggest_value(u8), 255)
	testing.expect_value(t, biggest_value(i16), 32767)
}
