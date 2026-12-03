package solver

import "core:fmt"
import "core:strings"

run_3 :: proc() {
	iter, data := get_input(3)
	defer delete(data)

	lines := make([dynamic]string, 0, 256)
	defer delete(lines)
	for line in strings.split_lines_iterator(&iter) {
		if len(line) > 0 do append(&lines, line)
	}

	h := len(lines)
	w := len(lines[0])

	trees := make([]bool, w * h)
	defer delete(trees)

	points := make([dynamic][2]int, 0, 2048)
	defer delete(points)

	for line, y in lines[:] {
		for x in 0 ..< len(line) {
			if line[x] == '#' {
				trees[y * w + x] = true
				append(&points, [2]int{x, y})
			}
		}
	}

	part_1 := 0
	for y1 in 0 ..< h {
		for y2 in y1 + 1 ..< h {
			d := y2 - y1
			for x in 0 ..< w - d {
				if trees[y1 * w + x] &&
				   trees[y1 * w + x + d] &&
				   trees[y2 * w + x] &&
				   trees[y2 * w + x + d] {
					part_1 += 1
				}
			}
		}
	}

	part_2 := 0
	n := len(points)
	for i in 0 ..< n {
		a := points[i]
		for j in i + 1 ..< n {
			b := points[j]

			if (a[0] + b[0] + a[1] + b[1]) % 2 != 0 do continue

			dx := b[0] - a[0]
			dy := b[1] - a[1]

			c := [2]int{(a[0] + b[0] - dy) / 2, (a[1] + b[1] + dx) / 2}
			e := [2]int{(a[0] + b[0] + dy) / 2, (a[1] + b[1] - dx) / 2}

			if c[0] < 0 || c[0] >= w || c[1] < 0 || c[1] >= h do continue
			if e[0] < 0 || e[0] >= w || e[1] < 0 || e[1] >= h do continue

			if trees[c[1] * w + c[0]] && trees[e[1] * w + e[0]] {
				part_2 += 1
			}
		}
	}
	part_2 /= 2

	fmt.println("Part 1:", part_1)
	fmt.println("Part 2:", part_2)
}
