-- Challenge 0001: hello!
-- Write a macro so that `hello!` expands to the string "Hello, world!".

syntax "hello!" : term

macro_rules
  | `(hello!) => `("Hello, world!")

/-! ===== Tests: do not edit below this line ===== -/

example : hello! = "Hello, world!" := rfl
