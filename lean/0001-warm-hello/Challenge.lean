-- Challenge 0001: hello!
-- Write a macro so that `hello!` expands to the string "Hello, world!".

-- Replace `sorry` with the expansion.
macro "hello!" : term => sorry

/-! ===== Tests: do not edit below this line ===== -/

example : hello! = "Hello, world!" := rfl
