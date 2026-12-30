-- Challenge 0016: count!
-- Write a macro so that `count!(a, b, c)` expands to the number of arguments
-- (here `3`). `count!()` is `0`. Use recursion over the comma-separated args.

syntax "count!" "(" term,* ")" : term

macro_rules
  | `(count!()) => `(0)
  | `(count!($_)) => `(1)
  | `(count!($_, $xs,*)) => `(1 + count!($xs,*))

/-! ===== Tests: do not edit below this line ===== -/

example : count!() = 0 := rfl
example : count!(10) = 1 := rfl
example : count!(1, 2, 3) = 3 := rfl
example : count!("a", "b", "c", "d", "e") = 5 := rfl
