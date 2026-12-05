package solver

import "core:fmt"
import "core:strings"


run_4 :: proc() {

	min_period :: proc(s: []u8) -> int {
		outer: for i in 1 ..= len(s) {
			instructions := make([dynamic]u8, i)
			defer delete(instructions)

			for char_i in 0 ..< len(s) {
				char := s[char_i]
				if char == '?' do continue
				inst_i := char_i % i
				if instructions[inst_i] == 0 {
					instructions[inst_i] = char
				} else if instructions[inst_i] != char {
					continue outer
				}
			}
			return i
		}
		return len(s)
	}

	iter, data := get_input(4)
	defer delete(data)

	total := 0
	count := 0

	barcode := make([dynamic]u8, 0, 4096)
	defer delete(barcode)

	for line in strings.split_lines_iterator(&iter) {
		append(&barcode, ..transmute([]u8)line)
		if len(line) == 0 do continue

		total += min_period(transmute([]u8)line)
		count += 1
	}

	fmt.println("Barcodes:", count)
	fmt.println("Part 1:", total)
	fmt.println("Part 2:", min_period(barcode[:]))
}
