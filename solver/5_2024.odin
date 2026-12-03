package solver

import "core:fmt"
import "core:strconv"
import "core:strings"

run_5_2024 :: proc() {
	data, raw := get_input(5_2024)
	defer delete(raw)

	parts := strings.split(data, "\n\n")

	rules := make([dynamic][2]int)
	for line in strings.split_lines_iterator(&parts[0]) {
		// if len(line) < 1 {
		// 	break
		// }
		// fmt.println(line)
		rule_parts := strings.split(line, "|")
		lower, _ := strconv.parse_int(rule_parts[0], 10)
		upper, _ := strconv.parse_int(rule_parts[1], 10)
		append(&rules, [2]int{lower, upper})
	}

	fmt.println(rules)
}
