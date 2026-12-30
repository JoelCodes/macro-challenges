-- Challenge 0006: square!
-- Write a macro so that `square! e` squares `e`, evaluating `e` only once by
-- binding it to a local. Lean quotations are hygienic, so the local you
-- introduce cannot capture a variable of the same name in `e`.

-- Replace `sorry` with the expansion.
macro "square! " e:term:max : term => sorry

/-! ===== Tests: do not edit below this line ===== -/

example : square! 5 = 25 := rfl
example (n : Nat) : square! (n + 1) = (n + 1) * (n + 1) := rfl
-- The introduced binder must not capture the user's own `x`.
example : (let x := 3; square! (x + 1)) = 16 := rfl

-- The argument must be evaluated exactly once: `dbg_trace "hit"` fires once per
-- evaluation, so a naive `$e * $e` would print `hit` twice and fail this.
/-- info: hit
---
info: 16
-/
#guard_msgs in
#eval square! (dbg_trace "hit"; 4)
