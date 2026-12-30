-- Challenge 0017: enum!
-- Write a *command* macro so that
--   enum! Color | Red | Green | Blue
-- generates `inductive Color | Red | Green | Blue` AND a function
-- `Color.toStr : Color → String` mapping each constructor to its own name.
-- You will need `open Lean` for `Syntax.mkStrLit` / `mkIdentFrom`, and the
-- constructor list splices as `$[| $ctor:ident]*`.

open Lean

syntax "enum! " ident ("| " ident)+ : command

macro_rules
  | `(enum! $name $[| $ctor]*) => do
      let strs := ctor.map fun c => Syntax.mkStrLit c.getId.toString
      let toStr := mkIdentFrom name (name.getId ++ `toStr)
      `(inductive $name where $[| $ctor:ident]*
        deriving Repr, DecidableEq

        def $toStr : $name → String
          $[| .$ctor:ident => $strs]*)

/-! ===== Tests: do not edit below this line ===== -/

enum! Color | Red | Green | Blue

example : Color.toStr .Red = "Red" := rfl
example : Color.toStr .Green = "Green" := rfl
example : Color.toStr .Blue = "Blue" := rfl
