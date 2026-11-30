// bit_fields1
package main

import "core:testing"

// 5 + 6 + 5 = 16 bits, exactly one u16.
Color565 :: bit_field u16 {
	b: u8 | 5,
	g: u8 | 6,
	r: u8 | 5,
}

Packet_Kind :: enum u8 {
	Ping,
	Data,
	Ack,
}

Packet_Header :: bit_field u8 {
	version: u8          | 2,
	kind:    Packet_Kind | 3,
	urgent:  bool        | 1,
	_:       u8          | 2,
}

// From the right: version 1 is '01', .Ack is 2 or '010', urgent is '1', and
// the two unused bits are '00'.
ACK_HEADER_BITS :: 0b00_1_010_01

main :: proc() {
}

@(test)
test_colors :: proc(t: ^testing.T) {
	red: Color565
	red.r = 31
	testing.expect_value(t, transmute(u16)red, 0b11111_000000_00000)

	white := Color565{r = 31, g = 63, b = 31}
	testing.expect_value(t, transmute(u16)white, 0xffff)
}

@(test)
test_header :: proc(t: ^testing.T) {
	header := Packet_Header{version = 1, kind = .Ack, urgent = true}
	testing.expect_value(t, header.kind, Packet_Kind.Ack)
	testing.expect_value(t, size_of(header), 1)
	testing.expect_value(t, transmute(u8)header, ACK_HEADER_BITS)
}
