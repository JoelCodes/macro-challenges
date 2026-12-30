-- Challenge 0008: check!
-- Write a macro so that `check! a == b` evaluates to `Except.ok ()` when the
-- condition holds and `Except.error "check failed: <source text>"` otherwise.
-- The point: recover the *source text* of the condition at macro-expansion
-- time (`Syntax.reprint`, which lives in the `Lean` library — you will need
-- `import Lean`).

import Lean

syntax "check! " term : term

-- your solution here

/-! ===== Tests: do not edit below this line ===== -/

example : (check! 1 + 1 == 2) = Except.ok () := rfl
example : (check! 2 + 2 == 5) = Except.error "check failed: 2 + 2 == 5" := rfl
