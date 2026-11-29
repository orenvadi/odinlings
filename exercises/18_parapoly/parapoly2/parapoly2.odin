// parapoly2
//
// Structs can take parameters too:
//
//     Go:    type Stack[T any] struct { items []T }
//     Odin:  Stack :: struct($T: typeid) { ... }
//
// Just like procedures, Odin structs can also take compile-time values. This
// stack has a fixed capacity that is part of its type, so it needs no heap
// allocation at all:
//
//     Stack :: struct($T: typeid, $N: int) {
//         items: [N]T,
//         count: int,
//     }
//
//     s: Stack(int, 8)    // a stack of at most 8 ints
//
// Procedures that work on any stack write the parameters with `$` again:
//
//     push :: proc(s: ^Stack($T, $N), item: T) -> bool
package main

import "core:testing"

Stack :: struct($T: typeid, $N: int) {
	items: [N]T,
	count: int,
}

// TODO: A stack of at most 3 ints. The compiler says that a parameter is
// missing.
Small_Int_Stack :: Stack(int)

push :: proc(s: ^Stack($T, $N), item: T) -> (ok: bool) {
	if s.count >= N {
		return false
	}
	s.items[s.count] = item
	s.count += 1
	return true
}

// Removes the top item and returns it.
//
// TODO: Popping one item should remove exactly one item.
pop :: proc(s: ^Stack($T, $N)) -> (item: T, ok: bool) {
	if s.count == 0 {
		return
	}
	item = s.items[s.count - 1]
	s.count -= 2
	return item, true
}

// A generic pair. The two fields can have different types.
Pair :: struct($A, $B: typeid) {
	first:  A,
	second: B,
}

main :: proc() {
	// You can optionally experiment here.
}

// Don't change the tests!

@(test)
test_int_stack :: proc(t: ^testing.T) {
	numbers: Small_Int_Stack
	testing.expect(t, push(&numbers, 1))
	testing.expect(t, push(&numbers, 2))
	testing.expect(t, push(&numbers, 3))
	testing.expect(t, !push(&numbers, 4), "the stack holds at most 3 items")

	top, ok := pop(&numbers)
	testing.expect(t, ok)
	testing.expect_value(t, top, 3)

	top, ok = pop(&numbers)
	testing.expect(t, ok)
	testing.expect_value(t, top, 2)

	top, ok = pop(&numbers)
	testing.expect(t, ok)
	testing.expect_value(t, top, 1)

	_, ok = pop(&numbers)
	testing.expect(t, !ok, "the stack should be empty now")
}

@(test)
test_string_stack :: proc(t: ^testing.T) {
	words: Stack(string, 2)
	testing.expect(t, push(&words, "hello"))
	word, ok := pop(&words)
	testing.expect(t, ok)
	testing.expect_value(t, word, "hello")
}

@(test)
test_pair :: proc(t: ^testing.T) {
	p := Pair(string, int){"answer", 42}
	testing.expect_value(t, p.first, "answer")
	testing.expect_value(t, p.second, 42)
}
