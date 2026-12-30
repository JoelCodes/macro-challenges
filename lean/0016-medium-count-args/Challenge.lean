-- Challenge 0016: count!
-- Write a macro so that `count!(a, b, c)` expands to the number of arguments
-- (here `3`). `count!()` is `0`. Use recursion over the comma-separated args.

syntax "count!" "(" term,* ")" : term

-- your solution here

/-! ===== Tests: do not edit below this line ===== -/

example : count!() = 0 := rfl
example : count!(10) = 1 := rfl
example : count!(1, 2, 3) = 3 := rfl
example : count!("a", "b", "c", "d", "e") = 5 := rfl
