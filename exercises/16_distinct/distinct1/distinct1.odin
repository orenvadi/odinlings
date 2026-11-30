// distinct1
//
// In Go, `type Celsius float64` makes a new type and `type Celsius = float64`
// makes an alias. Odin is the other way around:
//
//     Celsius :: f64             // an alias: Celsius IS f64
//     Celsius :: distinct f64    // a new type: it doesn't mix with f64
//
// So if you want the compiler to catch unit mix-ups, you need `distinct`. You
// can still convert between them explicitly, `f64(c)`, when you really mean
// it. It works for any type, not only numbers:
//
//     User_Id  :: distinct int
//     Order_Id :: distinct int    // a User_Id can't be passed as an Order_Id
//
// `#assert(condition)` checks a condition at compile time and stops the build
// if it is false.
package main

import "core:testing"

// TODO: Right now these are aliases, so Meters and Feet are the same type and
// the #assert below stops the build. Make them two distinct types.
Meters :: f64
Feet :: f64

#assert(Meters != Feet)

feet_to_meters :: proc(f: Feet) -> Meters {
	return Meters(f * 0.3048)
}

add_distances :: proc(a, b: Meters) -> Meters {
	return a + b
}

// The total distance in meters of a jump (measured in feet) and a walk
// (measured in meters).
//
// TODO: While Meters and Feet are aliases, this compiles, but it's a bug!
// Once they are distinct, the compiler rejects it. Convert the feet first.
total_distance :: proc(jump: Feet, walk: Meters) -> Meters {
	return add_distances(jump, walk)
}

main :: proc() {
	// You can optionally experiment here.
}

// Don't change the tests!

@(test)
test_total_distance :: proc(t: ^testing.T) {
	total := total_distance(6, 2)
	testing.expect(t, total > 3.82 && total < 3.83, "6 feet plus 2 meters is about 3.83 meters")
}
