-- Challenge 0003: twice!
-- Write a macro so that `twice! e` expands to `e + e`.

macro "twice! " e:term:max : term => `($e + $e)

/-! ===== Tests: do not edit below this line ===== -/

example (x : Nat) : twice! x = x + x := rfl
example : twice! 21 = 42 := rfl
