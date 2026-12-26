# 0013 · rpn! · Medium

Write `rpn!` so that `rpn!(1 2 + 3 *)` evaluates Reverse Polish Notation at
compile time. A number or identifier pushes a value; an operator pops the top
two values and pushes the result.

## Examples

| Input             | Evaluates to    |
| ----------------- | --------------- |
| `rpn!(1 2 +)`     | `3`             |
| `rpn!(1 2 + 3 *)` | `9`             |
| `rpn!(1 +)`       | error (below)   |

## Errors your solution must produce

- `RPN: this operator needs two values on the stack` — see
  `tests/ui/fail_too_few.rs` and its committed `.stderr`.

## Notes

This is a `macro_rules!` token muncher: carry the stack as the accumulator and
recurse. The expected-error test uses `trybuild`, so it runs locally only, not
in the Rust Playground.

<details><summary>Hint 1</summary>

Use an internal rule, e.g. `rpn!(@run [stack] tokens…)`, seeded from the public
entry with an empty stack. Keep the most recent value at the FRONT of the stack
so the top two are a fixed prefix — `macro_rules!` repetitions do not backtrack,
so the `$(...)*` must come last in the matcher.
</details>

<details><summary>Hint 2</summary>

Match an operator against a stack of two-or-more and fold it; add a lower arm
that matches any shorter stack followed by the operator and expands to
`compile_error!("RPN: this operator needs two values on the stack")`.
</details>

<!-- generated:start -->
Run locally: `python scripts/check.py rust 13`

Paired challenge: [same challenge in Lean](../../lean/0013-medium-rpn/README.md)
<!-- generated:end -->
