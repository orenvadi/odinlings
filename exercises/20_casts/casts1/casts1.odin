// casts1
//
// Go has one kind of conversion, `T(x)`, and needs `unsafe` or
// `math.Float32bits` to look at the raw bits of a value. Odin has three:
//
//     T(x), or cast(T)x    // convert the VALUE: int(f32(3.9)) is 3
//     transmute(T)x        // keep the same BITS and read them as another
//                          // type; both types must have the same size
//     auto_cast x          // convert to whatever type is needed right
//                          // there. Handy, but it hides what is going on,
//                          // so use it rarely.
//
// Odin zeroes every variable like Go does, but you can opt out with `---`.
// The memory is then left as it is: a little faster, but full of garbage
// until you write to it:
//
//     buffer: [4096]u8 = ---
package main

import "core:testing"

// Returns the raw bits of a float. The float 1.0 is stored as 0x3f80_0000.
//
// TODO: 'u32(f)' converts the VALUE, so 1.0 becomes 1. Keep the bits instead.
float_bits :: proc(f: f32) -> u32 {
	return u32(f)
}

// The bits of 1.0, 0x3f80_0000, transmuted to 4 bytes. Most computers are
// little endian: the lowest byte comes first.
//
// TODO: Which byte ends up at index 3? Replace the 0.
LAST_BYTE_OF_ONE :: 0

takes_f64 :: proc(x: f64) -> f64 {
	return x * 2
}

// TODO: 'count' is an int, but 'takes_f64' wants an f64. Odin never converts
// numbers silently. Convert it explicitly, or try 'auto_cast'.
double_count :: proc(count: int) -> f64 {
	return takes_f64(count)
}

main :: proc() {
	// You can optionally experiment here.
}

// Don't change the tests!

@(test)
test_value_conversion :: proc(t: ^testing.T) {
	f: f32 = 3.9
	testing.expect_value(t, int(f), 3)
}

@(test)
test_float_bits :: proc(t: ^testing.T) {
	testing.expect_value(t, float_bits(1.0), 0x3f80_0000)
	testing.expect_value(t, float_bits(-2.0), 0xc000_0000)
}

@(test)
test_bytes :: proc(t: ^testing.T) {
	bits := float_bits(1.0)
	bytes := transmute([4]u8)bits
	testing.expect_value(t, bytes[3], LAST_BYTE_OF_ONE)
}

@(test)
test_double_count :: proc(t: ^testing.T) {
	testing.expect_value(t, double_count(21), 42)
}
