package main

import "core:fmt"
import "core:os"
import "core:slice"
import "core:strconv"
import "core:strings"

Entry :: struct {
	id:    int,
	count: int,
}


main :: proc() {
	data, ok := os.read_entire_file("inputs/1.txt", context.allocator)
	defer delete(data)

	counts := make(map[int]int)
	defer delete(counts)

	iter := string(data)
	for line in strings.split_lines_iterator(&iter) {
		id, _ := strconv.parse_int(line, 10)
		counts[id] += 1
	}

	entries := make([dynamic]Entry)
	defer delete(entries)
	for id, count in counts {
		append(&entries, Entry{id, count})
	}

	slice.sort_by(entries[:], proc(a, b: Entry) -> bool {
		return a.count > b.count
	})

	upper_product := entries[0].id * entries[1].id * entries[2].id
	lower_product :=
		entries[len(entries) - 1].id * entries[len(entries) - 2].id * entries[len(entries) - 3].id
	fmt.println("Answer 1: ", upper_product)
	fmt.println("Answer 2: ", lower_product)
}
