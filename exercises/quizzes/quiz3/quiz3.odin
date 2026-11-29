// quiz3
//
// This quiz covers distinct types and bit sets, together with enumerated
// arrays, error handling and memory from the earlier topics.
//
// An adventurer's inventory has a weight limit, and cursed items can't be
// picked up at all.
//
// TODO: There are three bugs in the code below. Read the comments, then let
// the failing tests tell you where to look.
package main

import "core:testing"

Item_Kind :: enum {
	Sword,
	Shield,
	Potion,
}

Tag :: enum {
	Magic,
	Cursed,
	Heavy,
}

Weight :: distinct int

Item :: struct {
	name:   string,
	kind:   Item_Kind,
	tags:   bit_set[Tag],
	weight: Weight,
}

Inventory_Error :: enum {
	None,
	Too_Heavy,
	Cursed,
}

// The total weight may be exactly MAX_WEIGHT, but not more.
MAX_WEIGHT :: Weight(20)

Inventory :: struct {
	items:  [dynamic]Item,
	weight: Weight,
}

add_item :: proc(inv: ^Inventory, item: Item) -> Inventory_Error {
	if .Cursed in item.tags {
		return .Cursed
	}
	if inv.weight + item.weight >= MAX_WEIGHT {
		return .Too_Heavy
	}
	append(&inv.items, item)
	inv.weight += item.weight
	return .None
}

// Adds items until one of them fails. 'added' is how many were really added.
add_all :: proc(inv: ^Inventory, items: ..Item) -> (added: int, err: Inventory_Error) {
	for item in items {
		added += 1
		add_item(inv, item) or_return
	}
	return
}

count_by_kind :: proc(inv: Inventory) -> (counts: [Item_Kind]int) {
	for item in inv.items {
		counts[item.kind] += 1
	}
	return
}

// Frees the memory of the inventory.
destroy_inventory :: proc(inv: ^Inventory) {
	clear(&inv.items)
}

main :: proc() {
	// You can optionally experiment here.
}

// Don't change the tests!

@(test)
test_weight_limit :: proc(t: ^testing.T) {
	inv: Inventory
	defer destroy_inventory(&inv)

	added, err := add_all(
		&inv,
		Item{"rusty sword", .Sword, {}, 5},
		Item{"magic shield", .Shield, {.Magic}, 10},
		Item{"health potion", .Potion, {}, 1},
		Item{"red potion", .Potion, {.Magic}, 4},
		Item{"anvil", .Shield, {.Heavy}, 50},
	)
	testing.expect_value(t, err, Inventory_Error.Too_Heavy)
	testing.expect_value(t, added, 4)
	testing.expect_value(t, inv.weight, MAX_WEIGHT)
}

@(test)
test_cursed :: proc(t: ^testing.T) {
	inv: Inventory
	defer destroy_inventory(&inv)

	added, err := add_all(&inv, Item{"cursed ring", .Potion, {.Cursed, .Magic}, 0})
	testing.expect_value(t, err, Inventory_Error.Cursed)
	testing.expect_value(t, added, 0)
	testing.expect_value(t, len(inv.items), 0)
}

@(test)
test_count_by_kind :: proc(t: ^testing.T) {
	inv: Inventory
	defer destroy_inventory(&inv)

	_, err := add_all(
		&inv,
		Item{"health potion", .Potion, {}, 1},
		Item{"wooden sword", .Sword, {}, 3},
		Item{"red potion", .Potion, {.Magic}, 1},
	)
	testing.expect_value(t, err, Inventory_Error.None)

	counts := count_by_kind(inv)
	testing.expect_value(t, counts[.Potion], 2)
	testing.expect_value(t, counts[.Sword], 1)
	testing.expect_value(t, counts[.Shield], 0)
}
