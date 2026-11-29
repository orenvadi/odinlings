// when1
//
// Go picks code per platform with build tags and separate files:
//
//     //go:build windows
//
// Odin has `when`, an `if` statement that is decided at compile time. The
// branch that is not taken is thrown away and NOT type checked, so it may
// even call procedures that don't exist on this platform:
//
//     when ODIN_OS == .Windows {
//         ...
//     } else {
//         ...
//     }
//
// Useful built-in constants: ODIN_OS, ODIN_ARCH, ODIN_DEBUG, ODIN_ENDIAN.
//
// `#assert(condition)` stops the BUILD (not the program) if it is false.
//
// `#config(NAME, default)` reads a value given on the command line:
//
//     odin run . -define:VERBOSE=true
package main

import "core:fmt"

VERBOSE :: #config(VERBOSE, false)

// Buffers are processed in chunks of 64 bytes, so the size must be a multiple
// of 64.
//
// TODO: The #assert below stops the build. Pick a size close to 1000 that
// passes it.
BUFFER_SIZE :: 1000
#assert(BUFFER_SIZE % 64 == 0, "BUFFER_SIZE must be a multiple of 64")

Header :: struct {
	id:    u32,
	flags: u16,
	kind:  u8,
}
// The struct has a padding byte at the end, so it is 8 bytes.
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

	// TODO: This procedure only exists when compiling for the web (JS). A
	// normal `if` still type checks its body, so the compiler complains.
	if ODIN_OS == .JS {
		browser_only_procedure()
	}

	// Constants are compile-time values, so they can be used as array sizes.
	buffer: [BUFFER_SIZE]u8
	fmt.println("buffer has", len(buffer), "bytes")
}
