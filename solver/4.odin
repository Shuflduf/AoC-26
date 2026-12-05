package solver

import "core:fmt"
import "core:strings"


run_4 :: proc() {

	min_period :: proc(s: []u8) -> int {
		n := len(s)

		known_pos := make([dynamic]int, 0, 1024)
		defer delete(known_pos)
		known_col := make([dynamic]u8, 0, 1024)
		defer delete(known_col)

		for i in 0 ..< n {
			if s[i] != '?' {
				append(&known_pos, i)
				append(&known_col, s[i])
			}
		}

		seen := make([]u8, n)
		defer delete(seen)
		stamp := make([]int, n)
		defer delete(stamp)

		m := len(known_pos)
		for p in 1 ..= n {
			ok := true
			for k in 0 ..< m {
				r := known_pos[k] % p
				c := known_col[k]
				if stamp[r] != p {
					stamp[r] = p
					seen[r] = c
				} else if seen[r] != c {
					ok = false
					break
				}
			}
			if ok do return p
		}

		return n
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
