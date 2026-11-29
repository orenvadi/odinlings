// parapoly2
package main

import "core:testing"

Stack :: struct($T: typeid, $N: int) {
	items: [N]T,
	count: int,
}

// Both parameters are given: the element type and the capacity.
Small_Int_Stack :: Stack(int, 3)

push :: proc(s: ^Stack($T, $N), item: T) -> (ok: bool) {
	if s.count >= N {
		return false
	}
	s.items[s.count] = item
	s.count += 1
	return true
}

// Count down by one, then the top item is at the new count.
pop :: proc(s: ^Stack($T, $N)) -> (item: T, ok: bool) {
	if s.count == 0 {
		return
	}
	s.count -= 1
	item = s.items[s.count]
	return item, true
}

Pair :: struct($A, $B: typeid) {
	first:  A,
	second: B,
}

main :: proc() {
}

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
