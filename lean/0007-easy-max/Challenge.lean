-- Challenge 0007: max!
-- Write a macro with two rules: `max!(a)` is `a`, and `max!(a, b)` is the
-- larger of `a` and `b`.

-- Replace each `sorry` with the expansion (one `macro` per arity).
macro "max!" "(" a:term ")" : term => sorry
macro "max!" "(" a:term ", " b:term ")" : term => sorry

/-! ===== Tests: do not edit below this line ===== -/

example : max!(5) = 5 := rfl
example : max!(3, 7) = 7 := rfl
example : max!(9, 2) = 9 := rfl
