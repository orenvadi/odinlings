// matrices1
package main

import "core:math/linalg"
import "core:testing"

// The first column (0, 1) is where (1, 0) goes, the second column (-1, 0) is
// where (0, 1) goes.
rotate_90 :: proc(p: [2]f32) -> [2]f32 {
	m := matrix[2, 2]f32{
		0, -1,
		1, 0,
	}
	return m * p
}

// [2, 3] * [3, 2] gives [2, 2].
multiply_example :: proc() -> matrix[2, 2]f32 {
	a := matrix[2, 3]f32{
		1, 2, 3,
		4, 5, 6,
	}
	b := matrix[3, 2]f32{
		1, 0,
		0, 1,
		1, 1,
	}
	return a * b
}

main :: proc() {
}

@(test)
test_basics :: proc(t: ^testing.T) {
	m := matrix[2, 2]f32{
		1, 2,
		3, 4,
	}
	testing.expect_value(t, m[0, 1], 2)
	testing.expect_value(t, m[1, 0], 3)

	identity := (matrix[2, 2]f32)(1)
	testing.expect(t, m * identity == m)
}

@(test)
test_rotate :: proc(t: ^testing.T) {
	testing.expect_value(t, rotate_90({1, 0}), [2]f32{0, 1})
	testing.expect_value(t, rotate_90({0, 1}), [2]f32{-1, 0})
}

@(test)
test_multiply :: proc(t: ^testing.T) {
	c := multiply_example()
	testing.expect_value(t, c[0, 0], 4)
	testing.expect_value(t, c[1, 1], 11)
}

@(test)
test_transpose :: proc(t: ^testing.T) {
	a := matrix[2, 3]f32{
		1, 2, 3,
		4, 5, 6,
	}
	at := linalg.transpose(a)
	testing.expect_value(t, at[2, 0], 3)
}
