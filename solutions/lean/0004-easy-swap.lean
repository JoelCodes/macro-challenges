-- Challenge 0004: swap!
-- Write a macro so that `swap! (a, b)` expands to `(b, a)`.

macro "swap!" "(" a:term ", " b:term ")" : term => `(($b, $a))

/-! ===== Tests: do not edit below this line ===== -/

example : swap!(1, 2) = (2, 1) := rfl
example (x y : Nat) : swap!(x, y) = (y, x) := rfl
