# 0013 · rpn! · Medium

Write `macro_rules` so that `rpn! [ ... ]` evaluates Reverse Polish Notation
at compile time. A number or identifier pushes a value; an operator pops the
top two values and pushes the result.

## Examples

| Input              | Expands to    |
| ------------------ | ------------- |
| `rpn! [1 2 +]`     | `1 + 2`       |
| `rpn! [1 2 + 3 *]` | `(1 + 2) * 3` |
| `rpn! [1 +]`       | error (below) |

## Errors your solution must produce

- `RPN: this operator needs two values on the stack`, at the operator
- `RPN: expected 1 value left on the stack, found N`

The tests match these messages exactly (`#guard_msgs`).

<details><summary>Hint 1</summary>

Fold the tokens left to right over a stack of `TSyntax `term`. A number or
ident is quoted straight onto the stack; an operator pops two and pushes a
quotation like `` `($a + $b) ``.
</details>

<details><summary>Hint 2</summary>

`macro_rules` runs in `MacroM`. Report errors with `Macro.throwErrorAt tok "…"`
(no `import Lean` needed — it lives in the prelude). You need `open Lean` to
name `TSyntax` and `MacroM`.
</details>

<!-- generated:start -->
Run locally: `python scripts/check.py lean 13`

Paired challenge: [same challenge in Rust](../../rust/0013-medium-rpn/README.md)
<!-- generated:end -->
