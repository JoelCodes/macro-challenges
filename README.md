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

### Easy

| # | Challenge | Languages | Tags |
| --- | --- | --- | --- |
| 0004 | swap! — `swap!(a, b)` expands to `(b, a)` | [Lean](lean/0004-easy-swap/README.md) · [Rust](rust/0004-easy-swap/README.md) | patterns |
| 0005 | when_not! — Produce a value only when a condition is false | [Lean](lean/0005-easy-when-not/README.md) · [Rust](rust/0005-easy-when-not/README.md) | patterns |
| 0006 | square! — `square! e` evaluates `e` only once | [Lean](lean/0006-easy-square-once/README.md) · [Rust](rust/0006-easy-square-once/README.md) | hygiene |
| 0007 | max! — `max!(a)` and `max!(a, b)` as two rules | [Lean](lean/0007-easy-max/README.md) · [Rust](rust/0007-easy-max/README.md) | patterns |
| 0008 | newtype — `newtype Meters := Float` generates a wrapper type | [Lean](lean/0008-easy-newtype/README.md) · [Rust](rust/0008-easy-newtype/README.md) | commands, items |
| 0009 | +++ — Define `+++` with precedence and associativity | [Lean](lean/0009-easy-infix-op/README.md) | precedence |
| 0010 | review — Capstone: redo the easy macros with syntax + macro_rules instead of macro | [Lean](lean/0010-easy-review-macro-rules/README.md) | patterns, commands |

### Medium

| # | Challenge | Languages | Tags |
| --- | --- | --- | --- |
| 0011 | sum! — `sum! [1, 2, 3]` expands to `1 + 2 + 3` | [Lean](lean/0011-medium-sum/README.md) · [Rust](rust/0011-medium-sum/README.md) | repetition, recursion |
| 0012 | map! — `map!{ "a" => 1, "b" => 2 }` builds a map | [Lean](lean/0012-medium-map-literal/README.md) · [Rust](rust/0012-medium-map-literal/README.md) | repetition |
| 0013 | rpn! — The RPN calculator, with errors at the bad token | [Lean](lean/0013-medium-rpn/README.md) · [Rust](rust/0013-medium-rpn/README.md) | syntax-category, errors |
| 0014 | comprehension — List comprehension with a generator and guards | [Lean](lean/0014-medium-comprehension/README.md) · [Rust](rust/0014-medium-comprehension/README.md) | syntax-category |
| 0015 | cond! — Multi-way conditional with a required default | [Lean](lean/0015-medium-cond/README.md) · [Rust](rust/0015-medium-cond/README.md) | recursion |
| 0016 | count! — `count!(a, b, c)` expands to `3` | [Lean](lean/0016-medium-count-args/README.md) · [Rust](rust/0016-medium-count-args/README.md) | recursion |
| 0017 | enum! — Enum plus a to-string function from a list of names | [Lean](lean/0017-medium-enum-strings/README.md) · [Rust](rust/0017-medium-enum-strings/README.md) | commands, repetition |
| 0018 | arith! — Arithmetic syntax using precedence levels | [Lean](lean/0018-medium-calc/README.md) | precedence, syntax-category |
| 0019 | repeat ... times — `repeat 3 times do ...` inside do-notation | [Lean](lean/0019-medium-repeat-times/README.md) | do-notation |
| 0020 | try_all — A tactic that tries several tactics in order | [Lean](lean/0020-medium-tactic-macro/README.md) | tactics |
| 0021 | impl_tuple_len! — Implement a trait for tuples of size 1 to 6 | [Rust](rust/0021-medium-tuple-impls/README.md) | items, repetition |
| 0035 | max! — n-ary `max!(a, b, c, ...)` by recursion (generalizes 0007) | [Lean](lean/0035-medium-max-variadic/README.md) · [Rust](rust/0035-medium-max-variadic/README.md) | repetition, recursion |
| 0036 | check! — `check! a == b` fails with the source text (Lean uses MacroM + reprint) | [Lean](lean/0036-medium-check/README.md) · [Rust](rust/0036-medium-check/README.md) | stringify |

### By tag

- **basics**: 0001, 0002, 0003
- **commands**: 0008, 0010, 0017
- **do-notation**: 0019
- **errors**: 0013
- **hygiene**: 0006
- **items**: 0008, 0021
- **patterns**: 0004, 0005, 0007, 0010
- **precedence**: 0009, 0018
- **recursion**: 0011, 0015, 0016, 0035
- **repetition**: 0011, 0012, 0017, 0021, 0035
- **stringify**: 0036
- **syntax-category**: 0013, 0014, 0018
- **tactics**: 0020

<!-- generated:end -->
