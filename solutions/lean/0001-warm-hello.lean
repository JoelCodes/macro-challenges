-- Challenge 0001: hello!
-- Write a macro so that `hello!` expands to the string "Hello, world!".

macro "hello!" : term => `("Hello, world!")

/-! ===== Tests: do not edit below this line ===== -/

example : hello! = "Hello, world!" := rfl
