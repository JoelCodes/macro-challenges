-- Challenge 0035: max! (n-ary)
-- The medium generalization of challenge 0007: `max!` over ANY number of
-- arguments (one or more), by recursion. `max!(x)` is `x`; `max!(x, rest...)`
-- is `max x (max!(rest...))`.

syntax "max!" "(" term,+ ")" : term

macro_rules
  | `(max!($x)) => `($x)
  | `(max!($x, $xs,*)) => `(max $x (max!($xs,*)))

/-! ===== Tests: do not edit below this line ===== -/

example : max!(5) = 5 := rfl
example : max!(3, 7) = 7 := rfl
example : max!(9, 2) = 9 := rfl
example : max!(1, 9, 4, 2) = 9 := rfl
example (a b c : Nat) : max!(a, b, c) = max a (max b c) := rfl
