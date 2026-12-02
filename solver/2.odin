package solver

import "core:fmt"


run_2 :: proc() {
	WAYPOINT_COUNT :: 6

	waypoint_index :: proc(c: byte) -> (index: int, ok: bool) {
		switch c {
		case 'r':
			return 0, true
		case 'o':
			return 1, true
		case 'y':
			return 2, true
		case 'g':
			return 3, true
		case 'b':
			return 4, true
		case 'v':
			return 5, true
		}
		return 0, false
	}

	travel_distance :: proc(program: string) -> (total: int) {
		current := 0 // start red

		for i in 0 ..< len(program) {
			next, ok := waypoint_index(program[i])
			if !ok {
				continue
			}

			distance := (next - current + WAYPOINT_COUNT) % WAYPOINT_COUNT
			if distance == 0 {
				distance = WAYPOINT_COUNT
			}

			total += distance
			current = next
		}

		return
	}

	rearranged_distance :: proc(program: string) -> (total: int) {
		counts: [WAYPOINT_COUNT]int
		remaining := 0

		for i in 0 ..< len(program) {
			if index, ok := waypoint_index(program[i]); ok {
				counts[index] += 1
				remaining += 1
			}
		}

		current := 0 // red

		for remaining > 0 {
			for offset in 0 ..< WAYPOINT_COUNT {
				next := (current - offset + WAYPOINT_COUNT) % WAYPOINT_COUNT
				if counts[next] == 0 {
					continue
				}

				counts[next] -= 1
				total += WAYPOINT_COUNT - offset
				current = next
				remaining -= 1
				break
			}
		}

		return
	}
	program, raw := get_input(2)
	defer delete(raw)

	fmt.println("Part 1:", travel_distance(program))
	fmt.println("Part 2:", rearranged_distance(program))
}
