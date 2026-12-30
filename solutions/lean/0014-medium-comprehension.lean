-- Challenge 0014: comprehension
-- Write a macro for list comprehensions:
--   [ e | x <- xs, g1, g2, ... ]
-- means: for each `x` drawn from `xs` that satisfies every guard `g`, collect
-- `e`. Expand to `(xs.filter (fun x => g1 && g2 && ...)).map (fun x => e)`.
-- With no guards, keep them all.

syntax "[" term " | " ident " <- " term (", " term)* "]" : term

macro_rules
  | `([ $e | $x <- $xs $[, $gs]* ]) => do
      let guard ← gs.foldrM (fun g acc => `($g && $acc)) (← `(true))
      `((($xs).filter (fun $x => $guard)).map (fun $x => $e))

/-! ===== Tests: do not edit below this line ===== -/

example : [x * 2 | x <- [1, 2, 3, 4, 5], x > 3] = [8, 10] := rfl
example : [x + 1 | x <- [1, 2, 3]] = [2, 3, 4] := rfl
example : [x | x <- [1, 2, 3, 4], x % 2 == 0] = [2, 4] := rfl
