-- Challenge 0018: arith!
-- Build an arithmetic mini-language evaluated at compile time. The category,
-- numbers, parentheses and the `arith!` entry point are given. Add `+` and `*`
-- in the `arith` category with the RIGHT precedence (so `*` binds tighter than
-- `+`, both left-associative), then evaluate every `arith` node to a `Nat`.
-- (`calc` is a Lean keyword, hence the name `arith!`.)

declare_syntax_cat arith
syntax num : arith
syntax "(" arith ")" : arith
syntax "arith! " arith : term

syntax:65 arith:65 " + " arith:66 : arith
syntax:70 arith:70 " * " arith:71 : arith

macro_rules
  | `(arith! $n:num) => `($n)
  | `(arith! ($e:arith)) => `(arith! $e)
  | `(arith! $a:arith + $b:arith) => `((arith! $a) + (arith! $b))
  | `(arith! $a:arith * $b:arith) => `((arith! $a) * (arith! $b))

/-! ===== Tests: do not edit below this line ===== -/

example : arith! 2 + 3 * 4 = 14 := rfl
example : arith! (2 + 3) * 4 = 20 := rfl
example : arith! 2 * 3 + 4 = 10 := rfl
example : arith! 2 + 2 + 2 = 6 := rfl
example : arith! (1 + 2) * (3 + 4) = 21 := rfl
