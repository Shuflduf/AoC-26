package solver

import "core:fmt"
import "core:strings"


run_4_2024 :: proc() {
	DIRS := [8][2]int{{-1, -1}, {0, -1}, {1, -1}, {-1, 0}, {1, 0}, {-1, 1}, {0, 1}, {1, 1}}

	safe_pos :: proc(board: ^[dynamic]string, x, y: int) -> bool {
		return x < len(board[0]) && y < len(board) && x >= 0 && y >= 0
	}

	test_dir :: proc(board: ^[dynamic]string, x, y: int, dir: [2]int) -> bool {
		MATCH_STR := "XMAS"

		ax := x
		ay := y

		for i in 0 ..< len(MATCH_STR) {
			char := MATCH_STR[i]
			if safe_pos(board, ax, ay) && board[ay][ax] == char {
				ax += dir[0]
				ay += dir[1]
			} else {
				return false
			}
		}

		return true
	}

	test_cross :: proc(board: ^[dynamic]string, x, y: int) -> bool {
		CORNER_DIRS := [4][2]int{{-1, -1}, {1, -1}, {-1, 1}, {1, 1}}
		if board[y][x] != 'A' {
			return false
		}

		for dir in CORNER_DIRS {
			if !safe_pos(board, x + dir[0], y + dir[1]) {
				return false
			}
		}

		tl_br :=
			(board[y - 1][x - 1] == 'M' && board[y + 1][x + 1] == 'S') ||
			(board[y - 1][x - 1] == 'S' && board[y + 1][x + 1] == 'M')

		tr_bl :=
			(board[y - 1][x + 1] == 'M' && board[y + 1][x - 1] == 'S') ||
			(board[y - 1][x + 1] == 'S' && board[y + 1][x - 1] == 'M')

		return tl_br && tr_bl
	}


	word_search, raw := get_input(4_2024)
	defer delete(raw)

	lines := make([dynamic]string)

	for line in strings.split_lines_iterator(&word_search) {
		if len(line) > 0 {
			append(&lines, line)
		}
	}

	line_length := len(lines[0])
	part_1 := 0
	part_2 := 0

	for y in 0 ..< len(lines) {
		for x in 0 ..< line_length {
			for dir in DIRS {
				if test_dir(&lines, x, y, dir) {
					part_1 += 1
				}
			}
			if test_cross(&lines, x, y) {
				part_2 += 1
			}
		}
	}

	fmt.println("Part 1:", part_1)
	fmt.println("Part 2:", part_2)
}
