-- Challenge 0003: twice!
-- Write a macro so that `twice! e` expands to `e + e`.

syntax "twice! " term:max : term

macro_rules
  | `(twice! $e) => `($e + $e)

/-! ===== Tests: do not edit below this line ===== -/

example (x : Nat) : twice! x = x + x := rfl
example : twice! 21 = 42 := rfl
