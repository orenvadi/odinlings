// bit_sets1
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

// `-=` takes elements out of the set.
editor_permissions :: proc() -> Permissions {
	editor := ADMIN
	editor -= {.Execute}
	return editor
}

// `&` is the intersection: only what is in both sets.
shared_permissions :: proc(a, b: Permissions) -> Permissions {
	return a & b
}

main :: proc() {
}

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
