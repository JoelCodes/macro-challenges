-- Challenge 0012: map!
-- Write a macro so that `map!{ k1 => v1, k2 => v2, ... }` builds the
-- association list `[(k1, v1), (k2, v2), ...]`. The point is the repetition
-- `$[... ],*` over `key => value` pairs.

syntax "map!{" (term " => " term),* "}" : term

macro_rules
  | `(map!{ $[$k => $v],* }) => `([$[($k, $v)],*])

/-! ===== Tests: do not edit below this line ===== -/

example : map!{ "a" => 1, "b" => 2 } = [("a", 1), ("b", 2)] := rfl
example : (map!{} : List (String × Nat)) = [] := rfl
