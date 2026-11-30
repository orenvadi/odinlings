// soa1
//
// A normal array of structs keeps each struct together in memory:
//
//     x y alive | x y alive | x y alive | ...
//
// When a hot loop only reads `x`, the CPU still has to load `y` and `alive`
// too. A structure of arrays (SOA) keeps each field in its own array instead:
//
//     x x x x ... | y y y y ... | alive alive alive ...
//
// In Go you would have to rewrite your struct by hand to get this. In Odin you
// add `#soa` to the array type, and keep writing `particles[i].x` as before:
//
//     particles: #soa[100]Particle
//     particles[3].x    // one field of one particle, as usual
//     particles.x       // the x of every particle, as its own array
//
// There are also `#soa[]T` slices and `#soa[dynamic]T` dynamic arrays.
package main

import "core:testing"

Particle :: struct {
	x, y:  f32,
	alive: bool,
}

// TODO: Make this a structure of arrays, so that 'particles.x' in the tests
// works.
Particles :: [4]Particle

main :: proc() {
	// You can optionally experiment here.
}

// Don't change the tests!

@(test)
test_soa_array :: proc(t: ^testing.T) {
	particles: Particles
	particles[0] = {1, 1, true}
	particles[1] = {2, 2, false}
	particles[2] = {3, 3, true}
	particles[3] = {4, 4, true}

	// It can be used just like a normal array.
	for &p in particles {
		if p.alive {
			p.y -= 1
		}
	}
	testing.expect_value(t, particles[1].y, 2)
	testing.expect_value(t, particles[2].y, 2)

	// But one field of every particle can also be read at once.
	total: f32
	for x in particles.x {
		total += x
	}
	testing.expect_value(t, total, 10)
}

@(test)
test_soa_dynamic :: proc(t: ^testing.T) {
	more: #soa[dynamic]Particle
	defer delete(more)
	append(&more, Particle{5, 5, true})
	append(&more, Particle{6, 6, false})
	testing.expect_value(t, len(more), 2)
	testing.expect_value(t, more[1].x, 6)
}
