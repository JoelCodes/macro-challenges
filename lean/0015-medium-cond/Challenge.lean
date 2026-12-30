-- Challenge 0015: cond!
-- Write a multi-way conditional with a required default:
--   cond! | c1 => e1 | c2 => e2 ... else => d
-- expands to nested if-then-else, taking the first branch whose condition
-- holds, and `d` if none do. Use recursion over the arms.

syntax "cond! " ("| " term " => " term)+ "else" " => " term : term

-- your solution here

/-! ===== Tests: do not edit below this line ===== -/

example : (cond! | true => 1 else => 0) = 1 := rfl
example : (cond! | false => 1 | true => 2 else => 0) = 2 := rfl
example : (cond! | false => 1 | false => 2 else => 9) = 9 := rfl
example (a : Nat) : (cond! | a > 5 => 100 | a > 0 => 10 else => 0)
    = (if a > 5 then 100 else if a > 0 then 10 else 0) := rfl
