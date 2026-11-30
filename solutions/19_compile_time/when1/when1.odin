// when1
package main

import "core:fmt"

VERBOSE :: #config(VERBOSE, false)

// 1024 = 16 * 64.
BUFFER_SIZE :: 1024
#assert(BUFFER_SIZE % 64 == 0, "BUFFER_SIZE must be a multiple of 64")

Header :: struct {
	id:    u32,
	flags: u16,
	kind:  u8,
}
#assert(size_of(Header) == 8)

when ODIN_OS == .Windows {
	NEWLINE :: "\r\n"
} else {
	NEWLINE :: "\n"
}

main :: proc() {
	fmt.print("hello from", ODIN_OS, "on", ODIN_ARCH, NEWLINE)

	when VERBOSE {
		fmt.println("verbose mode is on")
	}

	// `when` throws the branch away on every other platform, so the missing
	// procedure is never looked at.
	when ODIN_OS == .JS {
		browser_only_procedure()
	}

	buffer: [BUFFER_SIZE]u8
	fmt.println("buffer has", len(buffer), "bytes")
}
