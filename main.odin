#+feature dynamic-literals

package main

import "core:fmt"
import "core:os"
import "core:strconv"
import "solver"

main :: proc() {
	if len(os.args) < 2 {
		fmt.println("Requires 1 argument")
		return
	}
	id, ok := strconv.parse_int(os.args[1])
	if !ok {
		fmt.println("Failed to parse argument")
		return
	}

	solvers := map[int]proc() {
		1      = solver.run_1,
		2      = solver.run_2,
		3      = solver.run_3,
		4      = solver.run_4,
		5      = solver.run_5,
		4_2024 = solver.run_4_2024,
		5_2024 = solver.run_5_2024,
	}
	defer delete(solvers)

	if fn, ok := solvers[id]; ok {
		fn()
	} else {
		fmt.println("Solver doesn't exist")
		return
	}
}
