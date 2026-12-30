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

-- your solution here: add `+` (prec 65) and `*` (prec 70) to `arith`,
-- then `macro_rules` translating each `arith` node to the matching `Nat` op.

/-! ===== Tests: do not edit below this line ===== -/

example : arith! 2 + 3 * 4 = 14 := rfl
example : arith! (2 + 3) * 4 = 20 := rfl
example : arith! 2 * 3 + 4 = 10 := rfl
example : arith! 2 + 2 + 2 = 6 := rfl
example : arith! (1 + 2) * (3 + 4) = 21 := rfl
