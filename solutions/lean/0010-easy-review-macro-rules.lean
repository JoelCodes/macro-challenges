-- Challenge 0010: review — syntax + macro_rules
-- Capstone for the easy tier. You wrote these with the `macro` keyword; now
-- redo them the two-step way. The `syntax` declarations are given below — your
-- job is to supply the `macro_rules`.
--
-- `macro "foo" : term => e` is exactly sugar for a `syntax` declaration plus a
-- one-arm `macro_rules`. Splitting them lets one `macro_rules` block (or
-- several) give meaning to syntax declared elsewhere, and lets you add arms
-- later. Note term-category and command-category arms go in separate
-- `macro_rules` blocks.

syntax "hello!" : term
syntax "id! " term:max : term
syntax "twice! " term:max : term
syntax "swap!" "(" term ", " term ")" : term
syntax "max!" "(" term ")" : term
syntax "max!" "(" term ", " term ")" : term
syntax "newtype " ident " := " term : command

macro_rules
  | `(hello!) => `("Hello, world!")
  | `(id! $e) => `($e)
  | `(twice! $e) => `($e + $e)
  | `(swap!($a, $b)) => `(($b, $a))
  | `(max!($a)) => `($a)
  | `(max!($a, $b)) => `(if $a ≥ $b then $a else $b)

macro_rules
  | `(newtype $name := $ty) => `(structure $name where val : $ty)

/-! ===== Tests: do not edit below this line ===== -/

example : hello! = "Hello, world!" := rfl
example (x : Nat) : id! x = x := rfl
example (x : Nat) : twice! x = x + x := rfl
example : swap!(1, 2) = (2, 1) := rfl
example : max!(5) = 5 := rfl
example : max!(3, 7) = 7 := rfl

newtype Meters := Float
example : (Meters.mk 2.0).val = 2.0 := rfl
