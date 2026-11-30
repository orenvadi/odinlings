// bit_fields1
//
// Sometimes data is packed into single bits: in file formats, network
// packets, or 16-bit colors. In Go you write the masks and shifts by hand:
//
//     r := (c >> 11) & 0x1f
//
// Odin can describe the layout with a `bit_field`, and you use it like a
// struct:
//
//     Color565 :: bit_field u16 {
//         b: u8 | 5,    // 5 bits, read and written as a u8
//         g: u8 | 6,
//         r: u8 | 5,
//     }
//
// The first field uses the lowest bits. The sizes must add up to at most the
// size of the backing type (u16 has 16 bits). `transmute` shows the whole
// thing as its backing integer.
package main

import "core:testing"

// TODO: The compiler says the fields don't fit into a u16. A 5-6-5 color
// gives green 6 bits.
Color565 :: bit_field u16 {
	b: u8 | 5,
	g: u8 | 7,
	r: u8 | 5,
}

Packet_Kind :: enum u8 {
	Ping,
	Data,
	Ack,
}

// version is in bits 0-1, kind in bits 2-4 and urgent in bit 5.
Packet_Header :: bit_field u8 {
	version: u8          | 2,
	kind:    Packet_Kind | 3,
	urgent:  bool        | 1,
	_:       u8          | 2, // unused bits
}

// TODO: Write the byte that 'Packet_Header{version = 1, kind = .Ack,
// urgent = true}' is stored as. Work it out bit by bit, from the right.
ACK_HEADER_BITS :: 0b0000_0000

main :: proc() {
	// You can optionally experiment here.
}

// Don't change the tests!

@(test)
test_colors :: proc(t: ^testing.T) {
	red: Color565
	red.r = 31 // the biggest number that fits into 5 bits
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
