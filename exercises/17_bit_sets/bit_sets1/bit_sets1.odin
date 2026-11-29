// bit_sets1
//
// In Go, flags are usually written by hand with `iota` and bit masks:
//
//     const (
//         Read = 1 << iota
//         Write
//         Execute
//     )
//     if perms&Write != 0 { ... }
//
// Odin has a built-in set type that stores one bit per enum value:
//
//     Permissions :: bit_set[Permission]
//     perms := Permissions{.Read, .Write}
//
//     .Write in perms        // is the element in the set?
//     .Write not_in perms    // is it not in the set?
//     a + b                  // union: everything in a or b
//     a - b                  // difference: what is in a but not in b
//     a & b                  // intersection: what is in both
//     a <= b                 // is a a subset of b?
//     card(a)                // how many elements are in the set
//
// A bit_set can also hold a range of small numbers, `bit_set[1 ..= 31]`. It is
// just the bits of an integer, so it's tiny and cheap to copy.
package main

import "core:testing"

Permission :: enum {
	Read,
	Write,
	Execute,
}

Permissions :: bit_set[Permission]

ADMIN :: Permissions{.Read, .Write, .Execute}
GUEST :: Permissions{.Read}

can_run :: proc(p: Permissions) -> bool {
	return .Read in p && .Execute in p
}

// An editor can do everything an admin can, except run programs.
//
// TODO: This gives the editor one more permission instead of one fewer.
editor_permissions :: proc() -> Permissions {
	editor := ADMIN
	editor += {.Execute}
	return editor
}

// TODO: Return the permissions that both `a` and `b` have. This returns the
// permissions that either of them has.
shared_permissions :: proc(a, b: Permissions) -> Permissions {
	return a + b
}

main :: proc() {
	// You can optionally experiment here.
}

// Don't change the tests!

@(test)
test_admin :: proc(t: ^testing.T) {
	testing.expect(t, .Write in ADMIN)
	testing.expect(t, .Write not_in GUEST)
	testing.expect_value(t, card(ADMIN), 3)
	testing.expect(t, can_run(ADMIN))
}

@(test)
test_editor :: proc(t: ^testing.T) {
	editor := editor_permissions()
	testing.expect(t, !can_run(editor), "an editor must not be able to run programs")
	testing.expect(t, .Write in editor, "an editor must be able to write")
	testing.expect(t, GUEST <= editor, "an editor can do everything a guest can")
}

@(test)
test_shared :: proc(t: ^testing.T) {
	testing.expect_value(t, shared_permissions(ADMIN, GUEST), Permissions{.Read})
	testing.expect_value(t, shared_permissions({.Write}, {.Execute}), Permissions{})
}

@(test)
test_days :: proc(t: ^testing.T) {
	busy_days: bit_set[1 ..= 31]
	busy_days += {1, 15, 30}
	testing.expect(t, 15 in busy_days)
	testing.expect(t, 16 not_in busy_days)
}
