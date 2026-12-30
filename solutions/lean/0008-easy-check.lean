-- Challenge 0008: check!
-- Write a macro so that `check! a == b` evaluates to `Except.ok ()` when the
-- condition holds and `Except.error "check failed: <source text>"` otherwise.
-- The point: recover the *source text* of the condition at macro-expansion
-- time (`Syntax.reprint`).

import Lean

syntax "check! " term : term

open Lean in
macro_rules
  | `(check! $cond) => do
      let src := cond.raw.reprint.getD ""
      `(if $cond then Except.ok () else Except.error $(quote s!"check failed: {src}"))

/-! ===== Tests: do not edit below this line ===== -/

example : (check! 1 + 1 == 2) = Except.ok () := rfl
example : (check! 2 + 2 == 5) = Except.error "check failed: 2 + 2 == 5" := rfl
