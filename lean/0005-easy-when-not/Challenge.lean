-- Challenge 0005: when_not!
-- Write a macro so that `when_not! c then e` produces `some e` when the
-- condition `c` is false, and `none` when it is true. (A value-returning
-- model of `unless`.)

-- Replace `sorry` with the expansion.
macro "when_not! " c:term:max " then " e:term:max : term => sorry

/-! ===== Tests: do not edit below this line ===== -/

example : (when_not! false then 5) = some 5 := rfl
example : (when_not! true then 5 : Option Nat) = none := rfl
example (b : Bool) : (when_not! b then 1) = (if b then none else some 1) := rfl
