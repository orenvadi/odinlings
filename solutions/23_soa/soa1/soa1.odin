// soa1
package main

import "core:testing"

Particle :: struct {
	x, y:  f32,
	alive: bool,
}

// `#soa` stores every field in its own array.
Particles :: #soa[4]Particle

main :: proc() {
}

@(test)
test_soa_array :: proc(t: ^testing.T) {
	particles: Particles
	particles[0] = {1, 1, true}
	particles[1] = {2, 2, false}
	particles[2] = {3, 3, true}
	particles[3] = {4, 4, true}

	for &p in particles {
		if p.alive {
			p.y -= 1
		}
	}
	testing.expect_value(t, particles[1].y, 2)
	testing.expect_value(t, particles[2].y, 2)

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
