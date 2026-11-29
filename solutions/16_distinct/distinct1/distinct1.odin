// distinct1
package main

import "core:testing"

// `distinct` makes new types, so Meters and Feet no longer mix.
Meters :: distinct f64
Feet :: distinct f64

#assert(Meters != Feet)

feet_to_meters :: proc(f: Feet) -> Meters {
	return Meters(f * 0.3048)
}

add_distances :: proc(a, b: Meters) -> Meters {
	return a + b
}

// The feet are converted to meters before they are added.
total_distance :: proc(jump: Feet, walk: Meters) -> Meters {
	return add_distances(feet_to_meters(jump), walk)
}

main :: proc() {
}

@(test)
test_total_distance :: proc(t: ^testing.T) {
	total := total_distance(6, 2)
	testing.expect(t, total > 3.82 && total < 3.83, "6 feet plus 2 meters is about 3.83 meters")
}
