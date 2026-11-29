// casts1
package main

import "core:testing"

// `transmute` keeps the bits. f32 and u32 are both 4 bytes.
float_bits :: proc(f: f32) -> u32 {
	return transmute(u32)f
}

// Little endian: the bytes are 0x00, 0x00, 0x80, 0x3f.
LAST_BYTE_OF_ONE :: 0x3f

takes_f64 :: proc(x: f64) -> f64 {
	return x * 2
}

// An explicit conversion. 'takes_f64(auto_cast count)' works too.
double_count :: proc(count: int) -> f64 {
	return takes_f64(f64(count))
}

main :: proc() {
}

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
