# Macro Challenges

Short, test-driven macro puzzles in **Lean 4** and **Rust**, modeled on
[Type Challenges](https://github.com/type-challenges/type-challenges). Each
challenge gives a syntax and its tests; you write the macro that makes the
tests pass.

One idea per challenge. Most challenges exist in both languages under the same
number, so you can compare how each macro system solves the same problem.

See [PROJECT.md](PROJECT.md) for the full design. Run one challenge locally
with `python scripts/check.py <lean|rust> <id>`.

<!-- generated:start -->
## Challenges

### Warm-up

| # | Challenge | Languages | Tags |
| --- | --- | --- | --- |
| 0001 | hello! — `hello!` expands to "Hello, world!" | [Lean](lean/0001-warm-hello/README.md) · [Rust](rust/0001-warm-hello/README.md) | basics |
| 0002 | id! — `id! e` expands to `e` | [Lean](lean/0002-warm-identity/README.md) · [Rust](rust/0002-warm-identity/README.md) | basics |
| 0003 | twice! — `twice! e` expands to `e + e` | [Lean](lean/0003-warm-twice/README.md) · [Rust](rust/0003-warm-twice/README.md) | basics |

### Medium

| # | Challenge | Languages | Tags |
| --- | --- | --- | --- |
| 0013 | rpn! — The RPN calculator, with errors at the bad token | [Lean](lean/0013-medium-rpn/README.md) · [Rust](rust/0013-medium-rpn/README.md) | syntax-category, errors |

### By tag

- **basics**: 0001, 0002, 0003
- **errors**: 0013
- **syntax-category**: 0013

<!-- generated:end -->
