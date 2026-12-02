package solver
import "core:fmt"
import "core:os"

get_input :: proc(id: int) -> (string, []byte) {
	file := fmt.aprintf("inputs/%d.txt", id)
	defer delete(file)
	data, res := os.read_entire_file(file, context.allocator)
	if res != nil {
		panic("Failed to read from file")
	}
	return string(data), data
}
