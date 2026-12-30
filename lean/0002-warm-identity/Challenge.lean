-- Challenge 0002: id!
-- Write a macro so that `id! e` expands to `e`.

-- Replace `sorry` with the expansion.
macro "id! " e:term:max : term => sorry

/-! ===== Tests: do not edit below this line ===== -/

example (x : Nat) : id! x = x := rfl
example : id! (2 + 3) = 5 := rfl
