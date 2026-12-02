package solver
import "core:fmt"
import "core:os"

get_input :: proc(id: int) -> string {
	file := fmt.aprintf("inputs/%d.txt", id)
	fmt.println(file)
	data, res := os.read_entire_file(file, context.allocator)
	if res != nil {
		panic("Failed to read from file")
	}
	defer delete(data)

	return string(data)
}
