-- Challenge 0020: try_all
-- Write a `tactic` macro so that `try_all [t1, t2, ...]` tries each tactic in
-- order and uses the first that succeeds. Expand to `first | t1 | t2 | ...`.

syntax "try_all " "[" tactic,* "]" : tactic

macro_rules
  | `(tactic| try_all [ $tacs,* ]) => do
      let alts := tacs.getElems
      `(tactic| first $[| $alts:tactic]*)

/-! ===== Tests: do not edit below this line ===== -/

example : True := by try_all [rfl, trivial]
example (p : Prop) (h : p) : p := by try_all [rfl, assumption, trivial]
example : 2 + 2 = 4 := by try_all [assumption, rfl]
example (n : Nat) : n = n := by try_all [assumption, rfl, trivial]
