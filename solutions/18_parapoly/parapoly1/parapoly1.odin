// parapoly1
package main

import "base:intrinsics"
import "core:testing"

// `$T` declares the element type; `x` uses the same `T`.
contains :: proc(list: []$T, x: T) -> bool {
	for item in list {
		if item == x {
			return true
		}
	}
	return false
}

// The running total has the same type as the elements.
sum :: proc(arr: [$N]$T) -> T where intrinsics.type_is_numeric(T) {
	total: T
	for x in arr {
		total += x
	}
	return total
}

filled :: proc($N: int, value: $T) -> [N]T where N > 0 {
	result: [N]T
	for &x in result {
		x = value
	}
	return result
}

biggest_value :: proc($T: typeid) -> T where intrinsics.type_is_integer(T) {
	return max(T)
}

main :: proc() {
}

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
