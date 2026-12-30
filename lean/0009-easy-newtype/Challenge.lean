-- Challenge 0009: newtype
-- Write a *command* macro so that `newtype Meters := Float` generates a
-- single-field wrapper structure `Meters` with field `val`.

-- Replace `sorry` with the expansion.
macro "newtype " name:ident " := " ty:term : command => sorry

/-! ===== Tests: do not edit below this line ===== -/

newtype Meters := Float

example : (Meters.mk 5.0).val = 5.0 := rfl
example (m : Meters) : m = ⟨m.val⟩ := rfl
