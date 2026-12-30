-- Challenge 0003: twice!
-- Write a macro so that `twice! e` expands to `e + e`.

-- Replace `sorry` with the expansion.
macro "twice! " e:term:max : term => sorry

/-! ===== Tests: do not edit below this line ===== -/

example (x : Nat) : twice! x = x + x := rfl
example : twice! 21 = 42 := rfl
