// matrices1
//
// Odin has a built-in matrix type, `matrix[rows, columns]Element`. In Go you
// would need a library like gonum.
//
//     m := matrix[2, 2]f32{
//         1, 2,
//         3, 4,
//     }
//
// The literal is written row by row, like on paper, and `m[row, column]`
// reads one element.
//
// `*` between matrices is real matrix multiplication, not element by
// element, so the shapes must fit: `[A, B] * [B, C]` gives `[A, C]`. A matrix
// times an array treats the array as a column vector.
//
// Converting a single number to a matrix type gives a diagonal matrix, so
// `(matrix[2, 2]f32)(1)` is the identity matrix. `core:math/linalg` has more
// helpers, like `transpose`, `inverse` and rotation matrices.
package main

import "core:math/linalg"
import "core:testing"

// Rotates a point by 90 degrees counter-clockwise: (1, 0) ends up at (0, 1),
// and (0, 1) ends up at (-1, 0).
//
// TODO: This matrix rotates clockwise. Remember that each column is where one
// axis ends up: the first column is where (1, 0) goes.
rotate_90 :: proc(p: [2]f32) -> [2]f32 {
	m := matrix[2, 2]f32{
		0, 1,
		-1, 0,
	}
	return m * p
}

// TODO: A 2x3 matrix times a 2x3 matrix doesn't work. Make `b` a 3x2 matrix
// with the rows {1, 0}, {0, 1} and {1, 1}, so that the result is 2x2.
multiply_example :: proc() -> matrix[2, 2]f32 {
	a := matrix[2, 3]f32{
		1, 2, 3,
		4, 5, 6,
	}
	b := matrix[2, 3]f32{
		1, 0, 1,
		0, 1, 1,
	}
	return a * b
}

main :: proc() {
	// You can optionally experiment here.
}

// Don't change the tests!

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
