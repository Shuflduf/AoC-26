package solver

import "core:fmt"
import "core:strconv"
import "core:strings"


run_5 :: proc() {
	Button_Kind :: enum {
		Append,
		Multiply,
		Divide,
		Replace,
		Octal,
		Backspace,
	}

	Button :: struct {
		kind: Button_Kind,
		a:    int,
		b:    int,
	}

	parse_buttons :: proc(s: string) -> [dynamic]Button {
		buttons := make([dynamic]Button, 0, 16)
		i := 0
		for i < len(s) {
			if s[i] != '[' {
				i += 1
				continue
			}
			j := i + 1
			for j < len(s) && s[j] != ']' do j += 1
			token := s[i + 1:j]
			i = j + 1

			if token == "oct" {
				append(&buttons, Button{kind = .Octal})
				continue
			}
			if token == "bksp" {
				append(&buttons, Button{kind = .Backspace})
				continue
			}
			if len(token) > 0 && token[0] == '*' {
				v, _ := strconv.parse_int(token[1:])
				append(&buttons, Button{kind = .Multiply, a = v})
				continue
			}
			if len(token) > 0 && token[0] == '/' {
				v, _ := strconv.parse_int(token[1:])
				append(&buttons, Button{kind = .Divide, a = v})
				continue
			}
			if arrow := strings.index(token, "->"); arrow >= 0 {
				a, _ := strconv.parse_int(token[:arrow])
				bv, _ := strconv.parse_int(token[arrow + 2:])
				append(&buttons, Button{kind = .Replace, a = a, b = bv})
				continue
			}

			v, ok := strconv.parse_int(token)
			if ok {
				append(&buttons, Button{kind = .Append, a = v})
			}
		}
		return buttons
	}

	apply_append :: proc(value, a: int) -> int {
		if value == 0 do return a
		mul := 1
		t := a
		if t == 0 {
			mul = 10
		} else {
			for t > 0 {
				mul *= 10
				t /= 10
			}
		}
		return value * mul + a
	}

	apply_replace :: proc(value, a, b: int) -> int {
		va := fmt.tprintf("%d", value)
		sa := fmt.tprintf("%d", a)
		sb := fmt.tprintf("%d", b)

		if strings.index(va, sa) < 0 do return value

		replaced, _ := strings.replace_all(va, sa, sb, context.temp_allocator)
		res, ok := strconv.parse_int(replaced)
		if !ok do return 0
		return res
	}

	apply_octal :: proc(value: int) -> int {
		if value == 0 do return 0
		v := value
		digits := make([dynamic]u8, 0, 32, context.temp_allocator)
		for v > 0 {
			append(&digits, u8(v % 8))
			v /= 8
		}
		res := 0
		for k := len(digits) - 1; k >= 0; k -= 1 {
			res = res * 10 + int(digits[k])
		}
		return res
	}

	apply_button :: proc(value: int, btn: Button) -> int {
		switch btn.kind {
		case .Append:
			return apply_append(value, btn.a)
		case .Multiply:
			return value * btn.a
		case .Divide:
			if btn.a == 0 do return value
			return value / btn.a
		case .Replace:
			return apply_replace(value, btn.a, btn.b)
		case .Octal:
			return apply_octal(value)
		case .Backspace:
			return value / 10
		}
		return value
	}

	sum_reachable :: proc(
		buttons: []Button,
		max_presses: int,
		limit: int,
	) -> (
		sum: int,
		count: int,
	) {
		reachable := make(map[int]bool)
		defer delete(reachable)

		frontier := make([dynamic]int, 0, 1024)
		defer delete(frontier)
		next := make([dynamic]int, 0, 4096)
		defer delete(next)

		append(&frontier, 0)
		reachable[0] = true

		presses := 0
		for len(frontier) > 0 {
			if max_presses >= 0 && presses >= max_presses do break
			presses += 1

			clear(&next)
			for v in frontier {
				for &btn in buttons {
					nv := apply_button(v, btn)
					if nv < 0 || nv > limit do continue
					if nv not_in reachable {
						reachable[nv] = true
						append(&next, nv)
					}
				}
			}

			clear(&frontier)
			for v in next do append(&frontier, v)
		}

		for v, _ in reachable {
			sum += v
		}
		count = len(reachable)
		return
	}; input, raw := get_input(5)
	defer delete(raw)

	buttons := parse_buttons(input)
	defer delete(buttons)

	p1_sum, p1_count := sum_reachable(buttons[:], 3, max(int))
	p2_sum, p2_count := sum_reachable(buttons[:], -1, 9999)

	fmt.println("Buttons:", len(buttons))
	fmt.printfln("Part 1: %d (reachable: %d)", p1_sum, p1_count)
	fmt.printfln("Part 2: %d (reachable: %d)", p2_sum, p2_count)
}
