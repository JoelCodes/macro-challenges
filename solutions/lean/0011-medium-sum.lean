-- Challenge 0011: sum!
-- Write a macro so that `sum! [a, b, c, ...]` expands to `a + b + c + ...`.
-- An empty list is `0`. Use recursion over the comma-separated elements.

syntax "sum! " "[" term,* "]" : term

macro_rules
  | `(sum! []) => `(0)
  | `(sum! [$x]) => `($x)
  | `(sum! [$x, $xs,*]) => `($x + sum! [$xs,*])

/-! ===== Tests: do not edit below this line ===== -/

example : sum! [1, 2, 3] = 6 := rfl
example : (sum! [] : Nat) = 0 := rfl
example : sum! [5] = 5 := rfl
example (a b : Nat) : sum! [a, b, 1] = a + b + 1 := rfl
