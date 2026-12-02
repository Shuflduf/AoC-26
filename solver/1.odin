package solver

import "core:fmt"
import "core:slice"
import "core:strconv"
import "core:strings"

run_1 :: proc() {
	Entry :: struct {
		id:    int,
		count: int,
	}

	iter, data := get_input(1)
	defer delete(data)

	counts := make(map[int]int)
	defer delete(counts)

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

	l := len(entries)
	part_1 := entries[0].id * entries[1].id * entries[2].id
	part_2 := entries[l - 1].id * entries[l - 2].id * entries[l - 3].id

	fmt.println("Part 1:", part_1)
	fmt.println("Part 2:", part_2)
}
